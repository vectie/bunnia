# Bunnia Product Contract

[English README](../README.md) | [中文文档](../README_CN.md)

## Component Class and Maturity

- **Module**: `vectie/bunnia` (`0.1.0`, Apache-2.0, `preferred_target = "js"`)
- **Component class**: MoonBit mini-app UI framework, code generator, and build-budget CLI
- **Maturity**: Active `0.1.0` framework with a full WeChat Mini Program generator, generic Alipay and TikTok generators, strict CI budget gates, and product-shaped reference slices (`examples/agent_map`, `examples/wenyu_overview`, `examples/moontown_miniapp`)

## Owned Responsibilities

Bunnia owns the platform-neutral mini-app authoring layer and deterministic target code generation:

- **Core tree and render planning (`core`)**: platform-neutral UI tree, events, adapter boundaries, render budgets, keyed/windowed list diagnostics, and surface-status badges or overlays (`loading`, `stale`, `error`, `retry`, `cancelled`, `degraded`).
- **Pure application loop (`program`)**: `Program[Model, Msg]` update/view boundary with pending effects and bounded patch plans.
- **Agentic UI primitives (`agent`)**: messages, review controls, artifact links, run status, tool result cards, streaming chunk deltas, and communication threads or traces.
- **Stylised map surfaces (`scene`)**: static map layers, selectable regions, markers, hit targets, camera/viewport clipping, thread-link anchors, visual quality checks, and asset budget/domain policies.
- **Effects and backend contracts (`effects`)**: typed frontend effects, platform capability checks, snapshot-delta planning, cancel/retry helpers, and contract-derived backend request definitions.
- **Platform adapters (`adapters/wechat`, `adapters/miniapp`)**: WeChat Mini Program multi-page output (`wxml`, `wxss`, `js`, `json`, `bunnia.runtime.js`, `bunnia.backend.js`, `bunnia.manifest.json`) and generic Alipay (`.axml`) / TikTok (`.ttml`) project generation.
- **Build diagnostics and CLI (`tooling`, `cmd/main`, root `@bunnia` facade)**: named budget profiles (`default`, `tight`, `tiny`, `large`), `build`, `inspect`, `snapshot`, `watch`, `limits`, `ci-plan`, `init` scaffolding, and release-readiness preflight checks.

## Excluded Responsibilities

Bunnia keeps a strict boundary between framework code and downstream products:

- **No product domain concepts in core APIs**: Moontown and Wenyu live strictly under `examples/` as reference apps and stress tests. Core packages must stay product-neutral, enforced by `scripts/validate_boundaries.sh`.
- **No app secrets in generated frontend output**: contract-derived adapters such as `bunnia.backend.js` keep base URLs in page data and never emit credentials or secrets.
- **No heavy suite runtime**: Bunnia borrows MoonSuite engineering lessons (stable IDs, small deltas, reviewable actions, artifact links, budget diagnostics) without bundling a full suite platform.
- **No replacement for vendor mini-app DevTools**: Bunnia generates mini-app project files and preflight diagnostics. Final device preview, signing, and store submission still run in WeChat, Alipay, or TikTok developer tools.

## Current Capability Matrix

| Area | Status | Notes |
| --- | --- | --- |
| Platform-neutral tree and render planner (`core`) | Available | Counts nodes, events, canvas nodes, unwindowed/unkeyed/duplicate list keys, and scene pressure |
| Program state loop and patch plans (`program`) | Available | Pure update/view step model with bounded patch estimation |
| Agent chat, review, and trace UI (`agent`) | Available | Windowed message feeds, communication traces, tool result cards, and streaming chunk delta checks |
| Stylised map scenes and asset policy (`scene`) | Available | Layers, regions, markers, camera/viewport clipping, hit-target checks, and approved remote domain policy |
| Effects and backend contracts (`effects`) | Available | Snapshot-delta planning, platform capability checks, and secret-free `wx.request` adapter generation |
| WeChat Mini Program generator (`adapters/wechat`) | Available | Multi-page output, shared `bunnia.runtime.js`, route-local `*.data.js`, `bunnia.manifest.json`, and 1.5 MiB / 2 MiB package policy |
| Alipay and TikTok generators (`adapters/miniapp`) | Available (generic) | Generates `.axml` / `.ttml` projects, `bunnia.manifest.json`, `inspect`, `snapshot`, `watch`, and release-readiness reports |
| CLI workflow and starter scaffold (`cmd/main`, `tooling`) | Available | Supports `help`, `build`, `inspect`, `snapshot`, `watch`, `limits`, `ci-plan`, and `init` with local `moon.work` |
| Reference vertical slices (`examples/*`) | Available | Includes `agent_map`, `wenyu_overview`, and `moontown_miniapp` with a local mock backend script |

## Quick Start and Verification Commands

Inspect CLI commands without writing files:

```bash
moon run cmd/main -- help
```

Run core MoonBit checks and tests:

```bash
moon check
moon test
moon info && moon fmt
```

Build and inspect the default `agent_map` example with strict gates:

```bash
moon run cmd/main -- build --target wechat --strict --budget tight
moon run cmd/main -- inspect --target wechat --example agent_map --budget tight --render-budget tight
moon run cmd/main -- snapshot --target wechat --example agent_map --strict
```

Build and inspect the large-app `moontown_miniapp` slice:

```bash
moon run cmd/main -- build --target wechat --example moontown_miniapp --strict --budget large --render-budget large
moon run cmd/main -- inspect --target wechat --example moontown_miniapp --budget large --render-budget large
sh scripts/validate_moontown_ordinary_copy.sh
```

Run the canonical CI, boundary, and scaffold smoke scripts:

```bash
sh scripts/validate_boundaries.sh
sh scripts/scaffold_smoke.sh
sh scripts/ci.sh
```

## Boundaries and Limitations

- **WeChat package ceilings**: the WeChat release profile enforces a 2 MiB hard main-package limit and flags builds above 1.5 MiB with `split-recommended`. Subpackages are expected to stay at or below 2 MiB each and 30 MiB in total.
- **Alipay and TikTok depth**: Alipay and TikTok currently use the generic mini-app adapter in `adapters/miniapp`. WeChat remains the deepest target for runtime helpers and product dogfooding.
- **Pre-registry scaffolding**: `moon run cmd/main -- init` writes a local `moon.work` referencing the current Bunnia checkout for pre-registry development.
- **Local example backend**: `examples/moontown_miniapp/backend/local_backend.mjs` is a local development and smoke-test server for WeChat DevTools, not a production backend.
- **Strict gate sensitivity**: `--strict` fails builds on render, generated-file, patch, effect, build-profile, inspection, or release-readiness diagnostics. Large product slices require explicit `--budget large --render-budget large` flags.
