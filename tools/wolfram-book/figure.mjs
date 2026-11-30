// Draws a figure of a tufte.hugo book with the Wolfram kernel behind a running wolfram-ws-bridge
// server: evaluates the Wolfram Language file (its last expression must be a graphic) and writes
// the SVG the bridge exports for it.
//
//   node tools/wolfram-book/figure.mjs figures/name.wl ../../hugo/static/images/book/name.svg
//
// The file is sent as one expression (wrap several steps in a CompoundExpression or a Module);
// it must not assign Global` symbols. Environment as for check.mjs.
import { readFile, writeFile } from 'node:fs/promises'
import { fileURLToPath, pathToFileURL } from 'node:url'
import path from 'node:path'

const here = path.dirname(fileURLToPath(import.meta.url))
const bridgeDir = process.env.WSBRIDGE_DIR || path.resolve(here, '../../../wolfram-ws-bridge')
const web = f => pathToFileURL(path.join(bridgeDir, 'web', f)).href
const { WXF } = await import(web('wxf.js'))
const { WolframSocket } = await import(web('wolfram-socket.js'))

const [src, out] = process.argv.slice(2)
const url = process.env.WSBRIDGE_URL || `ws://127.0.0.1:18200/ws?token=${process.env.WSBRIDGE_TOKEN || 'rlbook'}`
const wxf = await WXF.load(await readFile(path.join(bridgeDir, 'web', 'wxf.wasm')))
const socket = await WolframSocket.open(url, wxf)
const reply = await socket.evaluate(await readFile(src, 'utf8'))
if (!reply.success || reply.messages?.length || reply.image?.format !== 'SVG') {
  console.log(`FAIL ${src}: ${reply.failure ?? ''} ${reply.message ?? ''} ${reply.messages?.join(' | ') ?? ''} ${reply.inputForm?.slice(0, 300) ?? ''}`)
  await new Promise(res => { socket.onclose = res; socket.close() })
  process.exit(1)
}
await writeFile(out, reply.image.data)
await new Promise(res => { socket.onclose = res; socket.close() })
console.log(`wrote ${out} (${reply.image.data.length} bytes)`)
process.exit(0)
