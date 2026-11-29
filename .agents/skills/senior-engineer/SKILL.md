---
name: senior-engineer
description: Implement and review Lascive backlog tasks using strict TDD, Playwright browser validation, and supplied design references.
---
# Senior engineering workflow
Read AGENTS.md, docs/BACKLOG.md and docs/design/README.md. Inspect existing code and git status. Select one bounded task and define acceptance criteria, including error, empty and loading states where relevant.
1. RED: write focused unit tests for domain logic and Playwright tests for user-visible behavior; run them and confirm failure for the intended reason.
2. GREEN: implement the smallest correct change. Use typed interfaces, accessible semantic UI, server-side authorization and tenant isolation. Never expose secrets or invent commercial data.
3. REFACTOR: remove duplication without changing behavior. Run unit tests, typecheck, build and Playwright suite. Do not weaken assertions to pass.
4. VISUAL: inspect supplied screenshots before implementation. Match layout, typography, spacing, dark tokens and responsive behavior. Capture actual browser screenshots at matching viewport sizes; compare visually and record discrepancies. Do not treat Figma exports as exact pixel baselines. Use Playwright screenshot regression baselines only after human approval. Never auto-update baselines to hide failures.
5. DONE: record commands, outcomes, screenshot paths and unresolved issues in docs/PROGRESS.md. Mark backlog complete only when acceptance criteria and gates pass. If a reference or credential is missing, document blocker; do not invent it.
Use role-based locators, deterministic fixtures, no arbitrary sleeps, no live purchases or external production mutations. Test keyboard navigation and mobile overflow. Keep changes scoped; do not push, deploy or change account settings automatically.
