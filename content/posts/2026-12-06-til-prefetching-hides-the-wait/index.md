---
title: "Learning Notes: Prefetching Hides the Wait"
date: "2026-12-06"
canonicalURL: https://haseebmajid.dev/posts/2026-12-06-til-prefetching-hides-the-wait
tags:
  - go
  - performance
series:
  - TIL
  - Learning Notes
  - Learning About Garbage Collection
---

*Learning Notes are short posts about the bit I got stuck on, the example I tried, and what made it click.*

I'm learning more about garbage collection, starting with Go's Green Tea collector. I got stuck on
prefetching: how does the CPU know what to fetch if it hasn't read the data yet?

Say we have a struct `B` with a pointer `B.Next` to another struct `C`. Reading `B.Next` gives us C's address,
not C's contents. So we can ask the CPU to start fetching C while it scans B's other fields.

{{< prefetch-replay >}}

The bit that made it click for me: the fetch still takes two ticks. We just spent one of those ticks doing work
on B instead of waiting for C.

If we ask too late, we still have to wait. If we ask too early, C might get kicked out of the cache before we
read it. What we want is enough time to do other work while C is on its way.

That's it!
