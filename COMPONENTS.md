# The components

OpenAgenticFramework is one platform split across thirteen repositories, each with its own
published documentation. This page is the map. For a fuller description of each piece, and which
release it lands in, see [Components](https://openagenticframework.github.io/OpenAgenticFramework/components.html); for what is built
and what is still being built, see the [roadmap](https://openagenticframework.github.io/OpenAgenticFramework/overview/roadmap.html).

## The platform

| Component | What it does |
|---|---|
| [**oaf-api**](https://openagenticframework.github.io/oaf-api/) | the control plane: tenancy, authentication, the vault and storage |
| [**oaf-orchestrator**](https://openagenticframework.github.io/oaf-orchestrator/) | runs, retries, waiting, approvals and the workflow interpreter |
| [**oaf-triggers**](https://openagenticframework.github.io/oaf-triggers/) | webhooks, schedules, watchers and inbound email |
| [**oaf-ui**](https://openagenticframework.github.io/oaf-ui/) | the canvas, the run view and the design system |

## Execution

| Component | What it does |
|---|---|
| [**oaf-runner**](https://openagenticframework.github.io/oaf-runner/) | box backends (Docker, Kubernetes) and the egress proxy |
| [**oaf-remote-runner**](https://openagenticframework.github.io/oaf-remote-runner/) | the runner you install to execute on machines you own |
| [**oaf-engines**](https://openagenticframework.github.io/oaf-engines/) | the agent engines, from a minimal one to well-known coding agents |
| [**oaf-box**](https://openagenticframework.github.io/oaf-box/) | what runs inside a sealed box: the box agent and step protocol |

## Building on it

| Component | What it does |
|---|---|
| [**oaf-sdk-python**](https://openagenticframework.github.io/oaf-sdk-python/) | Python client for the public REST API |
| [**oaf-sdk-typescript**](https://openagenticframework.github.io/oaf-sdk-typescript/) | TypeScript client for the public REST API |
| [**oaf-sample-app**](https://openagenticframework.github.io/oaf-sample-app/) | a worked example built on the TypeScript SDK |

## Underneath

| Component | What it does |
|---|---|
| [**oaf-kernel**](https://openagenticframework.github.io/oaf-kernel/) | the shared contracts, types and contract tests every component is built against |

Each component can run on its own machine and be scaled or replaced on its own, because what they
may say to each other is fixed by the kernel's contracts rather than by convention.
