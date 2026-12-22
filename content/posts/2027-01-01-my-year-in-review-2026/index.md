---
title: My Year in Review 2026
date: "2027-01-01"
draft: true
tags:
  - review
series:
  - Year Summary
---

Another year, another one of these. This is my fourth year in review, and 2026 felt different to the ones
before it. Less
"new shiny tooling" and more two things: AI agents working their way into how I build things day to day, and finally
getting some of those real-life admin tasks done that I'd been putting off for years.

## Looking Back: 2026 Goals Review

From [last year](/posts/2026-01-01-my-year-in-review-2025/), my aims were:

- Do one conference talk this year
- Continue expanding my homelab with new self-hosted services
- Read at least 20 books throughout the year
- Find another couple of personal projects
- Play Banter Bus with people at work
- Go back to making YouTube videos

I overshot the first one and did four talks. The homelab goal I did in style by rebuilding the whole thing from
scratch, and the personal projects one I accidentally overshot as well, three new projects this year (more below).
The reading goal went better than expected, 28 books against a target of 20. And Banter Bus did get real users,
I used it as the quiz in a talk (more below). The YouTube goal, on the other hand, didn't happen. Not one video.
Third year running, so I'm officially retiring it from the list (more below).

## Fun Metrics

- 📝 **16 posts** published (+2 still in draft)
- 🧠 **6 TILs** among them
- ✍️ **14,182 words** across this year's posts
- 🎨 **1 Hugo theme** built from scratch, this blog's v5
- 💻 **2,734 commits** across all projects (up from 1,208 last year)
- 🚀 **3 new side projects**: LettuceGo, Goroutinely and GoThreads
- 🎤 **4 talks** given
- 🚗 **1 driving test** passed (finally)
- 🏊 **Still can't drown** thanks to weekly swimming lessons
- 📚 **28 books** read (goal was 20)
- 🪴 **1** new hobby: gardening
- 🍓 **2 strawberries** grown (yes, two)
- 🥒 **2 cucumbers** grown (also two)

## Conference Talks

I gave four talks this year, which is the most I've ever done:

- [What I learnt building a web app with Go and HTMX](/talks/gophercon-htmx-go-web-app/) at GopherCon UK, the
  polished version of the one I did at GoLab last year, with the audience playing Banter Bus as the quiz
- [Building Resilient Event-Driven Architectures with Go and Kafka](/talks/go-labs-kafka-eda/) at GoLab, a brand new
  talk which meant finally learning Kafka properly
- [From Python to Go: Concurrency Without the Surprises](/talks/python-to-go-concurrency/)
- [The Fast and the Floatiest: SIMD in Go](/talks/go-simd/)

But honestly, this was the first year it felt like the conference circuit is quietly dying. Thinner sponsor halls,
fewer people on the hallway track, and companies not paying for people to travel anymore. The talks themselves are
still the best forcing function for learning a topic deeply that I've found. Though I'm less sure the big
conferences are where the value is at these days, the meetups feel healthier than ever.

## The New Job

2026 was my first full year at the new job, after the restructuring-shaped nudge at the end of 2025. Settling in
somewhere new always takes longer than you think, but this year I went from "the new starter" to just "a starter",
which was a nice feeling.

The big change at work was the same one happening everywhere else: agentic AI. More and more of my day is spent
reviewing code an agent wrote rather than writing it myself. Which, honestly, plays to the parts of the job I
like, thinking about the design and the unhappy paths, and leaving the boilerplate to something that doesn't get
bored (I was always more a deleting-code person than a writing-it one anyway). The skill that's quietly become
the most valuable isn't writing code, it's reading a confident-sounding diff quickly and knowing when it's wrong.

## Agentic AI

Outside of work it was the same story. The blog theme below is the clearest example: I did very little of the
typing myself, mostly reviewing what the agent produced, like pairing with a very fast junior developer who has
read every docs page but still needs their code reviewed. It's also changed my tooling in silly ways, like
[Neovim not noticing files my agent
edits](/posts/2026-12-22-til-why-neovim-didnt-notice-a-file-my-agent-edited/) until I tell it to look.

I'm still not letting an agent loose on anything I don't understand, the moment you stop being able to review the
diff is the moment it stops being your code. But for the boring 80% of a task? Not going back.

## The Blog (v5)

I said in 2022 that I use an existing theme because I am no designer. Four years later this site runs on a theme
I built myself, mostly with agents ([post here](/posts/2026-12-01-why-i-built-my-own-hugo-theme-for-this-blog/)).
PaperModX served me well, but it was doing a lot of things I didn't need and nothing quite how I wanted.

Along the way:

- [OG images](/posts/2026-11-17-how-i-generate-open-graph-images-with-hugo/) now get generated at build time, so I
  deleted the old `tcardgen` command I had to remember to run
- Wrote up [how I publish posts](/posts/2026-12-29-how-i-publish-this-blog/), one folder per post, Nix dev shell, CI
  running Hugo from the same flake
- Moved the repo from GitLab to my self-hosted Forgejo, deploying to Fly via Forgejo Actions with PR previews. So
  now the blog deploys from the same homelab it's hosted next to, which is very on brand.
- Posts started getting interactive diagrams, a step-through [prefetch
timeline](/posts/2026-12-06-til-prefetching-hides-the-wait/) and a [SIMD lanes
stepper](/posts/2026-12-09-learning-notes-why-eight-floats-at-a-time/), where a static image wouldn't do

## Go Performance

The other big theme of the year was a proper rabbit hole into Go performance. It started with wanting to know
where Go programs actually spend their time, and somewhere along the way it spawned three posts and a talk.
The posts:

- [Authorization with Postgres RLS](/posts/2026-08-15-how-i-implemented-authorization-in-my-go-app-with-rls-postgres/),
  with LettuceGo as the example
- [Why eight floats at a time?](/posts/2026-12-09-learning-notes-why-eight-floats-at-a-time/), the SIMD one
- [Prefetching hides the wait](/posts/2026-12-06-til-prefetching-hides-the-wait/), the garbage collector one

Plus [The Fast and the Floatiest: SIMD in Go](/talks/go-simd/), which the eight floats post fell out of. Turns out
"write down the bit that didn't click" is my favourite way to learn something, so I want to keep this trail going
in 2027.

## Projects

### LettuceGo

I got super into gardening this year (more below), and my natural response to enjoying a new hobby was apparently
to write an app about it. So the big one is a gardening app called LettuceGo (yes terrible pun, but I love it).
After Banter Bus taught me the fun of multiplayer state, this one is a nice calm CRUD app. Same comfort zone of
Go and HTMX, but this time I used it to learn [authorization with Postgres
RLS](/posts/2026-08-15-how-i-implemented-authorization-in-my-go-app-with-rls-postgres/), which is one of those
things I wish I'd tried years ago.

### Goroutinely and GoThreads

Two more Go apps, both named for the pun before the feature list. Goroutinely is a cozy self-hosted
habit tracker with a "year in pixels" mood view, streaks and goals. GoThreads is a wardrobe app:
photograph your clothes, a local vision model tags each item, and it suggests outfits from what you
own. Both running in the homelab behind PocketID.

### YouTube

Third year running this has been on the goals list, and no, it didn't happen. Not one video. The posts and talks
are clearly where my energy actually goes, so I'm officially retiring this goal. If I genuinely miss making
videos, I'll make one. That's the test.

## Homelab

I decided to rebuild the homelab/VPS from scratch rather than keep patching it, which is always more fun than it
sounds. The headline change was [migrating from Authentik to PocketID](/posts/2026-08-25-why-i-migrated-from-authentik-to-pocketid/).
Authentik does everything, I was using about 5% of it and paying for it in RAM, PocketID does the bit I actually
needed.

Also doubled down on Nix everywhere:

- [GitLab runners managed with Nix](/posts/2026-12-15-how-i-setup-my-gitlab-runners-with-nix/)
- [Nix dev shells vs Docker images in CI](/posts/2026-11-26-nix-dev-shell-vs-docker-image-on-gitlab-ci/), spoiler,
  the dev shell won
- [Renovate bumping my Nix flake inputs](/posts/2026-12-18-how-i-setup-renovate-to-update-my-nix-flake-inputs-on-releases/)
  so the homelab mostly updates itself
- [Deploying the VPS from the Forgejo running on it](/posts/2026-12-23-how-i-deploy-my-vps-from-forgejo-running-on-it/),
  the ouroboros special
- Self-hosting Forgejo to run CI for this very blog

## Personal Milestones

Two things I'd been putting off for years, done in one year, plus a new hobby for good measure.

I finally passed my driving test. I'm not going to say how many years I've been "meaning to get round to it", but
the number is embarrassing. Turns out the hardest part was booking the lessons.
<!-- TODO: any good driving test story? -->

And I started learning to swim properly as an adult, weekly lessons and everything. I could vaguely not-drown
before, now I'm working on the not-embarrassing-myself part. Adult lessons are humbling, worth it though.
<!-- TODO: details, front crawl? lengths? -->

I also got super into gardening, which is where LettuceGo above came from. There's something restorative about a
hobby where the feedback loop is months long and the output is edible.

The reading habit from last year stuck too, 28 books, mostly fantasy as predicted. Goal was 20, so for once I
overshot a goal in the right direction.

## Looking Forward: 2027 Goals

- Keep up the swimming, actually get "good"
- Drive to a conference, since I finally can
- Ship LettuceGo to actual users, even if that's just family
- Give the SIMD talk a second life somewhere
<!-- TODO: refine this list -->

## Conclusion

2026 was less about new tools and more about new habits: agents in my workflow, swimming in my week, a driving
licence in my wallet, and something finally growing in the garden. The conference circuit might be fading a bit,
but the things I actually care about, building stuff, writing it up, and talking about it, feel healthier than
ever.
<!-- TODO: P.S. about whatever game/book you were into this year, like the Baldur's Gate one -->
