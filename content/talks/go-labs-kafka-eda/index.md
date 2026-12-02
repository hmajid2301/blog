---
title: "Building Resilient Event-Driven Architectures (EDA) with Go and Kafka"
date: 2026-11-03
tags:
  - go
  - kafka
conference: "GoLab"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

Follow a payment flow from its happy path into consumer failures, retries and
recovery with Go and Kafka. I cover the tradeoffs around ordering and event loss,
and how to tell whether recovery is working.

Slides published as **“Beyond the Happy Path: Failure Recovery with Go and Kafka.”**

## Takeaways

- If the bank accepts a payment and the consumer crashes before committing its Kafka offset, the event can come back.
  Reuse the same bank idempotency key on replay so a retry doesn't become a second payment.
- Sending a failed event to a retry topic lets other work continue, but later events can overtake it. Decide whether
  you need ordering per key before choosing a retry strategy.
- A transactional outbox saves the event alongside the database update. It closes the gap between updating your
  database and publishing to Kafka, but the relay can still publish twice.

## Further reading

- [The GopherCon UK OpenTelemetry talk](../gophercon-otel/) shows how to follow work across a Kafka boundary when you
  need to see where recovery is getting stuck.

## Resources

- [Abstract](https://golab.io/talks/building-resilient-event-driven-architectures-eda-with-go-and-kafka)
- [Slides](https://slides.haseebmajid.dev/eda-go-kafka/2026-11-02-golab/)
- [PDF](https://slides.haseebmajid.dev/eda-go-kafka/2026-11-02-golab/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=ZTl2kX2FrEA)

{{< youtube id="ZTl2kX2FrEA" >}}
