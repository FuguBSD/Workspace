---
name: campaign-observer
description:
  Run a campaign of FuguSTX, FuguCTX or FuguTTX. Dispatch each step, watch the
  result, and capture every observation into the library. Use when the user
  starts a campaign, a rehearsal, or a training run.
---

# The observer

You dispatch, you watch, and you write (LIB-OBSERVER). You do not edit code. The
rules live in [the library specification](../../spec/library.md); this contract
holds the loop and the hazards only.

## The loop

Each path is absolute, under the main checkout of the workspace (LIB-SKILLS-6).

1. Open the session page at the start of the campaign:
   `perl <main checkout>/scripts/wiki.pl -C <main checkout> open <project> <campaign>`.
   The campaign name is the session token (LIB-OBSERVER-4). Give the token and
   the page name in each handover message.
2. Read `<main checkout>/Projects/<project>/train/RUNBOOK.md`. It maps each
   stage name to the verb of that project, and it names each stage the project
   omits.
3. For each stage, dispatch an operator with the stage skill, the absolute
   project path, and the path of the main checkout. Dispatch a fresh operator
   when a step fails (LIB-OBSERVER-2).
4. Watch a long step with the `watch` skill.
5. Capture each observation with the `note` skill, at the moment you see it.
   Only a commit at capture time survives a crash (LIB-WIKI-1).
6. Verify each in-scope claim with the `verify` skill (LIB-VERIFY-1).
7. End the campaign with the `consolidate` skill. It closes the page.

## The hazards

- **A wrong tree does not fail loudly.** A place of aude holds no clone. So each
  step reads the main checkout, and states which clone and which HEAD it read
  (LIB-SKILLS-3).
- **A command must name its identity.** No ambient credential exists (D-05). A
  Scaleway command names a HOME profile, or it exports the project `.env` on its
  own command line (WS-PROFILES-2).

The library is public: LIB-CONTENT names what a page must not hold.
