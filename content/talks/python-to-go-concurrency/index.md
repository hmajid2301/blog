---
title: "From Python to Go: Concurrency Without the Surprises"
date: 2026-11-02
tags:
  - go
  - python
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

A 30-minute introduction to Go concurrency for developers who know Python but are
new to Go. We start with a working Python HTTP service, translate it into Go,
and improve it one observable problem at a time. The same URL-checking endpoint
introduces goroutines, channels, a bounded worker pool, explicit ownership,
cancellation, deadlines, and error handling.

Along the way: concurrency versus parallelism, what the GIL does (and does not)
mean, optional free-threaded CPython, goroutines, channels, synchronization, and
how to avoid races, leaks, and deadlocks. No promise that Go is always faster—just
a practical model for overlapping I/O safely.

## Takeaways

- Use a bounded worker pool when checking many URLs. The goal is to overlap waiting on I/O without starting more
  requests than the service can handle.
- Decide who closes each channel and give workers a way to stop when the request is cancelled. A deadline isn't much
  use if a goroutine can still get stuck trying to send a result nobody is waiting for.

## Further reading

- [Go Concurrency Patterns: Pipelines and cancellation](https://go.dev/blog/pipelines) expands on how to stop work
  when the next stage no longer needs the result.

## Resources

- [Slides](https://slides.haseebmajid.dev/python-to-go-concurrency/2026-11-02/)
- [Example service](https://gitlab.com/hmajid2301/slides/-/tree/main/content/slides/python-to-go-concurrency/2026-11-02/examples)
