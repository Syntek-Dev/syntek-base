# BUG: the mobile app never declared `@babel/runtime`, and pnpm's `NODE_PATH` hid it

| Field            | Value                                                       |
| ---------------- | ----------------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                         |
| **Story doc**    | N/A — cross-cutting                                         |
| **Story plan**   | N/A — cross-cutting                                         |
| **Severity**     | Medium                                                      |
| **Date found**   | 24/12/2026                                                  |
| **Last Updated** | 24/12/2026                                                  |
| **Found during** | MAP-BUN-TOPOLOGY tracer run 4 (N-011), then a debug session |
| **Reporter**     | Claude (run-4 skeptic; root cause confirmed in this repo)   |

**Status:** Fixed
**Status note:** Fixed on `pm/resolve-bun-mobile-tracers` 24/12/2026; `Verified` once the mobile suite passes under Bun with the fix in place

---

## 1. Summary

`babel-preset-expo` turns on `@babel/plugin-transform-runtime`, so every transformed app file
requires `@babel/runtime/helpers/*` from `code/src/mobile`, but `code/src/mobile/package.json`
never declared `@babel/runtime`. The mobile Jest suite passed only through pnpm's bin shim.

## 2. Environment

| Aspect      | Value                                                       |
| ----------- | ----------------------------------------------------------- |
| **Surface** | Mobile (Expo 58, React Native 0.88.1) — Jest                |
| **Route**   | N/A — test suite                                            |
| **Env**     | local, Linux x86_64, Node v26.13.0, pnpm 12.18.0, Bun 1.4.5 |
| **Build**   | `dev` at `80540995`; a fresh render of it (tracer run 4)    |

## 3. Reproduction steps

1. Install the repository with today's lock (`bash code/src/scripts/mobile/install.sh`).
2. `cd code/src/mobile && env -u NODE_ENV -u NODE_PATH node ./node_modules/jest/bin/jest.js --passWithNoTests --ci`
   — Jest without pnpm's shim, which is how Bun or any direct invocation runs it.
3. Observe: 3 of 3 suites fail with `Cannot find module '@babel/runtime/helpers/interopRequireDefault' from 'lib/invariant.ts'`.

## 4. Expected vs Actual

|              | Behaviour                                                                                             |
| ------------ | ----------------------------------------------------------------------------------------------------- |
| **Expected** | The suite passes however Jest is launched, because the app declares what its transformed code imports |
| **Actual**   | It passes only through `pnpm exec jest`; any other launcher fails every suite                         |

## 5. Root-cause analysis

- `@babel/runtime` is an **optional peer** of `babel-preset-expo` (`^7.20.0`), so the consuming app
  must provide it. The transformed `lib/invariant.ts` carries six bare `@babel/runtime/helpers/*`
  requires (read from Jest's transform cache).
- pnpm's generated `code/src/mobile/node_modules/.bin/jest` exports `NODE_PATH` including
  `node_modules/.pnpm/node_modules` — the hidden hoist — where `@babel/runtime` sits only because
  other packages pull it in. Both Jest's resolver and Node honour `NODE_PATH`, so
  `code/src/scripts/mobile/test.sh` passed.
- Bun writes no such shim, and run 4's harness launched Jest directly, so both failed. Ruled out:
  a stale Jest cache (cleared; still passed through pnpm), and a change between babel-preset-expo
  58.0.24 and 58.0.31 (no runtime-handling difference). Run 4's "the shipped lock fails too" result
  came from the same shim-free launch, so it shows the same defect rather than a separate one.

## 6. The fix

**Approach:** declare `"@babel/runtime": "^7.20.0"` in the mobile app's `dependencies` — Metro bundles
the helpers into the shipped app, so it is a runtime need, not tooling; the range is the preset's
peer range.

**Files touched:**

- `code/src/mobile/package.json` — the declaration
- `pnpm-lock.yaml` — three lines under the `code/src/mobile` importer, through `mobile/install.sh`;
  `7.29.7` was already in the lock, so nothing else moved

## 7. Regression test (write the failing test FIRST — TDD)

`code/src/mobile/__tests__/babel-runtime-declared.test.ts` reads the manifest rather than resolving
the module — a resolve-based test passes under the shim — and asserts `@babel/runtime` is declared
within `babel-preset-expo`'s installed peer range. Seen **red** before the fix (2 of 2 failed, through
the shim and without it) and **green** after.

## 8. Impact & related stories

No story owns it. It blocks a Bun mobile path (MAP-BUN-TOPOLOGY N-011, S-01) and any launcher other
than pnpm's; MAP-REPLIT-SURFACE N-022 keeps this tree, so it ships to Replit-targeted projects.

## 9. Verification

- `bash code/src/scripts/mobile/test.sh --coverage` — 4 of 4 suites, 18 tests, 100% coverage
- The reproduction command in Section 3 — 4 of 4 suites pass (3 of 3 failed before)
- `mobile/lint.sh`, `mobile/typecheck.sh`, `mobile/bundle.sh`, `dependencies/audit.sh --ecosystem javascript` — exit 0
- Independent QA pass — no regression

**Sign-off:** pending the Bun re-run that moves this to `Verified`.

## Cross-references

- `../01-FEATURE-MAPS/MAP-BUN-TOPOLOGY.md` — N-011 and the run-4 evidence
- `~/.local/share/syntek-base-evidence/24-12-2026/bun-run4/n011-skeptic/` — the measured failure
