# AI agent CLIs to know

These are the agent CLIs the Batman test checks in its **AI Agent Cats** bonus frame. Each one runs in your terminal, reads your project, edits files and runs commands for you. That makes them handy for CAP, UI5, MTA and BTP CLI work. Each one you install earns its own cat, and having all seven makes you a *certified cat herder*.

| Cat | CLI | Command | Install |
|---|---|---|---|
| Sparkly cat | Claude Code | `claude` | `npm i -g @anthropic-ai/claude-code` |
| Laptop cat | Codex CLI | `codex` | `npm i -g @openai/codex` |
| Astronaut cat | Grok CLI | `grok` | `npm i -g @vibe-kit/grok-cli` |
| Twin kittens | Gemini CLI | `gemini` | `npm i -g @google/gemini-cli` |
| Artist cat | Muse Code | `muse` | Meta's official installer |
| Balloon cat | Google Antigravity CLI | `agy` | Google's official installer (`brew install --cask antigravity-cli` on macOS) |
| Tiny kitten | SAP Joule Studio CLI | `joule` / `jl` | `npm i -g @sap/joule-studio-cli` (auto-installed by the Batman test) |

---

## Claude Code

```
        \  |  /
       -- (*) --
        /  |  \
      /\_______/\
     /  o     o  \
    (  ==  ^  ==  )
     )           (
    (  (  )   (  ) )
   (__(__)___(__)__)
```

Anthropic's agentic coding tool. It works through your codebase, edits files, runs terminal commands and handles whole workflows. Sign in with a Claude account or use an Anthropic API key.

```sh
npm i -g @anthropic-ai/claude-code   # needs Node.js 22+
claude                               # interactive session in the current folder
claude -p "explain this mta.yaml"    # one-shot, non-interactive
```

More: <https://github.com/anthropics/claude-code>

## Codex CLI

```
       /\_/\
      ( o.o )
       > ^ <
    ___________
   | >_        |
   |   codex   |
   |___________|
  /_____________\
```

OpenAI's coding agent that runs locally on your computer. Sign in with a ChatGPT account or use an OpenAI API key.

```sh
npm i -g @openai/codex
codex                                # interactive session
codex exec "add a cds watch script to package.json"   # non-interactive
```

More: <https://github.com/openai/codex>

## Grok CLI

```
   *    .    *     .
 .     _______   *
   *  / /\_/\ \     .
     | ( o.o ) |  *
  .   \ > ^ < /
       \_____/    .
   *   /|   |\  *
  .   (_|   |_)    .
```

An open-source terminal agent that brings xAI's Grok models to your terminal. Note that this is a **community project** (`@vibe-kit/grok-cli`), not an official xAI tool. It needs a Grok API key.

```sh
npm i -g @vibe-kit/grok-cli          # needs Node.js 18+
export GROK_API_KEY=your_api_key_here
grok                                 # interactive session
grok -p "show me the package.json file"   # headless mode
grok -d /path/to/project             # run against another folder
```

More: <https://www.npmjs.com/package/@vibe-kit/grok-cli>

## Gemini CLI

```
   /\_/\     /\_/\
  ( o.o )   ( -.- )
   > ^ <     > ^ <
  /|   |\   /|   |\
 (_|   |_) (_|   |_)
```

Google's open-source AI agent for the terminal, powered by Gemini models. Sign in with a Google account or use a Gemini API key.

```sh
npm i -g @google/gemini-cli          # needs Node.js 20+
gemini                               # interactive session
gemini -p "summarize what this CAP service exposes"   # non-interactive
```

More: <https://github.com/google-gemini/gemini-cli>

## Muse Code

```
       ____
     _(____)_
      /\_/\
     ( o.o )   ,
     /> ~ <\  //
    (  muse  )/
     \______/
```

Meta's coding agent CLI, which runs Meta's Muse models. It isn't on npm: install it with Meta's official installer, which puts a `muse` binary on your `PATH`. Sign in with your Muse Code subscription. A growing set of tools build on it through `muse serve`, among them `@muse-code/sdk` and editor integrations.

```sh
muse login                           # sign in
muse                                 # interactive session
muse serve                           # host that SDKs and editor plugins connect to
```

## Google Antigravity CLI

```
      o   o
     /|\ /|\
      \ | /
       \|/
      /\_/\
     ( ^o^ )  ~ wheee!
      /> <\
     (_/ \_)
```

Google's agent-first coding agent for the terminal, a companion to the Antigravity IDE, running Gemini models. It isn't on npm: install it with Google's native installer, which puts an `agy` binary on your `PATH`. The first time you run it, it opens your browser so you can sign in with your Google account. Over SSH, it prints a URL instead.

```sh
curl -fsSL https://antigravity.google/cli/install.sh | bash   # macOS / Linux (installs ~/.local/bin/agy)
irm https://antigravity.google/cli/install.ps1 | iex           # Windows PowerShell
brew install --cask antigravity-cli                            # macOS via Homebrew
agy                                                            # interactive session (/quit to exit)
```

> **`agy` not found?** The installer drops it in `~/.local/bin`. Add that folder to your `PATH` and open a new terminal.

More: <https://antigravity.google/docs/cli/install>

## SAP Joule Studio CLI

```
    /\_/\
   ( ^.^ )
   (")_(")~
```

SAP's CLI for Joule Studio. It is the most BTP-specific CLI in this list, and the Batman test installs it for you if it's missing. *This little guy followed you home!* One package gives you two commands:

- **`jl`** (Joule Work CLI): creates, validates, builds and deploys Joule Studio *solutions* (agents, MCP servers, workflows), talks to MCP servers, and sets up pro-code projects for AI coding agents (`jl init <agent>`).
- **`joule`** (legacy Joule Studio CLI): compiles, deploys, tests and manages digital assistants.

```sh
npm i -g @sap/joule-studio-cli
jl login <joule-studio-url>          # URL: Joule Studio tenant > Settings > Develop
jl solution create --name my-solution
jl asset create agent --name my-agent
jl solution validate && jl solution build && jl solution deploy
```

> **Node.js version:** `jl` requires Node.js 24+. The package's `engines` field accepts Node.js 24–26, so the Batman test auto-installs it only on those versions. On older Node.js it tells you to update first. The npm README lists "Node.js v22 – v24", which conflicts with the `engines` field, so check SAP's docs if you hit install issues.

More: [CLI Reference](https://help.sap.com/docs/joule-studio/joule-studio/joule-studio-for-cli-pro-code-development-in-joule-studio) · [npm](https://www.npmjs.com/package/@sap/joule-studio-cli)

---

**Herd all seven and run the Batman test** (`bash batman.sh` or `.\batman.ps1`) to see the parade:

```
=^..^=  =^..^=  =^..^=  =^..^=  =^..^=  =^..^=  =^..^=
~ c e r t i f i e d   c a t   h e r d e r ~
```
