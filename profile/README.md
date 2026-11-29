<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/OpenAgenticFramework/.github/main/brand/oaf-mark-dark.svg">
  <img src="https://raw.githubusercontent.com/OpenAgenticFramework/.github/main/brand/oaf-mark.svg" alt="" width="84">
</picture>

<h1>OpenAgenticFramework</h1>

<p><strong>An open platform for building, running and governing AI agents and the workflows around them.</strong></p>

<p>
  <a href="https://openagenticframework.github.io/OpenAgenticFramework/">Documentation</a>
  &nbsp;·&nbsp;
  <a href="https://openagenticframework.github.io/OpenAgenticFramework/getting-started.html">Getting started</a>
  &nbsp;·&nbsp;
  <a href="https://openagenticframework.github.io/OpenAgenticFramework/how-it-works.html">How it works</a>
  &nbsp;·&nbsp;
  <a href="https://openagenticframework.github.io/OpenAgenticFramework/architecture/">Architecture</a>
  &nbsp;·&nbsp;
  <a href="https://openagenticframework.com/">Website</a>
</p>

</div>

---

An agent is only useful in production if someone can see what it did, stop it, and be sure it
could not reach what it was not meant to reach. OpenAgenticFramework is built around that
requirement rather than around a demo: every agent run and every workflow step executes in its own
sealed container, credentials are added to outbound calls by a broker and never enter that
container, and each tenant's data is walled off in the database rather than by convention.

It is **self-hosted first**. One machine with Docker Compose is a complete install; the same
release runs on Kubernetes, and execution can be pushed out to your own machines, next to your own
data, through a remote runner. A finished agent can be packaged as a signed bundle and run
standalone, with no connection back to where it was built. Everything here is **Apache-2.0**.

## How it fits together

Thirteen repositories, each with its own published documentation.
[**See the components**](https://github.com/OpenAgenticFramework/.github/blob/main/COMPONENTS.md).

## Getting started

To get started, visit **[the documentation](https://openagenticframework.github.io/OpenAgenticFramework/)** — or go straight to
[installing it on one machine](https://openagenticframework.github.io/OpenAgenticFramework/getting-started.html).

Check out our contributing pages:

- [Contribute code](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#code-contributions)
- [Set up a development environment](https://openagenticframework.github.io/OpenAgenticFramework/development.html)
- [Report a bug](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#reporting-bugs)
- [Suggest an enhancement](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#suggesting-enhancements)
- [Code of conduct](https://github.com/OpenAgenticFramework/.github/blob/main/CODE_OF_CONDUCT.md)

Pull requests need a signed contributor licence agreement; a bot will walk you through it on your
first one.

**Please do not report a security problem in an issue.** [SECURITY.md](https://github.com/OpenAgenticFramework/.github/blob/main/SECURITY.md) has the
private reporting route.

<div align="center">
<sub>Apache-2.0 · Copyright 2026 AInvirion - Xpertians</sub>
</div>
