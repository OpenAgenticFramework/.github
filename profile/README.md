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

| Component | What it does |
|---|---|
| [**oaf-api**](https://openagenticframework.github.io/oaf-api/) | the control plane: tenancy, authentication, the vault and storage |
| [**oaf-orchestrator**](https://openagenticframework.github.io/oaf-orchestrator/) | runs, retries, waiting, approvals and the workflow interpreter |
| [**oaf-runner**](https://openagenticframework.github.io/oaf-runner/) · [**oaf-remote-runner**](https://openagenticframework.github.io/oaf-remote-runner/) | box backends, the egress proxy, and execution on machines you own |
| [**oaf-engines**](https://openagenticframework.github.io/oaf-engines/) · [**oaf-box**](https://openagenticframework.github.io/oaf-box/) | the agent engines, and what runs inside a sealed box |
| [**oaf-triggers**](https://openagenticframework.github.io/oaf-triggers/) | webhooks, schedules, watchers and inbound email |
| [**oaf-ui**](https://openagenticframework.github.io/oaf-ui/) | the canvas, the run view and the design system |
| [**oaf-kernel**](https://openagenticframework.github.io/oaf-kernel/) | the shared contracts every component is built against |
| [**oaf-sdk-python**](https://openagenticframework.github.io/oaf-sdk-python/) · [**oaf-sdk-typescript**](https://openagenticframework.github.io/oaf-sdk-typescript/) | client libraries for the public API |

A fuller description of each piece, and which release it lands in, is in
[Components](https://openagenticframework.github.io/OpenAgenticFramework/components.html). What is built and what is still being
built is tracked on the [roadmap](https://openagenticframework.github.io/OpenAgenticFramework/overview/roadmap.html).

## Contributing and security

Read [CONTRIBUTING.md](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md)
first; it applies across every repository in this organisation, and pull requests need a signed
contributor licence agreement, which a bot will walk you through on your first one.

**Please do not report a security problem in an issue.**
[SECURITY.md](https://github.com/OpenAgenticFramework/.github/blob/main/SECURITY.md) has the
private reporting route.

<div align="center">
<sub>Apache-2.0 · Copyright 2026 AInvirion - Xpertians</sub>
</div>
