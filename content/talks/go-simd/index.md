---
title: "The Fast and the Floatiest: SIMD in Go 1.27"
date: 2026-11-17
tags:
  - go
  - simd
series:
  - Go Performance
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

A 15-minute introduction to Single Instruction, Multiple Data (SIMD) in Go.
Starting with a loop that adds two slices, we compare scalar Go, assembly, and
the experimental portable `simd` package in Go 1.27.

Along the way: vector widths, runtime CPU dispatch, handling leftover elements,
and when to reach for `archsimd`. Benchmarks show where SIMD helps—and why a
faster loop does not always mean a faster request.

## Takeaways

- A vector loop handles several slice elements at once, but it still needs a plan for the last few elements when the
  length isn't a multiple of the vector width.
- Keep a scalar baseline. Compare it with the vector version at realistic input sizes, then measure the whole request
  before deciding a faster loop is worth keeping.

## Further reading

- [The Go Performance trail](/series/go-performance/) puts SIMD alongside other ways to investigate where a Go
  program spends its time.

## Resources

- [Slides](https://slides.haseebmajid.dev/go-simd/2026-11-17/)
- [Example code](https://gitlab.com/hmajid2301/slides/-/tree/main/content/slides/go-simd/2026-11-17/examples)
