<div align="center">

# 🧠 company-brain

[Русский](README.md) · **English**

**A company knowledge base for people and AI agents.**
One repository — the single source of truth for how a company works: roles, processes, decisions.

![license](https://img.shields.io/badge/license-MIT-22c55e?style=for-the-badge)
![lang](https://img.shields.io/badge/language-Russian_·_English-2563eb?style=for-the-badge)
![status](https://img.shields.io/badge/template-ready_to_install-7c3aed?style=for-the-badge)

**Works with agents:**

![Claude Code](https://img.shields.io/badge/Claude_Code-CLAUDE.md-D97757?style=for-the-badge&logo=anthropic&logoColor=white)
![Codex](https://img.shields.io/badge/Codex-AGENTS.md-111111?style=for-the-badge&logo=openai&logoColor=white)
![Antigravity](https://img.shields.io/badge/Antigravity-GEMINI.md-4285F4?style=for-the-badge&logo=googlegemini&logoColor=white)

</div>

---

> The repository content (CLAUDE.md, SETUP.md and the templates) is written in Russian — that is the default language of this template. This page is an English overview.

## 💡 Why

Company knowledge usually lives in people's heads and chat threads. When someone leaves, the knowledge leaves with them. An agent without context keeps asking the same questions.

A knowledge base fixes this:

```
Heads & chats  →  a file in the repo  →  the agent answers from the file
```

The file outlives the person. The agent reads the file and stops asking twice.

> **The one rule:** feed the base **a line at a time, in the wake of the work** — not once a quarter. Decided something — a line. Figured out why it broke — a line. "We'll write it up later" never happens: by "later" the knowledge is already lost.

## 🚀 Getting started

1. Clone the repository.
2. Open it with your agent (Claude Code, Codex, Google Antigravity, or another).
3. Tell the agent: **"run the intake interview"**. It asks 5–10 questions about the company and fills `company.md`, `now.md` and the role cards.

Details — [SETUP.md](SETUP.md).

## 🗂 Structure

| File / folder | What it holds |
|---|---|
| [CLAUDE.md](CLAUDE.md) | agent entry point: repository rules and how to run it |
| [AGENTS.md](AGENTS.md), [GEMINI.md](GEMINI.md) | entry points for other agents (Codex, Google Antigravity) — pointers to CLAUDE.md |
| [SETUP.md](SETUP.md) | first run: the intake interview |
| [company.md](company.md) | what the company is, its systems of record, boundaries — filled by the interview |
| [now.md](now.md) | current focus and open questions |
| [decisions.md](decisions.md) | decisions with date, author and **reason** |
| [team/](team/) | role cards: who owns what |
| [skills/](skills/) | repeatable processes: one file per process + a check (EVAL) |
| [domain-knowledge/](domain-knowledge/) | the company's domain knowledge, owned by a domain expert |
| [morpheus/](morpheus/) | the team agent: who it is and what it does |
| [dojo/](dojo/) | checks that the base is actually useful (A/B tests) |

## 📏 Rules in short

Full set — in [CLAUDE.md](CLAUDE.md). The main ones:

- **System of record.** Live state (tasks, deals, metrics) lives in the tracker and CRM. The base holds only pointers.
- **No secrets, no money.** Passwords, keys, personal data and financial figures never go into the base.
- **A role, not a person.** A process is described by role; the name goes in brackets as the current holder.
- **Every file is signed.** `owner`, `stability`, `last_reviewed` in the header.

## 🤖 Morpheus — the team agent

Morpheus answers the team from this base and links to the exact file. [morpheus/](morpheus/) describes who it is and what it does. It starts with answers, then grows: a digest, a freshness watchdog over files. The name can be changed to your own.

---

<div align="center">

**License:** MIT — take it, change it, run it. Keep the authorship line when you reuse it.

Author — **Alexandra Smolik** · [github.com/AlexandraSmolik](https://github.com/AlexandraSmolik)

Set the base up at your company and want to share notes or ask — get in touch.

<sub>Inspired by the [team-os](https://github.com/BayramAnnakov/team-os-toolkit) tooling space.</sub>

</div>
