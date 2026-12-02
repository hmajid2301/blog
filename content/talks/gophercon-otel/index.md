---
title: "Observability Made Painless: Go, OTel & LGTM Stack"
date: 2025-07-15
tags:
  - go
  - monitoring
series:
  - Go Performance
conference: "GopherCon UK"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

A practical introduction to adding traces, metrics and logs to an existing Go
application with OpenTelemetry. I use the Grafana LGTM stack to explore those
signals and understand what is happening inside the service.

## Takeaways

- Pass trace context through HTTP calls and Kafka messages so the work done by each service shows up in the same trace.
- Keep request IDs out of metric labels. Use metrics to spot a slow endpoint, then use an exemplar to jump from a
  latency observation to a trace for a specific request.
- Start with one path through the app. Follow it through Postgres or Redis and check that the traces, metrics and logs
  tell a consistent story before instrumenting everything else.

## Further reading

- [The GoLab Kafka talk](../go-labs-kafka-eda/) gives you a concrete failure path to instrument: a payment consumer
  that retries and replays events.

## Resources

- [Example Service](https://gitlab.com/hmajid2301/banterbus)
- [Slides](https://slides.haseebmajid.dev/otel-go/2025-07-15-gophercon-uk/)
- [PDF](https://slides.haseebmajid.dev/otel-go/2025-07-15-gophercon-uk/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=t3Xz-IrxNwk)

{{< youtube id="t3Xz-IrxNwk" >}}

## Photo from conference

![First Image](images/1.jpg)
![Second Image](images/2.jpg)
![Third Image](images/3.jpg)
![Fourth Image](images/4.jpg)
