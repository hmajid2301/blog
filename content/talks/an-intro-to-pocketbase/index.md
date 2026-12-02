---
title: "An Introduction to Pocketbase: A Go Based Backend"
date: 2023-05-31
tags:
  - go
  - pocketbase
conference: "London Gophers"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

An introduction to PocketBase, a Go-based backend that bundles authentication,
a database and an admin dashboard into a single binary. I show how to extend it
with Go routes and build a small web application.

## Takeaways

- Start with collections and the built-in dashboard rather than writing your own admin UI and auth endpoints.
- When the built-in API isn't enough, add a Go route to the same app. The demo keeps the posts and comments schema in
  migrations so it can be recreated rather than clicked together again.

## Further reading

- [Setting up OAuth2 with SvelteKit and PocketBase](/posts/2022-12-20-how-to-setup-oauth2-with-sveltekit-and-pocketbase/)
  is a worked example if you want to use PocketBase for sign-in in a separate frontend.

## Resources

- [Abstract](https://www.meetup.com/londongophers/events/292486307/)
- [Related Code](https://gitlab.com/hmajid2301/talks/-/tree/main/an-intro-to-pocketbase)
- [Slides](https://slides.haseebmajid.dev/an-intro-to-pocketbase/2023-05-31-london-gophers/)
- [PDF](https://slides.haseebmajid.dev/an-intro-to-pocketbase/2023-05-31-london-gophers/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=y5E1dox9ZEA)

{{< youtube id="y5E1dox9ZEA" >}}

## Photo from meetup

![Talk](images/talk.jpeg)
