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

OpenAgenticFramework is a fully Open Source platform for designing, testing and running agentic
solutions: agents and the workflows around them. It gives you the same infrastructure the industry
leaders sell, and it lets you use, serve and sell what you build on it. Build on OAF cloud
services and deploy to your own remote runners. Run it in the cloud, fully on premises, or both.

## Our mission

**Built together. Deploy unlocked. Expand unlimited.**

- **Built together:** Open Source, shaped in the open by the people who use it.
- **Deploy unlocked:** run it on any machine, any cloud, with any AI model, and move whenever you
  want.
- **Expand unlimited:** no caps on agents, runs or customers; grow as far as your own machines take
  you.

## The problem we solve

AI agents can now do real work: read your email, research leads, write reports, update your
systems. But putting them to work for real is hard:

- **You get locked in.** Most agent tools tie you to one company's cloud, one AI model and one
  bill. Moving later means starting over.
- **You get boxed in.** Hosted tools decide where your agents run, how long a job may take, what it
  may reach and what it costs. Your data passes through someone else's servers.
- **You cannot take it with you.** What you build lives inside the tool. You cannot turn it into a
  product of your own.
- **It is not safe enough to trust.** An agent with your passwords and full access to your systems
  is one bad instruction away from a mess.

## Yours to own

OpenAgenticFramework is fully Open Source. It is built for you, hosted by you and run by you.

- **No limits set by a vendor.** No cap on how many agents you build or how many times they run, no
  fee per run, no time limit on a job. The only limits are the machines you choose to give it.
- **Full governance.** Who may build, who may run, what each agent may reach, which steps need a
  person's OK: you set every rule, and every action is written to an audit log you keep.
- **Transparent.** You can read every line of code and see every step an agent took, and why.
- **Customisable.** Add your own tools, plug in a different agent engine, change the screens. It is
  your copy.
- **Yours to sell.** Package what you built as a stand-alone app and run it on the hosting you
  choose, or sell it to your own customers, each in a separate workspace with their data walled off.
- **Apache-2.0, all of it.** No open core, no paid tier holding the features you need, and no
  licence clause that reaches back to us.

Agents never see your passwords: a broker adds them to outbound calls, so credentials never enter
the agent's container, and every job runs in its own sealed space that is thrown away afterwards.

## Where it stands

**Release 0.1.0 is the foundation**, tested end to end in CI from a clean machine: `docker compose
up`, browser setup, accounts and workspaces, the password vault, AI providers, the audit log and
the API.

**The agents themselves are being built now.** The run engine, the assistant that builds an agent
from your description, workflows, and the outside doors (webhooks, MCP and the SDKs) land in the
phases after this one. The [roadmap](https://openagenticframework.github.io/OpenAgenticFramework/overview/roadmap.html) says what arrives when.

## How it fits together

Thirteen repositories, each with its own published documentation.
[**See the components**](https://github.com/OpenAgenticFramework/.github/blob/main/COMPONENTS.md).

## Getting started

To get started, visit **[the documentation](https://openagenticframework.github.io/OpenAgenticFramework/)**, or go straight to
[installing it on one machine](https://openagenticframework.github.io/OpenAgenticFramework/getting-started.html).

This is a community project and everyone is welcome. Check out our contributing pages:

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
