+++
date = '2026-12-31T11:21:12+01:00'
title = 'Kaleidoscope in Pharo Smalltalk'
subtitle = 'LLVM Kaleidoscope Tutorial (Chapters 1–9), Relocatable Object Emission, DWARF Debug Info & Live Mandelbrot Workbench'
description = 'A clean-room Pharo Smalltalk implementation of the complete LLVM Kaleidoscope Language Tutorial (Chapters 1–9) powered by llvm.st and pharo-vm’s embedded LLVM 23 ORC JIT, paired with an IEEE-754-safe pure-Smalltalk interpreter fallback, standalone .o emission, DWARF v4 debug metadata, and an interactive Spec2 Mandelbrot workbench.'
categories = ['smalltalk', 'compilers']
tags = ['Pharo', 'Smalltalk', 'LLVM', 'Kaleidoscope', 'ORC JIT', 'DWARF', 'Mandelbrot']
toc = true
+++

{{< github "massimo-nocentini" "kaleidoscope.st" >}} is a clean-room Pharo Smalltalk implementation of the complete LLVM Kaleidoscope Language Tutorial (Chapters 1–9), powered by {{< github "massimo-nocentini" "llvm.st" >}} and `pharo-vm`'s embedded LLVM 23 ORC JIT (`LLVMOrcPlugin`). This post gathers the repository's `README.md` together with both chapter-by-chapter walkthroughs (`docs/tutorial-chapters-1-7.md` and `docs/tutorial-chapters-8-9.md`), fetched and built directly from the repository.

<!--more-->

{{% include-md url="https://github.com/massimo-nocentini/kaleidoscope.st/blob/master/README.md" stripTitle=true %}}

---

{{% include-md url="https://github.com/massimo-nocentini/kaleidoscope.st/blob/master/docs/tutorial-chapters-1-7.md" shift=1 %}}

---

{{% include-md url="https://github.com/massimo-nocentini/kaleidoscope.st/blob/master/docs/tutorial-chapters-8-9.md" shift=1 %}}
