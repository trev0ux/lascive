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

## Fragrance intelligence and data sourcing (mandatory)
Maintain a global fragrance catalog independent of creator offers and inventory. Start with 30–50 Arabic fragrances selected from K2's verified catalog; prioritize Lattafa, Afnan, Armaf, Rasasi, Al Haramain, Maison Alhambra, Paris Corner and Swiss Arabian.
- Evaluate Fragella API (https://api.fragella.com/docs.html) as a candidate, not an approved dependency. Verify pricing, coverage, commercial use, image rights, caching, permanent storage, redistribution and attribution terms before integration or purchase. Do not incur costs without approval.
- Implement a server-side FragranceDataProvider interface with search(query) and getById(id), typed normalized results, LocalFragranceProvider, ManualFragranceProvider and a Fragella adapter only when authorized. Keep credentials server-side; use timeouts, rate limits, bounded retries and mocked API tests. Search local catalog first; query external provider on miss only when permitted. Deduplicate by brand, fragrance and variant; persist only licensed fields.
- Manufacturer or authorized supplier: identity, concentration, volume, images and note pyramid. Editorial classification: families, accords and occasions, explicitly labeled. Provider estimates and community-reported performance must be distinguished from verified facts. Never generate factual notes, ratings, longevity, projection, prices or availability using AI. Do not scrape Fragrantica or Parfumo as a dependency.
- Store provenance per field or source record, external ID, retrieval date, license/usage constraints, verification status and whether data is estimated. Missing data stays null and UI shows unavailable. Never invent reviews or video content.
- Model brands, fragrances, fragrance_variants, fragrance_notes, fragrance_accords, fragrance_sources, fragrance_reviews, fragrance_videos, fragrance_offers and fragrance_trends. Creator selects an existing fragrance and manages offer price, stock and purchase channel separately. Supplier availability requires confirmation. Reviews belong to users; videos use authorized official embeds and sponsorship disclosure.
- PDP displays verified details, source/estimate labels, creator videos, community reviews, offers and quiz-derived compatibility when available. Trends use separately verified sources and dated observations.
- TDD: test normalization, deduplication, missing fields, provider errors, unauthorized persistence, tenant isolation and offer separation. Playwright: test catalog search, selection, PDP, missing-data states and supplier availability. Never call paid/live APIs in automated tests.

## Clean code and scalable frontend architecture (mandatory)
Use Nuxt 3, Vue 3 Composition API, TypeScript strict, Tailwind and shadcn-vue as the UI foundation. Preserve existing working routes and migrate incrementally with tests. Prefer feature-oriented modules with explicit public interfaces over a flat collection of unrelated components. Apply SOLID where useful, separation of concerns, DRY, KISS and YAGNI; avoid speculative abstractions and unnecessary dependencies.

Target structure (create directories only when needed):
- pages/ and layouts/: routing, layout and page composition; no complex domain logic.
- features/{auth,storefront,quiz,fragrances,inventory,suppliers,audience,trends,content}/: feature-specific components, composables, schemas, services, types and tests.
- components/ui/: reusable accessible primitives and shadcn-vue wrappers.
- components/shared/: genuinely cross-feature patterns (product cards, charts, tables, filters, empty/error/loading states).
- composables/: shared Vue composables only; feature-specific logic stays within its feature.
- shared/domain/: framework-independent domain models, pure business rules and recommendation logic.
- shared/contracts/: typed API contracts and runtime validation schemas.
- server/api/, server/services/, server/repositories/: thin HTTP handlers, business orchestration and persistence/provider adapters; never import server-only code into browser modules.
- assets/css/: centralized design tokens and global styles.
- tests/: unit, integration and Playwright E2E suites; docs/design/: visual references.

### Component and dependency rules
Use Atomic Design principles pragmatically for UI primitives, composed patterns and feature views. Build reusable components with typed props, emits and slots, sensible defaults and accessible states. Keep components cohesive and small enough to understand; split by responsibility, not arbitrary line counts. Prefer composition over inheritance and avoid boolean-prop explosions. Extract repeated patterns only when their semantics genuinely match. Pages orchestrate features; UI primitives never depend on features; domain code never depends on Vue, Nuxt or infrastructure. Avoid circular dependencies, deep imports into other features and global mutable state. Use explicit feature imports/public entry points; configure Nuxt auto-imports deliberately to avoid name collisions.

### State, data and quality
Use local state by default, Nuxt useFetch/useAsyncData for server data with stable keys, and shared state only when necessary; introduce Pinia only for justified cross-route client state. Separate server state, UI state and domain logic. Validate untrusted data at boundaries with schemas; avoid any, unsafe casts, non-null assertions and silent catches. Use descriptive names, early returns, pure functions, consistent error handling and explicit loading/empty/error/success states. Keep secrets and tenant authorization on the server. Centralize tokens for Geist, dark surfaces, spacing, radius and semantic colors; no duplicated hardcoded styling when tokens suffice. Ensure responsive layouts, WCAG AA contrast, keyboard/focus support and reduced motion. Optimize images, lazy-load heavy features and avoid unnecessary client bundles; preserve SSR and SEO on public pages.

### Engineering gates
Use ESLint (Nuxt/Vue/TypeScript rules) and consistent formatting; add lint and typecheck scripts if absent and integrate them into the continuation quality gates. Write unit tests for domain logic and composables, component tests for reusable behavior where useful, and Playwright tests for user journeys. Test failure states and accessibility. Refactor existing code incrementally under TDD; do not rewrite working modules merely to match a folder diagram. Before completion review duplication, coupling, naming, component reuse, dependency direction, SSR safety and performance. Record architectural decisions and tradeoffs in docs/PROGRESS.md or an ADR for consequential changes. Do not mark work complete unless lint, typecheck, unit tests, build and E2E checks actually pass.
