<p align="center">
  <img src="https://raw.githubusercontent.com/LogBrewCo/sdk/main/assets/brand/logbrew-logo-transparent-512.png" alt="LogBrew" width="128">
</p>

# LogBrew Homebrew Tap

Official Homebrew tap for the `logbrew` command-line interface on macOS
(Apple Silicon and Intel) and Linux (ARM64 and x86_64).

[LogBrew](https://logbrew.co) collects errors, logs, traces, metrics,
OpenTelemetry (OTLP) data, and product analytics for developers and AI coding
agents. The `logbrew` CLI reads telemetry from your terminal, configures the
hosted MCP server (`https://logbrew.co/mcp`) with `logbrew mcp install`, and
runs a local stdio MCP server with `logbrew mcp serve` for Claude Code, Codex,
Cursor, Windsurf, Gemini CLI, OpenCode, and any other MCP-compatible coding
agent. Every account starts with a generous free tier, no card needed: 100,000
errors, 50 GB of logs and actions, 50 GB of app metrics, 50 million trace spans
per month, 30-day retention, and unlimited team members and projects. See
[LogBrew pricing](https://logbrew.co/en/pricing) for current plan limits.

## Install

Homebrew 6 and newer require trusting third-party formulae before installing
them. Tap this repository, trust the formula, and install `logbrew`:

```bash
brew tap LogBrewCo/tap
brew trust --formula LogBrewCo/tap/logbrew
brew install LogBrewCo/tap/logbrew
```

The formula installs a native release binary and does not require a local Rust
toolchain.

## Quickstart

Sign in, instrument a project, check setup health, and connect your AI coding
agent to the hosted MCP server (`https://logbrew.co/mcp`):

```bash
logbrew login
logbrew setup
logbrew doctor
logbrew mcp install --dry-run
```

Run `logbrew mcp install --yes` to add `https://logbrew.co/mcp` to detected
Claude Code, Cursor, VS Code, Codex, and OpenCode configs, or run
`logbrew mcp serve` to expose a local stdio MCP server for any MCP-compatible
coding agent using your CLI session. See the
[CLI guide](https://docs.logbrew.co/guides/cli) and
[MCP guide](https://docs.logbrew.co/guides/mcp) for full workflows.

## Upgrade

Refresh the tap and upgrade to the latest release:

```bash
brew update && brew upgrade LogBrewCo/tap/logbrew
```

## Verify the installation

Compare your installed version against the
[latest public release](https://github.com/LogBrewCo/cli/releases/latest):

```bash
logbrew version --json
```

`Formula/logbrew.rb` pins a SHA-256 digest for each macOS and Linux release
archive from [LogBrewCo/cli](https://github.com/LogBrewCo/cli). Homebrew checks
that digest on download. To verify the signed build-provenance attestation of a
downloaded release archive with the [GitHub CLI](https://cli.github.com/):

```bash
gh attestation verify logbrew-cli-aarch64-apple-darwin.tar.xz --repo LogBrewCo/cli
```

Formula updates are published automatically by the `LogBrewCo/cli` release
workflow.

## Documentation and related repositories

| Resource | Link |
| --- | --- |
| LogBrew website | [logbrew.co](https://logbrew.co) |
| Pricing and free tier | [logbrew.co/en/pricing](https://logbrew.co/en/pricing) |
| Documentation home | [docs.logbrew.co/introduction](https://docs.logbrew.co/introduction) |
| Hosted MCP server endpoint | `https://logbrew.co/mcp` |
| Hosted MCP server guide | [docs.logbrew.co/guides/mcp](https://docs.logbrew.co/guides/mcp) |
| CLI installation and usage guide | [docs.logbrew.co/guides/cli](https://docs.logbrew.co/guides/cli) |
| CLI command reference | [docs.logbrew.co/reference/cli](https://docs.logbrew.co/reference/cli) |
| AI agent docs index | [docs.logbrew.co/llms.txt](https://docs.logbrew.co/llms.txt) |
| Agent skill document | [docs.logbrew.co/skill.md](https://docs.logbrew.co/skill.md) |
| LogBrew CLI source and releases | [LogBrewCo/cli](https://github.com/LogBrewCo/cli) |
| Windows Scoop bucket | [LogBrewCo/scoop-bucket](https://github.com/LogBrewCo/scoop-bucket) |
| Official SDKs | [LogBrewCo/sdk](https://github.com/LogBrewCo/sdk) |
| Hosted MCP server source | [LogBrewCo/mcp](https://github.com/LogBrewCo/mcp) |
| Product documentation source | [LogBrewCo/docs](https://github.com/LogBrewCo/docs) |
| Agent skills and plugins | [LogBrewCo/observability](https://github.com/LogBrewCo/observability) |
