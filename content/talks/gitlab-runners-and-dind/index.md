---
title: "GitLab Runners: Docker-in-Docker Explained"
date: 2023-11-15
tags:
  - gitlab
  - ci-cd
  - docker
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

## Takeaways

- The executor decides where a GitLab CI job runs. With a Docker executor, the job is already in a container, so
  having the `docker` command available doesn't mean it has a daemon to talk to.
- Mounting the host socket and running a Docker-in-Docker service solve that problem differently. The first gives
  the job access to the host daemon; the second runs a separate daemon and normally needs privileged mode.
- If a Compose service can't reach a GitLab CI service, check which daemon created its network before debugging the
  application. The two services may not be on the same network.

## Further reading

- [Docker-in-Docker in GitLab CI](/posts/2020-05-01-how-to-use-dind-with-gitlab-ci/) shows the job configuration.
- [Why localhost behaves differently with Docker-in-Docker](/posts/2022-12-21-til-how-to-use-dind-localhost-gitlab-ci/)
  covers the networking gotcha in more detail.

## Resources

- [Slides](https://slides.haseebmajid.dev/gitlab-runners-and-dind/2023-11-15-london-gophers/)
