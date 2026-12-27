# Handoff

For the next chat. Read this first, then `COVERAGE.md`, then the Lean files.

## Where things stand

- Chapters 2, 3 and 4 are formalized, build cleanly, and are pushed to `main` at
  https://github.com/aashutoshav/gita-formal (last chapter commit: `7a682dc`).
- **Next: Chapter 5.** The user has not said "start" yet. Chapters 1 and 6–18 are untouched.
- The last section of `CLAUDE.md`, "What I want you to do right now", describes the Chapter 2
  setup. **It is finished; do not redo it.** The ground rules above it still apply.

| Chapter | Encoded | Data | Textual premises | Bridges | Theorems |
|---|---|---|---|---|---|
| 2 | 51 of 72 | 21 | 61 | 12 | 46 |
| 3 | 29 of 43 | 14 | 38 | 3 | 27 |
| 4 | 28 of 42 | 14 | 29 | 2 | 24 |

## Working with the user

- They are new to Lean. Explain in plain English, and show little code.
- They want to judge the interpretive choices. The rhythm so far: read the verses, build the
  chapter, present each choice (verses, problem, choice, what is lost if rejected), get a
  verdict, mark it "**Accepted by the project author**" in the docstring and in `COVERAGE.md`,
  then commit.
- Commit and push only when they say so. Work goes straight to `main`.

## Commands

`lake` is not on the PATH, so use the full path (Lean 4.37.1, no Mathlib):

```bash
~/.elan/bin/lake build
```

```bash
grep -rnE '\b(sorry|admit)\b' Gita/
```

The grep must print nothing. The first one must end in "Build completed successfully".

## Rules

1. Read every verse from `data/gita.json` first, never from memory. Do not modify `data/` or
   `scripts/`.
2. No `sorry` or `admit`. No Lean `axiom` command either: premises are fields of classes.
3. Do not edit `Core.lean` or earlier chapters. If `Core.lean` really needs a change, stop and
   explain it to the user first.
4. Reuse earlier declarations. Do not duplicate them.
5. Prefer proving a verse from earlier premises to adding a new one (4.21, 4.22 and 4.36 were
   proved this way).
6. If a bridge looks like something a later chapter states, check that verse in the data, then
   mark it `-- forward-ref: possibly discharged in Ch N` and list it in `COVERAGE.md`.
7. Do not claim more in a docstring than the theorem proves.

## How the code is organized

- **`Gita/Core.lean`**: the vocabulary as classes, `Sorts → Cosmos → Agency → World`, plus
  `GunaVocab` (used from Ch 3), `DevotionVocab` (used from Ch 4) and `FieldVocab` (unused, for
  Ch 13). It asserts nothing except that time is preordered.
- **`Gita/ChNN.lean`**, each with the same parts:
  - a vocabulary class for new words (`ActionVocab` in Ch 3, `KnowledgeVocab` in Ch 4);
  - `class Textual`: premises named `bg_N_verse`;
  - `class Interp`: bridges, named `interp_…` in Ch 2 and `interp_bg_N_…` from Ch 3 on;
  - theorems whose signatures list exactly the premise classes they use, for example
    `[Ch02.Textual] [Ch02.Interp] [Textual]`, and whose docstrings name reused premises and
    bridges;
  - `recorded`: verses kept as data, with short paraphrases.
- **`Gita/Model.lean`**: one construction, `world P`, with parameters `Params`: time, phases,
  Selves, and who is `lost` when. Instances: `wheel` (finite), `line` (time is `Nat`),
  `twoEras` (Arjuna is lost, then freed). `Reading` bundles the added vocabularies and `AllHold`
  all premises. Main results: `finite_model`, `linear_time_model`, `one_self_model`,
  `many_selves_model`, `not_degenerate`, `obedient_arjuna_model`, and `ChNN.consistent`.
- **`COVERAGE.md`**: totals, one row per verse, forward references, and the numbered
  interpretive decisions (1–19 so far). Edit it directly.

## Steps for a new chapter

1. Read the verses and look for clashes with accepted premises.
2. Write `Gita/ChNN.lean` and import it in `Gita.lean`, before `Gita.Model`.
3. In `Model.lean`: interpret the new vocabulary, prove `textualₙ` and `interpₙ`, add fields to
   `Reading` and `AllHold`, extend `reading` and `all_hold`, and add `ChNN.consistent`. Keep
   `obedient_arjuna_model` true: it shows that the teaching can be followed.
4. Build, grep, and run the audit below.
5. Update `COVERAGE.md`: a row for every verse, and the lists of unused premises in the
   *earlier* chapters, since new chapters put some of them to use.

## Distinctions that must stay separate

Merging any of these pairs is provably contradictory, or clashes with accepted premises:

| Pair | Why | Theorem |
|---|---|---|
| `HasBeing` / `ManifestAt` | 2.16 against 2.14 | `Ch02.being_is_not_manifestation` |
| `NeedsToDo` / `Ought` | 3.17 against "fight" | `Ch03.no_need_is_not_no_ought` |
| `Performs` / `ReallyDoes` | 4.13, 4.20 | `Ch04.performing_is_not_doing` |
| `TakesForm` / `Wears krishna` | 4.8 against 2.51 | `Ch04.descent_is_not_rebirth` |
| `Withdrawn` / `Abstinent` / `OrgansRestrained` | 2.58, 2.59, 3.6 | see `Ch02.bg_2_59` |

Rebirth (2.22) applies only to those not `Released`. One Self or many is deliberately
undecided; do not settle it without asking the user.

## Decisions by the user

- **Accepted or decided explicitly:** the grief bridge; `interp_ought`; `interp_2_55_marks` (the
  steady have no desire at all); `interp_taste_is_desire` (chosen to fit the previous one);
  `interp_battle_two_outcomes` (their reason: the war is not over while Arjuna lives); all of
  Ch 3's bridges and its readings of 3.16 and 3.17; both Ch 4 bridges, Krishna's descent, and
  `Performs` / `ReallyDoes`.
- **Presented without objection, not explicitly accepted:** the other seven Ch 2 bridges.

## Open forward references

| Bridge | Check at |
|---|---|
| `interp_bg_4_attaining_releases` | 8.16 |
| `interp_bg_3_sattva_excludes_rajas` | 14.10 |
| `interp_bg_3_alms_not_kshatriya` | 18.43 |
| `interp_bg_3_own_duty_obligatory` | 18.48 |

Also left for later: the renunciation half of 3.4 (Ch 5 and 18), and 3.33 (compare 18.59).

## First look at Chapter 5

Nothing is built. These are points noticed while skimming the verses, not decisions:

- **What "renunciation" means.** 5.2 says it and karma-yoga both liberate, but karma-yoga
  excels. 5.3 calls one who neither hates nor craves a constant renouncer, 5.6 says
  renunciation is hard without yoga, and 5.13 has actions given up "mentally". Physical
  inaction is ruled out by 3.5.
- **The doer.** 5.8 ("I certainly do not do anything"), 5.13 and 5.14 ("it is Nature that acts")
  should reuse `ReallyDoes`, `ThinksDoer` and `Impels`, and may put `bg_3_5_gunas` to use.
- **Possible clash:** 5.11 has yogis act "for their own purification", while the wise seek no
  result (3.18).
- **One Self or many:** 5.7 ("the Self of the selves of all beings") presses on this. Ask.
- **What covers knowledge:** ignorance in 5.15, desire in 3.39.
- **Likely reuse:** `OneWithBrahman` (5.24–26), `Released` for "non-returning" (5.17),
  `bg_2_14_transient` (5.22), `Peaceful` (5.12, 5.29), `InBrahman` (5.19–20).
- 5.8–9 share one translation, and so do 5.27–28. Encode each pair once.

## Lean pitfalls met so far

- `export GunaVocab (Predominates)` fails as ambiguous outside `Core.lean`. Write
  `GunaVocab.Predominates`.
- In a new chapter, use `open Gita.Ch02 hiding Textual Interp recorded`, and likewise for the
  other chapters, or the class names collide.
- In `Model.lean`, pass instances explicitly (`@Ch04.Textual (world P) …`) and start with
  `apply @ChNN.Textual.mk …`; `constructor` does not work there. Each class takes only the
  vocabularies it mentions: `Ch04.Interp`, for example, takes no `ActionVocab`.
- `simp` unfolds the model only if every vocabulary projection is listed, as the macros
  `compute` and `compute₃` do. Short term proofs are often easier.
- When a statement fails to elaborate, Lean also warns that the declaration "uses `sorry`". Fix
  the first error and the warning goes away.

## Premise audit

Checks that no theorem depends on a foreign axiom, that signatures list exactly the premise
classes used, and which premises are still unused. Add new chapters to `chapters`. Save it
outside the repository, for example as `/tmp/audit.lean`, and run
`~/.elan/bin/lake env lean /tmp/audit.lean` from the project folder. `BAD`, `AXIOM` and
`MISMATCH` lines are problems; `UNUSED` lines are only information.

```lean
import Lean
import Gita
open Lean Elab Command

def chapters := [`Gita.Ch02, `Gita.Ch03, `Gita.Ch04]
def classes := chapters.flatMap fun c => [c ++ `Textual, c ++ `Interp]

/-- Premises used by `n`, directly or through other project declarations. -/
partial def deps (env : Environment) (n : Name) : StateM (NameSet × NameSet) Unit := do
  if (← get).1.contains n then return
  modify fun (a, b) => (a.insert n, b)
  let some c := env.find? n | return
  let body := match c.value? (allowOpaque := true) with
    | some v => v.getUsedConstants
    | none => #[]
  for u in c.type.getUsedConstants ++ body do
    if classes.any (·.isPrefixOf u) then
      let s := u.getString!
      if s.startsWith "bg_" || s.startsWith "interp_" then
        modify fun (a, b) => (a, b.insert u)
    else if (`Gita).isPrefixOf u then deps env u

run_cmd do
  let env ← getEnv
  let mut all : NameSet := {}
  for (n, c) in env.constants.toList do
    if (`Gita).isPrefixOf n && !n.isInternal then
      if let .axiomInfo _ := c then logInfo m!"AXIOM {n}"
      if let .thmInfo _ := c then
        for a in (← liftCoreM (collectAxioms n)) do
          unless a ∈ [``propext, ``Classical.choice, ``Quot.sound] do logInfo m!"BAD {n} {a}"
        if chapters.any (·.isPrefixOf n) && n.components.length == 3 then
          let ((), (_, d)) := (deps env n).run ({}, {})
          all := d.foldl (·.insert ·) all
          for k in classes do
            let sig := c.type.getUsedConstants.contains k
            let use := d.toList.any (k.isPrefixOf ·)
            if sig != use && n.getString! != "consistent" then
              logInfo m!"MISMATCH {n} {k} signature={sig} used={use}"
          logInfo m!"THM {n} <- {d.toList.map (·.getString!)}"
  for k in classes do
    for f in getStructureFields env k do
      unless all.contains (k ++ f) do logInfo m!"UNUSED {k} {f}"
```
