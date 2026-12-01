---
title: "Learning Notes: Why Eight Floats at a Time?"
date: "2026-12-09"
canonicalURL: https://haseebmajid.dev/posts/2026-12-09-learning-notes-why-eight-floats-at-a-time
tags:
  - go
  - simd
series:
  - TIL
  - Learning Notes
  - Learning About SIMD
---

*Learning Notes are short posts about the bit I got stuck on, the example I tried, and what made it click.*

While working on [my Go SIMD talk]({{< relref "/talks/go-simd" >}}), I kept coming back to one question:
why does the loop load eight floats at a time? I could repeat “one instruction, multiple data”, but I still
had to work through what the loop actually did.

## What I tried

I traced the loop with 19 `float32` values in each input slice. We're adding corresponding values, not
adding everything up to one number. Here's what happens with an eight-lane vector:

```text
Indices 0–7    → add 8 pairs, write 8 results
Indices 8–15   → add 8 pairs, write 8 results
Indices 16–18  → add the last 3 pairs, write only 3 results
```

That last bit is called the *tail*. In the version I walked through, the partial load fills the five unused
lanes with zeros. The partial store only writes the three real results. Padding the vector doesn't mean
there are five more elements in the slice.

## What made it click

The eight comes from the example's **256-bit vector**: each `float32` takes 32 bits, so `256 / 32 = 8` lanes.
It's not a rule that SIMD always works in eights. Change the vector width or the size of each value and the
number of lanes changes too.

The way I'd explain it now: **each lane holds one number, and one vector add adds each pair of lanes.**
Walking through those 19 elements by hand made that easier to explain than starting with the assembly.
