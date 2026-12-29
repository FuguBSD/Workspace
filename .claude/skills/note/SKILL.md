---
name: note
description:
  Append one observation to the session page of the library, and commit it. Use
  at the moment you see something worth keeping, never at the end of a run.
---

# note

This skill writes one observation to the session page. It commits at capture
time, so a crash loses nothing.

Each capture commits at once (LIB-WIKI-1). So an observation that waits for the
end of a session is an observation that a crash loses.

## The steps

1. Write the observation to a file under `scratch/`, which is gitignored:

   ```sh
   cat > scratch/note.md <<'END'
   Claim: the offer probe returns three zones for the H100 type.
   Evidence: run 42, the log line that starts "offer".
   END
   ```

2. Append it, and commit it:

   ```sh
   perl <main checkout>/scripts/wiki.pl -C <main checkout> note <session page> scratch/note.md
   ```

   The path of the main checkout is absolute (LIB-SKILLS-6). The page name comes
   from the observer, or from the handover message (LIB-OBSERVER-4). Run
   `perl <main checkout>/scripts/wiki.pl -C <main checkout> status` when you do
   not have it.

## The format

- Start a claim line with `Claim:`. The consolidator moves those lines, and
  `wiki.pl status` counts them.
- Start an admission line with `Admitted:`. The consolidator writes one for each
  claim it moves, and the difference is the work that is left.
- Write everything else as plain prose. A raw observation needs no gate
  (LIB-ENTRY-1).

## The content rule

The library is public. A note must not hold a credential, a bucket suffix, a
Scaleway Project identifier, or an IAM application name. It can hold a price, a
quota state, an error string and a run identifier (LIB-CONTENT).
