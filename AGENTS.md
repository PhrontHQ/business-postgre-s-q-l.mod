# AGENTS.md

This package is built on **mod**. Follow mod's conventions first.

**Before writing code, descriptors or seeds, read mod's `AGENTS.md` from the first of these that's available:**

1. `node_modules/mod/AGENTS.md`: the version this package is installed against.
2. `../mod/AGENTS.md`: a sibling checkout of mod.
3. https://raw.githubusercontent.com/PhrontHQ/mod/main/AGENTS.md (web page: https://github.com/PhrontHQ/mod/blob/main/AGENTS.md). This is `main`, which may be ahead of the mod version this package depends on.

If none can be read, say so before going further, and at least follow the summary below.

## Summary of mod's conventions (fallback only; mod's AGENTS.md wins)

- **Allocation:** `new Set()` then `.add(x)`, never `new Set([x])`; don't copy arrays you just created; use a Set for membership checks in loops; no `x || []` in hot getters.
- **Strings:** template literals, never `+` chains.
- **Naming:** method arguments are an article plus the type (`anIssueType`, `anOrganization`); say "type", never "kind"; `ownX` is stored, `x` is merged along the type chain; time ranges end in `TimeRange`, prototype references in `Type`.
- **Model:** derived properties set `isDerived: true`, plus a `definition` when FRB can express it; prototypes (`isType: true`) skip operational validation rules; structural property if the link is part of what the object is and doesn't change, role if it changes over time and its history matters.
- **Seeds:** readable `identifier`, UUIDv7 `uniqueId` generated with `mod/core/uuid.js`.

## Package-specific notes

- Module paths to mod classes start with `mod/` (e.g. `mod/data/model/party/organization.mjson`); paths to this package's own files are package-relative.
- Don't declare inverses from mod classes into this package; extend the mod class here instead.
- <!-- Add conventions specific to this package below. -->

`CLAUDE.md` should contain a single line: `See AGENTS.md.`
