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

## Try it

Install the whole platform on one Linux machine with Docker Compose. No account, SSH key or
registry login is needed.

- **[Getting started](https://github.com/OpenAgenticFramework/OpenAgenticFramework/blob/main/docs/getting-started.md)**: the quickstart, from an empty machine to a first
  agent.
- **[Install guide](https://github.com/OpenAgenticFramework/OpenAgenticFramework/blob/main/docs/operations/install.md)**:
  what the machine needs (64-bit x86 Linux, 4 GB of memory, 20 GB of disk, Docker 26 or later),
  the commands, first sign-in, adding an AI provider, troubleshooting.
- **The platform images are not public yet.** Until they are, build them yourself from the public
  repositories: the install guide's *Build everything from source* section does it with one script.
- **[Releases](https://github.com/OpenAgenticFramework/OpenAgenticFramework/releases)**:
  what changed and the known issues.
- **[Report a problem](https://github.com/OpenAgenticFramework/OpenAgenticFramework/issues/new?template=bug_report.md)**:
  on the main repository, even if you are not sure which component is at fault.
- **[What works today, and what does not](https://github.com/OpenAgenticFramework/.github/blob/main/SUPPORT.md#what-this-does-not-do-yet)**.

Start at the [main repository](https://github.com/OpenAgenticFramework/OpenAgenticFramework). The
other repositories are its components, listed in
[COMPONENTS.md](https://github.com/OpenAgenticFramework/.github/blob/main/COMPONENTS.md); you do not
build them to install the platform.

## Contributing

This is a community project and everyone is welcome. Check out our contributing pages:

- [Contribute code](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#code-contributions)
- [Set up a development environment](https://github.com/OpenAgenticFramework/OpenAgenticFramework/blob/main/docs/development.md)
- [Report a bug](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#reporting-bugs)
- [Suggest an enhancement](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#suggesting-enhancements)
- [Contributor licence agreement](https://github.com/OpenAgenticFramework/.github/blob/main/CONTRIBUTING.md#contributor-license-agreement)
- [Code of conduct](https://github.com/OpenAgenticFramework/.github/blob/main/CODE_OF_CONDUCT.md)

**Please do not report a security problem in an issue.** [SECURITY.md](https://github.com/OpenAgenticFramework/.github/blob/main/SECURITY.md) has the
private reporting route.
