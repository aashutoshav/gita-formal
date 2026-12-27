# Handoff

For the next chat. Read this first, then `COVERAGE.md`, then the Lean files.

## Where things stand

- Chapters 2 to 5 are formalized, build cleanly, and are pushed to `main` at
  https://github.com/aashutoshav/gita-formal.
- The user accepted all of Chapter 5's interpretive choices.
- **Next: Chapter 6.** The user has not said "start" yet. Chapters 1 and 6–18 are untouched.

| Chapter | Encoded | Data | Textual premises | Bridges | Theorems |
|---|---|---|---|---|---|
| 2 | 51 of 72 | 21 | 61 | 12 | 46 |
| 3 | 29 of 43 | 14 | 38 | 3 | 27 |
| 4 | 28 of 42 | 14 | 29 | 2 | 24 |
| 5 | 28 of 29 | 1 | 29 | 1 | 32 |

## Working with the user

- They are new to Lean. Explain in plain English, and show little code.
- They want to judge the interpretive choices. The rhythm so far: read the verses, build the
  chapter, present each choice (verses, problem, choice, what is lost if rejected), get a
  verdict, mark it "**Accepted by the project author**" in the docstring and in `COVERAGE.md`,
  then commit.
- Commit and push only when they say so. Work goes straight to `main`.
- They asked for `HANDOFF.md` and `CLAUDE.md` to be kept up to date always. Update both, and
  `COVERAGE.md`, as part of every chapter.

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
5. Prefer proving a verse from earlier premises to adding a new one (4.21, 4.22, 4.36, 5.5,
   5.7, 5.8–9 and 5.27–28 were proved this way).
6. If a bridge looks like something a later chapter states, check that verse in the data, then
   mark it `-- forward-ref: possibly discharged in Ch N` and list it in `COVERAGE.md`.
7. Do not claim more in a docstring than the theorem proves.
8. The English in the data can be corrupted. If a verse reads oddly, compare `data/verse.json`
   (Sanskrit) and the other translators in `data/translation.json`, and tell the user. Known
   case: 5.19, "mirth" for "birth".

## How the code is organized

- **`Gita/Core.lean`**: the vocabulary as classes, `Sorts → Cosmos → Agency → World`, plus
  `GunaVocab` (used from Ch 3), `DevotionVocab` (used from Ch 4) and `FieldVocab` (unused, for
  Ch 13). It asserts nothing except that time is preordered.
- **`Gita/ChNN.lean`**, each with the same parts:
  - a vocabulary class for new words (`ActionVocab` in Ch 3, `KnowledgeVocab` in Ch 4,
    `RenunciationVocab` in Ch 5);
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
  interpretive decisions (1–27 so far). Edit it directly.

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

Merging any of these pairs is provably contradictory, clashes with accepted premises, or empties
a verse of content:

| Pair | Why | Theorem |
|---|---|---|
| `HasBeing` / `ManifestAt` | 2.16 against 2.14 | `Ch02.being_is_not_manifestation` |
| `NeedsToDo` / `Ought` | 3.17 against "fight" | `Ch03.no_need_is_not_no_ought` |
| `Performs` / `ReallyDoes` | 4.13, 4.20 | `Ch04.performing_is_not_doing` |
| `TakesForm` / `Wears krishna` | 4.8 against 2.51 | `Ch04.descent_is_not_rebirth` |
| `RenouncesActions` / performing no act | 5.2 against 3.5 | `Ch05.renunciation_is_not_inaction` |
| `ForPurification` / `SeeksResult` | 5.11 against 2.47 | `Ch05.purification_is_not_a_sought_result` |
| `Ignorant` / lacking `HasKnowledge` | 5.15 against 4.38 | `Ch05.ignorance_is_not_lack_of_knowledge` |
| `Withdrawn` / `Abstinent` / `OrgansRestrained` | 2.58, 2.59, 3.6 | see `Ch02.bg_2_59` |

Rebirth (2.22) applies only to those not `Released`. One Self or many is deliberately
undecided; do not settle it without asking the user. 5.7's "the Self of the selves of all beings"
was left out for this reason (`Ch05.bg_5_7_one_self`). **The user decided to settle the question
at Chapter 13, not before; raise it with them there.** Verses to weigh, checked in the data:

- toward one Self: 10.20, 13.3 (one knower in all the fields), 13.17 ("undivided, appears
  divided"), 13.31, 13.34 (one sun), 18.20–21 (seeing one entity is sattvic, seeing distinct
  selves rajasic);
- toward many, or a real difference: 2.12 ("I … you … these rulers"), 15.7 (the soul is "a part
  of Mine"), 15.16–17 (the Supreme Person "is different");
- as a way of seeing: 4.35, 6.29–32.

## The schools (Advaita, Vishishtadvaita, Dvaita)

Agreed with the user: the schools' disagreements go in the table "Where the schools differ" at the
end of `COVERAGE.md`, never into a chapter's premises. Add a row only when one of our choices
touches a real dispute, and say so when a choice is not neutral. An idea for after Chapter 18, not
decided: optional files such as `Gita/Schools/Advaita.lean`, each adding one school's premises on
top of the finished base, with no chapter depending on them.

## Results worth reusing

- `Ch05.in_brahman_is_released`: `InBrahman` gives steady, enlightened, released and unbound, at
  once. Any later verse that ends in "established in Brahman" now gets release for free.
- `Ch05.bg_5_26`: controlled senses and Knowledge give `OneWithBrahman`.
- `Ch05.sin_binds`: sin implies bondage and no release.
- `Ch03.steady_is_released`, `Ch04.knowledge_ends_desire`, `Ch02.bg_2_70_happy`.

## Decisions by the user

- **Accepted or decided explicitly:** the grief bridge; `interp_ought`; `interp_2_55_marks` (the
  steady have no desire at all); `interp_taste_is_desire` (chosen to fit the previous one);
  `interp_battle_two_outcomes` (their reason: the war is not over while Arjuna lives); all of
  Ch 3's bridges and its readings of 3.16 and 3.17; both Ch 4 bridges, Krishna's descent, and
  `Performs` / `ReallyDoes`.
- **Also accepted (Ch 5):** decisions 20–27, including `interp_bg_5_sankhya_renounces`, and
  waiting for Ch 13 on "the Self of the selves of all beings" (5.7).
- **Presented without objection, not explicitly accepted:** the other seven Ch 2 bridges.

## Open forward references

| Bridge | Check at |
|---|---|
| `interp_bg_4_attaining_releases` | 8.16 |
| `interp_bg_3_sattva_excludes_rajas` | 14.10 |
| `interp_bg_3_alms_not_kshatriya` | 18.43 |
| `interp_bg_3_own_duty_obligatory` | 18.48 |
| `interp_bg_5_sankhya_renounces` | 18.49 |

Also left for later: the renunciation half of 3.4 (Ch 18; Ch 5 did not take it up), 3.33
(compare 18.59), and what `RenouncesActions` amounts to (6.1–2, 18.2).

## First look at Chapter 6

Only 6.1–4 have been read. These are points noticed, not decisions:

- **6.1–2 call the karma-yogi a monk** and say that what is called monasticism *is* yoga, while
  5.2 ranks karma-yoga above renunciation. Compare `RenouncesActions`, `ConstantRenouncer` and
  `RenouncesMentally` before adding a word. 6.1 also denies that the "actionless" one is a monk,
  which agrees with `Ch05.renunciation_is_not_inaction`.
- **6.3 may clash with 3.5:** once one has ascended to yoga, "inaction alone" is the means, but
  nobody is ever without action.
- **The practice of 5.27** is kept as data (`Ch05.bg_5_27_practice`), for Chapter 6 to develop.

## Lean pitfalls met so far

- `export GunaVocab (Predominates)` fails as ambiguous outside `Core.lean`. Write
  `GunaVocab.Predominates`.
- In a new chapter, use `open Gita.Ch02 hiding Textual Interp recorded`, and likewise for the
  other chapters, or the class names collide.
- Inside a chapter, a theorem may share its name with a premise (`Ch05.bg_5_20`). After the
  theorem, the bare name means the theorem; write `Textual.bg_5_20` for the premise.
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

def chapters := [`Gita.Ch02, `Gita.Ch03, `Gita.Ch04, `Gita.Ch05]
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
