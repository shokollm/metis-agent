# 🕵️ METIS Detective Agency

> **AI-Powered Mystery Investigation** — Solve noir mysteries using AI-generated evidence, vision analysis, and narrative deduction. All inside the Hermes Agent TUI.

---

## Quick Start

```bash
git clone <your-repo-url>
cd metis-agent
./install.sh
hermes skill:run detective/SKILL.md
```

Then say: `play a case` or `create a new case`

---

## What Is This?

A Hermes Agent skill that turns your terminal into a detective agency:

1. **Browse cases** — Pick from 3 pre-installed mysteries
2. **Examine evidence** — AI-generated crime scene photos, documents, suspect portraits
3. **Analyze with vision** — Hermes examines evidence images for hidden clues
4. **Question suspects** — Noir-style interrogations
5. **Accuse the culprit** — Confirm your theory through a dramatic "Are you sure?" gate
6. **Get ranked** — Earn detective ratings from Constable to Chief Inspector

---

## Available Cases

| Case | Difficulty | Setting |
|------|------------|---------|
| The Stolen Lunch | Easy | Modern office |
| The Broken Vase | Easy | Modern apartment |
| The Vanishing of Dr. Faraday | Medium | 1950s noir manor |

---

## Requirements

- [Hermes Agent](https://github.com/NousResearch/hermes-agent) with vision model (Kimi K2.6)
- `catimg` — for image rendering (`sudo dnf install catimg` on Fedora)
- `curl` — for Pollinations.ai image generation (usually pre-installed)

---

## Structure

```
metis-agent/
├── detective/SKILL.md         # Core skill file
├── assets/cases/              # 3 pre-installed cases
├── install.sh                 # One-command install
├── HACKATHON_SUBMISSION.md    # Detailed submission docs
└── HACKATHON_PLAN.md          # Development planning
```

---

Created for the **Hermes Agent Creative Hackathon 2026** by Nous Research × Kimi Moonshot.
