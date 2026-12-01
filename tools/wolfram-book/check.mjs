// Runs the Wolfram Language checks of a tufte.hugo book chapter through a running wolfram-ws-bridge
// server, and checks (or fills in) the display that follows each check.
//
//   node tools/wolfram-book/check.mjs [--fill] chapter.md...
//
// Every ```js block of a chapter is the body of one async function, in order (so a const of an
// earlier block is visible in later ones), with the helpers of the bridge's JavaScript mode in
// scope: W, wl, show, sym, fn, toInputForm, toJS. Each block is a single statement on one line,
// `await show`…`` or `const name = await show`…``, so it evaluates exactly one Wolfram Language
// expression (comment lines starting with // are allowed); the TeX of that result must appear,
// verbatim up to white space, in the $$ display right after the block. A long result may be broken
// over lines inside an aligned environment with the marker `\\ &\qquad`, which is removed (with
// \begin{aligned} and \end{aligned}) before the comparison; a break inside \left...\right
// delimiters closes them with `\right.` before the marker and reopens them with `\left.` after it,
// and these are removed too.
// With --fill a block that has no display after it gets one with the kernel's TeX, and a display
// that no longer contains it is reported (never rewritten). A reply with messages, or a failure,
// is an error. Exit status 1 when anything failed.
//
// Environment: WSBRIDGE_URL (default ws://127.0.0.1:18200/ws?token=$WSBRIDGE_TOKEN),
// WSBRIDGE_DIR (default ../wolfram-ws-bridge next to this repository).
import { readFile, writeFile } from 'node:fs/promises'
import { fileURLToPath, pathToFileURL } from 'node:url'
import path from 'node:path'

const here = path.dirname(fileURLToPath(import.meta.url))
const bridgeDir = process.env.WSBRIDGE_DIR || path.resolve(here, '../../../wolfram-ws-bridge')
const web = f => pathToFileURL(path.join(bridgeDir, 'web', f)).href
const { WXF, sym, fn, toInputForm } = await import(web('wxf.js'))
const { WolframSocket } = await import(web('wolfram-socket.js'))
const { W, requestOf, toJS } = await import(web('js-helpers.js'))

const args = process.argv.slice(2)
const fill = args[0] === '--fill' && args.shift()
const url = process.env.WSBRIDGE_URL || `ws://127.0.0.1:18200/ws?token=${process.env.WSBRIDGE_TOKEN || 'rlbook'}`
const wxf = await WXF.load(await readFile(path.join(bridgeDir, 'web', 'wxf.wasm')))
const socket = await WolframSocket.open(url, wxf)
const norm = s => s.replace(/\s+/g, '')
const layout = s => norm(s).replace(/(\\right\.)*\\\\&\\qquad(\\left\.)*/g, '').replaceAll('\\begin{aligned}', '').replaceAll('\\end{aligned}', '')
const oneStatement = /^(const [A-Za-z_$][\w$]* = )?await show`[^`\n]*`;?$/

// Blocks of a chapter: { start, end } line ranges of ```js fences, and the display after each
function blocks(lines) {
  const out = []
  for (let i = 0; i < lines.length; i++) {
    if (lines[i].trim() !== '```js') continue
    let j = i + 1
    while (j < lines.length && lines[j].trim() !== '```') j++
    const code = lines.slice(i + 1, j).join('\n')
    let k = j + 1
    while (k < lines.length && lines[k].trim() === '') k++
    let display = null
    if (lines[k]?.trim() === '$$') {
      let m = k + 1
      while (m < lines.length && lines[m].trim() !== '$$') m++
      display = { start: k, end: m, text: lines.slice(k + 1, m).join('\n') }
    }
    out.push({ start: i, end: j, code, display, line: i + 1 })
    i = j
  }
  return out
}

let failures = 0
for (const file of args) {
  const lines = (await readFile(file, 'utf8')).split('\n')
  const bs = blocks(lines)
  if (bs.length === 0) { console.log(`${file}: no checks`); continue }
  const shape = bs.filter(b => !oneStatement.test(b.code.split('\n').filter(l => !l.trim().startsWith('//')).join('\n').trim()))
  for (const b of shape) console.log(`FAIL ${file}:${b.line}: a block must be one line, \`await show\`…\`\` or \`const name = await show\`…\`\``)
  if (shape.length) { failures += shape.length; continue }
  const results = bs.map(() => [])
  let current = 0
  const show = async (...a) => {
    const reply = await socket.evaluate(requestOf(a))
    results[current].push(reply)
    if (!reply.success) throw new Error(`${file}:${bs[current].line}: ${reply.failure}: ${reply.message ?? ''}`)
    return reply.result
  }
  const wl = async (...a) => {
    const reply = await socket.evaluate(requestOf(a))
    if (!reply.success || reply.messages?.length) throw new Error(`${file}:${bs[current].line}: ${reply.failure ?? ''} ${reply.messages ?? ''}`)
    return reply.result
  }
  const body = bs.map((b, i) => `__set(${i});\n${b.code}`).join('\n')
  const AsyncFunction = (async () => {}).constructor
  const run = new AsyncFunction('W', 'wl', 'show', 'sym', 'fn', 'toInputForm', 'toJS', '__set', body)
  try {
    await run(W, wl, show, sym, fn, toInputForm, toJS, i => { current = i })
  } catch (e) {
    failures++
    console.log(`FAIL ${e.message}`)
    continue
  }
  // the checks must leave no values on Global` symbols: they would leak into other chapters
  // (Module temporaries such as x$123, kept alive by a returned Function, are harmless)
  const leaked = await socket.evaluate(`Select[Names["Global\`*"], !StringContainsQ[#, "$"] && ToExpression[#, InputForm,
    Function[s, OwnValues[s] =!= {} || DownValues[s] =!= {} || SubValues[s] =!= {}, HoldAll]] &]`)
  if (leaked.success && leaked.inputForm !== '{}') {
    failures++
    console.log(`FAIL ${file}: Global symbols with values after the run: ${leaked.inputForm} (use JS consts and pure Functions, not Set)`)
    await socket.evaluate(`ClearAll @@ ${leaked.inputForm}`)
  }
  const inserts = []
  bs.forEach((b, i) => {
    const where = `${file}:${b.line}`
    const rs = results[i]
    if (rs.length !== 1) { failures++; console.log(`FAIL ${where}: ${rs.length} show calls (want 1)`); return }
    const r = rs[0]
    if (r.messages?.length) { failures++; console.log(`FAIL ${where}: messages ${r.messages.join(' | ')}`) }
    if (r.tex === undefined) { failures++; console.log(`FAIL ${where}: no TeX for ${r.inputForm.slice(0, 200)}`); return }
    if (!b.display) {
      if (fill) inserts.push({ after: b.end, tex: r.tex })
      else { failures++; console.log(`FAIL ${where}: no display; kernel TeX:\n${r.tex}`) }
      return
    }
    if (!layout(b.display.text).includes(norm(r.tex))) {
      failures++
      console.log(`FAIL ${where}: display does not contain the kernel TeX:\n${r.tex}`)
    } else console.log(`ok   ${where}`)
  })
  if (inserts.length) {
    for (const { after, tex } of inserts.reverse()) lines.splice(after + 1, 0, '', '$$', tex, '$$')
    await writeFile(file, lines.join('\n'))
    console.log(`${file}: filled ${inserts.length} display(s)`)
  }
}
await new Promise(res => { socket.onclose = res; socket.close() })
process.exit(failures ? 1 : 0)
