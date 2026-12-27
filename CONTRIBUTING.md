# Contributing to ARA 5209

Thanks for helping improve this home composting curator.

## Ground rules
- Keep everything trilingual: any user-facing text must exist in English, Portuguese (PT-BR) and Spanish.
- Keep it local-first: no accounts, no tracking, no sending user data to a server. Data stays in the browser.
- Keep the Crystal core in `src/` and the interface dependency-free.

## Before you open a pull request
Run both test suites and make sure they pass:

```sh
crystal spec
node tests/run.mjs
```

Describe what changed, why, and how you verified it. Small, focused changes are easiest to review.
