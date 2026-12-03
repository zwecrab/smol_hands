# Project Charter — smol_hands (Small-Model Computer-Use Engine)

Owner: Zwe Htet · 2026-12-03 · Reference only. Work from `specs/`.

## Purpose
Free, open-source engine that lets small local models operate a PC like a person on a mid-range laptop. Delivered as workflow packs.

**Vision:** One automation engine for work trapped in apps with no API, delivered as packs. Every run makes the next cheaper and more reliable.

**Problem:** Small businesses run sales, support and stock in apps with no API (LINE/Viber personal accounts, legacy POS, bank portals). Frontier agents cost too much and send data off-device; classic RPA breaks on UI change and can't judge.

## Objectives (by Dec 2027)
1. Engine v1.0 running on Tiers A–E.
2. Pack 1 (chat commerce) used daily by ≥3 design-partner sellers.
3. Pack 2 reuses ≥80% of engine code unchanged.
4. Public recognition: maintained repo, benchmark, contributors.

## Scope
| In | Out |
| --- | --- |
| Engine: perceive, act, verify, replay, approval inbox, audit log, effort levels | Cloud hosting / SaaS |
| Local runners: llama.cpp, MLX, OpenVINO, Lemonade | Frontier-model dependency |
| YAML workflows; model proposes diffs, user approves | n8n as a requirement |
| Pack 1: chat → customer profile → CRM/pipeline → stock → reply draft → daily report | Unattended sending before M3 gate |
| Windows → macOS → Linux | Mobile |
| Bench + hardware leaderboard | CAPTCHA solving, fake reviews/survey answers |

## KPIs (targets, not measured)
| KPI | v1.0 |
| --- | --- |
| Proven-workflow success | ≥95% |
| Wrong writes missed by verifier | ≤0.1% |
| Tasks needing a human | ≤5% |
| Time per step | ≤3 s Tier A/B; ≤10 s CPU-only |
| Agent memory | ≤8 GB |
| New workflow setup | ≤1 day, non-engineer |
| Community | ≥1,000 stars, ≥20 contributors, ≥100 bench submissions |

Constraints: fully local, MIT/Apache default models, solo maintainer, ~$0 cash.
Assumptions: 4B GUI models keep improving; target apps expose a UI tree or vision fallback suffices; sellers in TH/MM pilot free.

## Technical baseline
- Principles: UI tree first, pixels last · verify every action · escalate after 2 failures.
- Engine + packs; one agent loop + code helpers (not multi-agent).
- Runner: one OpenAI-compatible localhost API; auto-detect hardware.

| Tier | Example | Default |
| --- | --- | --- |
| A | NVIDIA 6–8 GB VRAM | 4B VLM on GPU |
| B | Apple Silicon 16 GB+ | 4B; 8B workable (MLX) |
| C | Intel Core Ultra | OpenVINO iGPU/NPU |
| D | AMD Ryzen AI 300/400 | Lemonade (NPU prefill + GPU decode) |
| E | CPU only, 16 GB | Text planner + UI tree; 2B vision fallback |

Speed: UI tree > skip unchanged screens > crop/resize > token pruning > 4-bit + KV compression > stable prompt prefix.

| Effort | Model | Thinking | Verification |
| --- | --- | --- | --- |
| Low | 2–4B | Off | Rules |
| Mid (default) | 4B VLM | Short budget for planning | Vision on writes |
| High | 7–9B or 4B + long budget | On | Every step + approval |
| Auto | Low → up after 2 failures | | |

Write safety: no auto-retry on irreversible steps; read before retry; messages are data; human approves sends until M3.

## Milestones
| # | Milestone | Dates | Exit gate |
| --- | --- | --- | --- |
| M0 | Foundation | Dec 2026 – Jan 2027 | Repo public; runner + hw detect; bench on ≥2 tiers |
| M1 | Engine alpha (Windows) + mocks | Feb – Mar 2027 | 20-task suite ≥70%; ≤6 s/step Tier A |
| M2 | Pack 1 beta | Apr – Jun 2027 | 3 sellers 2+ weeks; correction <15%; consent live |
| M3 | v1.0 | Jul – Sep 2027 | ≥95% proven workflows; miss ≤0.1%; macOS |
| M4 | Pack 2 + Linux | Oct – Dec 2027 | ≥80% engine reuse |

## Top risks
| ID | Risk | Mitigation |
| --- | --- | --- |
| R1 | LINE/Viber ToS bans | Check ToS before M2; read + draft only; human sends |
| R2 | Prompt injection via messages | Messages = data; approval on sends |
| R3 | PDPA consent | Consent step, retention limit, local storage |
| R4 | Small-model accuracy on legacy apps | UI tree first; measure in M1 |
| R5 | Slow on Tier C/E | Effort caps; pruning; publish bench |
| R6 | Double posting | Read-before-retry |
| R8 | Solo burnout | Tight milestones; recruit contributors from M0 |

## Governance
- Definition of done: unlazy gates (see CLAUDE.md).
- Scope change: GitHub issue tagged `rfc`; owner decides in 7 days; log in `docs/decisions.md`.
- Cadence: monthly release + devlog; monthly risk/KPI review; gate review per milestone.
