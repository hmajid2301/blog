---
title: Go Performance
trail: true
description: From observing a Go service to understanding what happens in its hottest loops.
---

Start with traces and metrics to see where a service spends its time. For a concrete case, read the
[performance section of the Go and Postgres authorization article]({{< relref "/posts/2026-08-15-how-i-implemented-authorization-in-my-go-app-with-rls-postgres#performance" >}}):
a bottleneck can be in the database, not the Go loop. Then move on to SIMD and the shorter notes on memory and vector lanes as they’re published.
