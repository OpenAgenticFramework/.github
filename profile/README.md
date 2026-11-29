<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/OpenAgenticFramework/.github/main/brand/oaf-mark-dark.svg">
  <img src="https://raw.githubusercontent.com/OpenAgenticFramework/.github/main/brand/oaf-mark.svg" alt="" width="84">
</picture>

<h1>OpenAgenticFramework</h1>

<p><strong>Build, run and ship AI agents and workflows anywhere, with any model, and own what you build.</strong></p>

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

OpenAgenticFramework is a fully open-source platform for designing, testing and running agentic
solutions — agents and the workflows around them. It gives you the same infrastructure the industry
leaders sell, and it lets you **use, serve and sell** what you build on it.

Build on OAF cloud services, then deploy to your own remote runners. Run it in the cloud, fully
on-premises, or both. You describe a job in plain words — *"every morning, check new sales leads and
send me the five best"* — and the platform builds the agent; you test it, watch it run step by
step, and change what you do not like.

**Apache-2.0, all of it.** No open core, no paid tier holding the features you need, no cap on
agents, runs or customers, and no licence clause that reaches back to us. Compare that before you
choose: the best-known alternative is distributed under a Sustainable Use Licence, which is
source-available rather than open source, and several others keep their enterprise features under a
separate commercial licence.

**You stay in control** of where it runs, what each agent may reach, which steps wait for a
person's approval, and where your data lives. Agents never see your passwords: a broker adds them
to outbound calls, so credentials never enter the agent's container. Every action goes to an audit
log you keep.

**This is a community project, and everyone is welcome** — see the contributing links below.

## Where it stands

**Release 0.1.0 is the foundation**, tested end to end in CI from a clean machine: `docker compose
up`, browser setup, accounts and workspaces, the password vault, AI providers, the audit log and
the API.

**The agents themselves are being built now.** The run engine, the assistant that builds an agent
from your description, workflows, and the outside doors — webhooks, MCP and the SDKs — land in the
phases after this one. The [roadmap](https://openagenticframework.github.io/OpenAgenticFramework/overview/roadmap.html) says what arrives when.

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
