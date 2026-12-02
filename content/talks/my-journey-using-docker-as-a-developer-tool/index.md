---
title: My Journey Using Docker as a Development Tool
date: 2022-07-13
tags:
  - docker
conference: "EuroPython"
ShowToc: false
ShowReadingTime: false
ShowWordCount: false
hideMeta: false
hideSummary: true
---

How my use of Docker grew from running a local application to supporting a
reproducible development and CI workflow. Using a FastAPI service and Postgres,
I work through building images and introducing multistage builds.

## Takeaways

- Use Compose to bring up the FastAPI app and Postgres together, then run tests in the same environment instead of
  asking each developer to install a matching database and Python toolchain.
- Split the Dockerfile into development and production stages. They can share a base without shipping test tools in
  the production image.

## Further reading

- [Running Python tests with Compose in GitLab CI](/posts/2020-06-22-how-to-use-gitlab-ci-pytest-and-docker-compose-together/)
  shows how to carry that local setup into a CI job.

## Resources

- [Abstract](https://ep2022.europython.eu/session/my-journey-using-docker-as-a-development-tool)
- [Related Code](https://gitlab.com/hmajid2301/talks/-/tree/main/docker-as-a-dev-tool/example)
- [Slides](https://slides.haseebmajid.dev/my-journey-using-docker-as-a-developer-tool/2022-07-13-europython/)
- [PDF](https://slides.haseebmajid.dev/my-journey-using-docker-as-a-developer-tool/2022-07-13-europython/slides.pdf)
- [Recording](https://www.youtube.com/watch?v=JSSG4FqKaGI)

{{< youtube id="JSSG4FqKaGI" >}}

## Photo from conference

![Docker Talk](images/docker_talk.jpg)
