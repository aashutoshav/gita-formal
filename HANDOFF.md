# Handoff

For the next chat. Read this first, then `COVERAGE.md`, then the Lean files.

## Where things stand

- **All 18 chapters are formalized** and proved consistent together (`Ch18.consistent`): 701 verses, 499 formalized and 202 kept as data; 451 textual premises, 32 bridges, 547 theorems in the chapter files.
- `README.md` introduces the project and `SUMMARY.md` explains it in plain English. Both quote the counts below and name bridges and open questions: update them whenever those change.
- All chapters were accepted by the user and pushed to `main`. **The corrections after the comparison with the translators (decisions 215–235) are built, proved consistent, audited and pushed.**
- With chapter 8 the user had 2.22 in `Ch02.lean` and 6.41 and 6.43 in `Ch06.lean` corrected.
- At Chapter 13 the user decided that **one Self or many stays open** (decision 114).
- **The user wants the corrected meaning formalized, never a mistake in the English.** Where the Sanskrit and the English differ, follow
  the Sanskrit and say so. One deliberate exception so far: 7.19 (decision 46). Chapters 2 to 4 were compared after
  Chapter 14, and 3.43, 3.31 and 3.20 corrected in `Ch03.lean` (decisions 142–144), with `bg_5_10_teaching` and `bg_6_18_knower` adapted.
- At Chapter 15 the user decided that **reaching the highest Goal is the same as attaining Krishna** (decision 145,
  bridge `interp_bg_15_goal_is_attaining_krishna`). Decisions 146–159 are accepted too.
- At Chapter 16 the user decided that **whether the demoniac are lost forever stays open** (decision 160): keep `demoniac_later_freed_model` and `lost_forever_model` true.
  The bridge `interp_bg_16_demoniac_is_evildoer` and decisions 161–171 are accepted too.
- At Chapter 17 the user decided that **17.1 stays open** (decision 172: those who cast scripture aside but have faith): keep `scripture_question_is_open` true. Decisions 173–183 are accepted too.
- **Chapter 1 was done after Chapter 17.** The user decided the status of Arjuna's argument: a *named argument* (decision 184). Each step of Arjuna's argument is stated (`Ch01.Step`, `Ch01.Claim`) and none is a
  premise. Decisions 185–195 are accepted too, including that Duryodhana stays out of `Core.lean`. `Ch01.lean` imports chapters 2 to 16, and no chapter may depend on it, except 18.
- At Chapter 18 the user chose, for four verses, the reading that fits the rest, since the chapter gathers up the whole (decisions 196–199): 18.47 (one's duty is never the *source* of a sin), 18.66 ("all dharmas" stays open), 18.2 (two definitions), 18.73 (an event).
  They know that the fit is then no evidence that the poem agrees with itself.
- **Rule from the user (decision 200): the Gita is what Krishna says.** Arjuna's words tell us only about Arjuna, whether said before or after the teaching. `Ch10` once took a premise from Arjuna's words (10.15); since decision 225 it rests on 10.2 and 7.26 (`bg_10_2_alone`).
- Decisions 201–214 are accepted too. **Next:** nothing is agreed; see "Ideas for what comes next".
- **All premises were compared with the seven translators** at the user's request; the report is `TRANSLATIONS.md`. The user then had 13 premises corrected, 9 guarantees softened, and 3.9 (with 4.23) and 2.51 corrected: decisions 215–224.
  They accepted the new bridge `interp_bg_3_clinging_binds` (218), knowing that it is proved independent of the rest. 215–224 are all accepted: 215 and 216 after seeing each with its Sanskrit, the rest together. The six readings still open were then settled (decisions 225–230): 10.15, 17.4, 3.15 and 6.7 changed, 4.35 and 11.32 kept. These are accepted too, including that 17.4 now excludes worshipping two kinds of beings at one moment. **The corrected wording was then rechecked by three fresh readers:** nothing contradicts its verse; "The second check" at the end of `TRANSLATIONS.md` lists what they found. At the user's request four premises (4.38, 13.25, 9.9, 6.27) and many comments were corrected: decisions 231–235, built, proved consistent, audited, accepted and pushed. The user was told that 18.45 could support a bridge from karma-yoga to being perfected in yoga (4.38), and it was left out. The data has translators only, no commentaries.
- **The user's rule: an earlier "Accepted" is no reason to keep a reading.** Judge each by the Sanskrit and by how it fits the whole.

| Chapter | Encoded | Data | Textual premises | Bridges | Theorems |
|---|---|---|---|---|---|
| 1 | 18 of 47 | 29 | 8 | 0 | 20 |
| 2 | 51 of 72 | 21 | 62 | 12 | 47 |
| 3 | 29 of 43 | 14 | 38 | 4 | 27 |
| 4 | 28 of 42 | 14 | 30 | 2 | 24 |
| 5 | 28 of 29 | 1 | 29 | 1 | 33 |
| 6 | 34 of 47 | 13 | 32 | 4 | 32 |
| 7 | 24 of 30 | 6 | 33 | 2 | 35 |
| 8 | 23 of 28 | 5 | 18 | 1 | 29 |
| 9 | 29 of 34 | 5 | 23 | 0 | 27 |
| 10 | 17 of 42 | 25 | 13 | 0 | 23 |
| 11 | 19 of 55 | 36 | 7 | 0 | 24 |
| 12 | 19 of 20 | 1 | 16 | 1 | 27 |
| 13 | 30 of 35 | 5 | 22 | 1 | 30 |
| 14 | 24 of 27 | 3 | 23 | 1 | 31 |
| 15 | 18 of 20 | 2 | 21 | 1 | 31 |
| 16 | 18 of 24 | 6 | 24 | 1 | 24 |
| 17 | 27 of 28 | 1 | 12 | 0 | 29 |
| 18 | 63 of 78 | 15 | 40 | 1 | 54 |

## Working with the user

- They are new to Lean. Explain in plain English, and show little code.
- They want to judge the interpretive choices. The rhythm so far: read the verses, build the
  chapter, present each choice (verses, problem, choice, what is lost if rejected), get a
  verdict, mark it "**Accepted by the project author**" in the docstring and in `COVERAGE.md`,
  then commit.
- Commit and push only when they say so. Work goes straight to `main`.
- They like having the flaws in the English pointed out from the Sanskrit. Do it in every chapter, in a short table.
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
   5.7, 5.8–9, 5.27–28, 6.5, 6.8 and 6.17 were proved this way).
6. If a bridge looks like something a later chapter states, check that verse in the data, then
   mark it `-- forward-ref: possibly discharged in Ch N` and list it in `COVERAGE.md`.
7. Do not claim more in a docstring than the theorem proves.
8. The English in the data can be corrupted. If a verse reads oddly, compare `data/verse.json`
   (Sanskrit) and the other translators in `data/translation.json`, and tell the user. Known
   cases: 3.43, "vanishes" for the command "slay"; 3.31, "constantly" missing; 3.20, "strove to attain" for "attained"; 2.45, "worldliness"
   for "the three qualities"; 2.6, "kill" for "live"; 3.7 and 3.28, "organs" misplaced. In chapters 5 to 7: 5.19, "mirth" for "birth"; 5.3, second line missing; 6.30, first clause garbled; 6.35,
   "untamable" for "hard to restrain"; 6.1, "afire" for "a fire". Bracketed sentences, as in 7.29,
   are commentary and not the verse. One Sanskrit verb may get several English ones (7.19). In
   chapter 8: 8.16, "return" for "rebirth"; 8.19, "of its own accord" for "helplessly"; 8.25,
   scrambled; 8.11, a misplaced clause. There Adidevananda's text is a near copy of Gambirananda's, so
   check that the translators really differ before counting them as witnesses. In chapter 9: 9.22,
   "non-different from Me" for "single-minded"; 9.15, scrambled; 9.3, "disregarding" for "without faith
   in"; 9.25, "the Beings" are spirits; 9.32, a bracketed note. In chapter 10: 10.4, "fear" missing; 10.23, eleven
   names for "Shankara"; 10.25, two clauses run together; 10.36, "end" for "splendor" and "excellence" for
   "victory"; 10.41, a misplaced bracket. The same English word can stand for two Sanskrit ones ("majesty",
   10.2 and 10.7), and one Sanskrit word for two English ones (*dhāma*, "abode" in 8.21, "Light" in 10.12). In chapter 11:
   11.30, two clauses merged; 11.43, scrambled; 11.48, an added clause on grace; 11.40, "East" for "in front". In chapter 12:
   12.17, "fret" for "hate"; 12.16, "fear" for "distress"; 12.11, "afterwards" for "then"; 12.10, a garbled bracket. Several
   verses there are one sentence split in two. In chapter 13: 13.32, "without end" for "without qualities"; 13.33, "bodies" for
   "the body"; 13.28–29, "truly" for "alike"; 13.22, "contact" for "attachment"; 13.18, "the Known" for "to be reached by knowledge";
   13.1 has no translation. In chapter 14: 14.5, the verb "bind" lost ("are the immutable embodiments belonging to the body"); 14.25,
   "dualities" for "qualities" (Sivananda too); 14.2, "identity" for "sameness of nature"; 14.3–4, "sustainer" for "Brahman"; 14.12,
   "restlessness" for "activity"; 14.13, "non-discrimination" for "absence of light"; 14.14, "exclusively" for "strongly"; 14.15, "stupid
   species" for "wombs of the deluded"; 14.24, "iron" for "stone"; 14.27, a list in apposition for "of … of …". In chapter 15: 15.6, "to which
   they do not return" for "having gone to which, they do not return"; 15.8, the order reversed, "departs" on assuming a body; 15.16, "existing as Maya" for "unchanging" and "people" for
   "Persons"; 15.20, "fulfills their duties" for "has done what was to be done"; 15.5, "non-discrimination" for "delusion" and "association" for "attachment"; 15.3–4, one sentence split. In chapter 16: 16.19, "forever" for
   "unceasingly"; 16.5, "is Liberation" for "is for liberation"; 16.10, "bad adjectives" for "false notions"; 16.4, seven items for six; 16.2, "control of the inner self" for "peace"; 16.20–21, "souls"
   for "deluded" and "destroys the soul" for "ruinous to oneself". In chapter 17: 17.26, "coming into being" for "being real"; 17.10, "not properly cooked" for "past its time", and "leftovers" missing;
   17.1, "ignoring" for "having cast aside"; 17.6, "organs" for "elements"; 17.17, "self-controlled" for "steadfast". In chapter 1: 1.3, "disciple of Drupada" for his son; 1.8, "Jayadratha" added; 1.18, "together" for "each his own"; 1.34, fathers, sons and grandfathers missing; 1.42, "and the family" missing;
   1.44, "inevitable" where this text has "indefinite"; 1.24–25, 1.32–34 and 1.38–39, one sentence repeated. In chapter 18 see the table in `COVERAGE.md`; the worst are 18.13, "Vedanta" for "Sankhya"; 18.49, "monasticism" and "free from duties"; 18.66, "rites and duties" for "*dharmas*". The verses are in the list `verses` of `data/gita.json`, each with `chapter` and `verse`.

## How the code is organized

- **`Gita/Core.lean`**: the vocabulary as classes, `Sorts → Cosmos → Agency → World`, plus
  `GunaVocab` (used from Ch 3), `DevotionVocab` (used from Ch 4) and `FieldVocab` (used from
  Ch 13). It asserts nothing except that time is preordered.
- **`Gita/ChNN.lean`**, each with the same parts:
  - a vocabulary class for new words (`ActionVocab` in Ch 3, `KnowledgeVocab` in Ch 4,
    `RenunciationVocab` in Ch 5, `MeditationVocab` in Ch 6, `SeekerVocab` in Ch 7, `DepartureVocab` in Ch 8,
    `ImmanenceVocab` in Ch 9, `VibhutiVocab` in Ch 10, `VisionVocab` in Ch 11,
    `DevoteeVocab` in Ch 12, `KnowerVocab` in Ch 13, `QualityVocab` in Ch 14, `SupremeVocab` in Ch 15,
    `NatureVocab` in Ch 16, `FaithVocab` in Ch 17, `DespondencyVocab` in Ch 1, `RenounceVocab` in Ch 18);
  - `class Textual`: premises named `bg_N_verse`;
  - `class Interp` (none in Ch 1, 9 to 11 and 17, one each in Ch 12 to 16 and 18): bridges, named `interp_…` in Ch 2 and `interp_bg_N_…` from Ch 3 on;
  - theorems whose signatures list exactly the premise classes they use, for example
    `[Ch02.Textual] [Ch02.Interp] [Textual]`, and whose docstrings name reused premises and
    bridges;
  - `recorded`: verses kept as data, with short paraphrases.
- **`Gita/Model.lean`**: one construction, `world P`, with parameters `Params`: time, phases,
  Selves, and who is `lost` when. Persons: Krishna, Arjuna, a sage (never lost) and a stranger
  (always lost). `embodied` says who has a body, `arrived` who has attained Krishna, `atGoal` who is at the highest Goal (the same, except in the worlds of `goal_link_is_an_assumption`), `dying`
  when a lost person is at life's end (and only then reborn), and `mood` which quality predominates (free, except that the lost sin only
  under rajas, and whoever is never freed is always under it). `all_hold` needs `P.Regular`: the arrived
  are free (`ArrivedFree`; only the world of `no_return_alone_is_not_release` lacks it), and the Goal is attaining Krishna (`OneGoal`). One phase is Brahma's night. Instances: `twoEras` (finite) and `line` (time is `Nat`). In both Arjuna is lost and
  then freed, which chapter 7 forces, so do not add a model where he is lost forever. `Reading`
  bundles the added vocabularies and `AllHold` all premises. Main results: `finite_model`,
  `linear_time_model`, `one_self_model`, `many_selves_model`, `held_as_self_model` (7.18 with many
  Selves), `not_degenerate`, `obedient_arjuna_model`, `fallen_yogi_model` (6.37–45 really happen to
  someone who dies fallen), `never_freed_model`, `sinner_devotee_model` (9.30–31), `dark_course_model` (8.25 really happens to someone), `grace_model` (10.7–11 really happen to someone ignorant and desiring), `vision_model` (11.24, 11.32–34 and 11.54 together), `freed_in_this_life_model` (sinned and fell from yoga, then freed in
  the same body), `deliverance_model` (12.6–7 for one who still desires), `dear_warrior_model` (all the marks of 12.13–19 in an
  Arjuna who fights), `seeker_is_very_dear_model` (12.20), `off_the_ladder_model` (12.8–11), `one_knower_model` and `two_knowers_model` (13.2–3 fit one Self and many),
  `field_knower_model` (13.8–12, 13.22, 13.30), `hearer_model` (13.26), `death_in_each_quality_model` (14.14–15), `beyond_the_qualities_model` (14.22–25 in an Arjuna who
  fights, whichever quality predominates), `immortality_model` (14.20 does not replace Ch 13's bridge), `prepared_arjuna_model` (15.5–20), `goal_link_is_an_assumption` (Ch 15's bridge is not provable), `demoniac_later_freed_model`, `lost_forever_model`, `divine_warrior_model`, `scripture_silent_model` (Ch 16), `scripture_question_is_open`, `faith_by_birth_is_open`, `sattvic_deed_is_not_release_model`, `lower_kinds_model` (Ch 17), `despondent_then_free_model`, `sincere_refusal_model`, `greedy_warrior_model`, `family_chain_is_open` (Ch 1), `the_whole_way_model`, `still_one_or_many`, `threefold_lists_model` (Ch 18), and `ChNN.consistent`.
  `renounceOf P u` is the vocabulary of chapter 18, with Arjuna answering at `u`; `renounce P` picks such a moment.
  Since chapter 1 `Obj` is `Bool`, and `Params` has three choices with defaults: `eager` (Arjuna fights in the phase of sin too), `greedy` and `wants` (which objects are desired). `AllWithCh01` is `AllHold` with `Ch01.Textual`; Chapter 1 is not in `Reading`.
  Since chapter 17 the lost seek the results of ordinary work only in the phase of sin (use `free_of_results`), the stranger lacks faith in that phase, `natureOf P E C` takes who has cast scripture aside, `faithOf P F` takes the kinds of faith, and
  `all_hold_with` proves everything for any `C` and `F`. `Destined p t` says that a time when `p` is
  not lost always lies ahead; it interprets `Devoted`, `Strives`, `Practices`,
  `AbidesInKrishna` and, since chapter 10, `MindOnKrishna`, and since chapter 12 `ForGod` and `BestYogi`.
  `TakesRefuge` is the parameter `turned` since chapter 16, and `EvilDoer` its opposite; whoever has turned is `Destined`.
- **`COVERAGE.md`**: totals, one row per verse, forward references, and the numbered
  interpretive decisions (1–235). Edit it directly.

## Steps for a new chapter

1. Read the verses and look for clashes with accepted premises.
2. Write `Gita/ChNN.lean` and import it in `Gita.lean`, before `Gita.Model`.
3. In `Model.lean`: interpret the new vocabulary, prove `textualₙ` and `interpₙ`, add fields to
   `Reading` and `AllHold`, extend `reading` and `all_hold`, and add `ChNN.consistent` (the last
   chapter's version quantifies over `Reading`, so rewrite the previous one to list its
   vocabularies, as `Ch15.consistent` does). Keep
   `obedient_arjuna_model` true: it shows that the teaching can be followed.
4. Build, grep, and run the audit below.
5. Update `COVERAGE.md`: a row for every verse, and the lists of unused premises in the
   *earlier* chapters, since new chapters put some of them to use.

## Distinctions that must stay separate

Merging any of these pairs is provably contradictory, clashes with accepted premises, or empties
a verse of content:

| Pair | Why | Theorem |
|---|---|---|
| `OvercomeByPity` / the compassion of 12.13 | 1.27 with 1.47 against 6.23 | `Ch01.pity_is_not_the_friendliness_of_12_13` |
| holding a step / its being true | 1.31, 1.46 against 2.31 | `Ch01.bg_1_31`, `Ch01.bg_1_46` |
| laying down the bow / refusing the battle | 1.47 with 2.33 (he would sin at once; not a contradiction) | `Ch01.if_this_were_already_refusal` |
| `SourceOfSin` / `IncursSin` | 18.47 with 1.45 (greed would be harmless to whoever does his duty; not a contradiction) | `Ch18.if_18_47_excused_everything` |
| `Sannyasa` / `Tyaga` | 18.2 (not a contradiction) | `Ch18.if_the_two_were_one` |
| `GivesUpDharmas` / not fighting | 18.66 against 18.7, 2.33 | `Ch18.giving_up_dharmas_is_not_refusing` |
| `GunaPresent` / not `BeyondGunas` | 18.40 against 14.20–26 | `Ch18.present_is_not_binding` |
| `HasEvil` (*doṣa*) / sin | 18.48 with 18.47 | `Ch18.bg_18_48_arjuna` |
| the agent of 18.14 / the Self | 18.14 against 13.32 | `Ch18.the_agent_is_not_the_self` |
| `SeesOneInAll` / `HasKnowledge` | 18.20 with 4.35 (not a contradiction) | `Ch18.if_sattvic_knowledge_were_Knowledge` |
| the ruin of 18.58 / `DeplorableEnd` | 18.58 with 9.31 | `Ch18.bg_18_58` |
| `ByGrace` / `Favored` | 18.56 against 9.29 | `Ch18.grace_is_still_not_partiality` |
| `HasBeing` / `ManifestAt` | 2.16 against 2.14 | `Ch02.being_is_not_manifestation` |
| `NeedsToDo` / `Ought` | 3.17 against "fight" | `Ch03.no_need_is_not_no_ought` |
| `Performs` / `ReallyDoes` | 4.13, 4.20 | `Ch04.performing_is_not_doing` |
| `TakesForm` / `Wears krishna` | 4.8 against 2.51 | `Ch04.descent_is_not_rebirth` |
| `RenouncesActions` / performing no act | 5.2 against 3.5 | `Ch05.renunciation_is_not_inaction` |
| `ForPurification` / `SeeksResult` | 5.11 against 2.47 | `Ch05.purification_is_not_a_sought_result` |
| `Ignorant` / lacking `HasKnowledge` | 5.15 against 4.38 | `Ch05.ignorance_is_not_lack_of_knowledge` |
| `Monk` / `RenouncesActions` | 6.2 against 5.2, 5.6 (empties them; not a contradiction) | `Ch06.monk_is_not_the_renouncer_of_5_2` |
| `.calm` as the means / performing no act | 6.3 against 3.5 | `Ch06.calm_is_not_performing_nothing` |
| `ClingsToAct` / `SeeksResult` | 3.29, 14.7 against 2.47 (different words; not a contradiction) | see decision 218 |
| `ForSacrifice` / `ForGod` | 3.9 against 3.30, 9.27 (different words; not a contradiction) | `Ch09.unbound_offers_all` |
| `BearsSin` / `IncursSin` | 18.66, 2.50 (sins carried, sins done; not a contradiction) | see decision 219 |
| `SelfComposed` / `ManifestAt` | 6.7 against 2.25 | `Ch06.composed_is_not_manifest` |
| `DeplorableEnd` / `Ruined` | 6.40 against 2.62–63 | `Ch06.deplorable_end_is_not_ruin` |
| `Disciplined` / `Practices`, `Strives` | having yoga releases, but 6.41 has those who die fallen reborn | `Ch06.fallen_did_not_have_yoga` |
| `MindControlled` / `SensesControlled` | 2.61 is immediate, 6.35 takes practice | see decision 35 |
| `Withdrawn` / `Abstinent` / `OrgansRestrained` | 2.58, 2.59, 3.6 | see `Ch02.bg_2_59` |
| `HasKnowledge` / "those of knowledge" (6.46) | 7.17 against 6.46 | `Ch07.those_of_knowledge_are_not_the_knowers` |
| `CrossedMaya` / the gunas no longer working | 7.14 against 3.5 | `Ch07.crossing_is_not_stopping_the_gunas` |
| `FromKrishna` / `ComesToBe`, Krishna's agency | 7.6 against 2.16, 4.13 | `Ch07.origin_is_not_beginning`, `Ch07.origin_is_not_agency` |
| `ContainsKrishna` / `Pervades` | 7.12 against 2.24 | `Ch07.being_in_is_not_pervading` |
| `GodsGift` / `CreatesFor … .results` | 7.22 against 5.14 | `Ch07.dispensing_is_not_creating` |
| `VirtuousDeeds` / `AccruesVirtue` | 7.16 against 2.50 | `Ch07.virtuous_deeds_are_not_accrued_virtue` |
| `AtBirth` / `NewBodyAt`, `BornInto` | 7.27 deludes at the moment of birth, not for the whole life after it | see `Ch07.nobody_is_born_knowing` |
| the two Unmanifests | 8.18 against 8.21 (everyone would be released by the next night; not a contradiction) | `Ch08.two_unmanifests` |
| being dissolved / `CeasesToBe` | 8.18–20 against 2.16 | `Ch08.dissolution_is_not_ceasing_to_be` |
| the yogi who `Practices` / who is `Disciplined` | 8.25 against 6.2 and 2.51 | `Ch08.dark_course_yogi_does_not_have_yoga` |
| `GoesToEntity` / `NewBodyAt` | 8.6 against 2.51 | `Ch08.attaining_an_entity_is_not_rebirth` |
| `KnowsBrahman` / `InBrahman` | 8.24 against 5.20 (not a contradiction; the course would be idle) | `Ch08.the_established_need_no_course` |
| `InKrishna` / `DwellsInKrishna` | 9.4 against 9.5 | `Ch09.being_in_krishna_is_not_dwelling_there` |
| `Devoted` / `WorshipsWrongly` | 9.23 against 9.25 (empties the contrast; not a contradiction) | `Ch09.worship_by_the_wrong_method_is_not_devotion` |
| `Favored` / `DearToKrishna` | 9.29 against 7.17 | `Ch09.none_dear_is_not_7_17` |
| `KrishnaIn` / `ContainsKrishna` | 9.29 against 9.4 | `Ch09.existing_in_devotees_is_not_containment` |
| `BadConduct` / lacking `VirtuousDeeds` | 9.30 against 7.16 | `Ch09.bad_conduct_is_not_lack_of_virtuous_deeds` |
| the ruin of 9.31 (`DeplorableEnd`) / `Ruined` | 9.31 against 2.62–63 | `Ch09.not_ruined_is_not_2_63` |
| `AcceptsGift` / `AcceptsVirtue` | 9.26 against 5.15 | `Ch09.accepting_a_gift_is_not_accepting_virtue` |
| `Comprehends` / `KnowsKrishna` | 10.15 against 7.3 | `Ch10.knowing_in_truth_is_not_comprehending` |
| `KnowsBirthless`, `KnowsMajesty` / `Comprehends` | 10.3, 10.7 against 10.15 (empties them; not a contradiction) | `Ch10.the_promised_knowing_is_not_comprehending` |
| `RejoicesInKrishna` / `Happy` | 10.9 against 10.11 (empties it; not a contradiction) | `Ch10.rejoicing_is_not_2_66` |
| `DispositionFromKrishna` / `CreatesFor … .results` | 10.5 against 5.14 | `Ch10.springing_from_krishna_is_not_being_assigned` |
| `GivenWisdom` / `Favored` | 10.10 against 9.29 | `Ch10.grace_is_not_partiality` |
| `SustainedByPart` / partly pervaded by his Self | 10.42 against 2.24 | `Ch10.a_part_is_not_a_piece_of_the_self` |
| the "I am" of 10.21–38 / being the same person | 10.37 against 4.5 | `Ch10.i_am_is_not_identity` |
| `SlainByKrishna` / being dead already | 11.33 against 11.32, 11.34 | `Ch11.already_killed_is_not_yet_dead` |
| `SlainByKrishna` / `Destroys` by his Self | 11.33 against 2.19 | `Ch11.killed_by_me_is_not_by_his_self` |
| falling in battle / the Self's ceasing | 11.32 against 2.12 | `Ch11.ceasing_to_exist_is_not_of_the_self` |
| `SeesCosmicForm` / `ManifestAt` of his Self | 11.4 against 2.25 | `Ch11.showing_himself_is_not_manifesting_the_self` |
| `SeesCosmicForm` / `Favored` | 11.47 against 9.29 | `Ch11.showing_the_form_is_not_partiality` |
| the "most perfect yogis" of 12.2 / `Disciplined` | 12.2 against 12.7 (it would leave nothing to deliver from; not a contradiction) | `Ch12.bg_12_2_if_already_yogis` |
| `DeliveredByKrishna` / `Favored`, Krishna's real agency | 12.7 against 9.29, 4.13 | `Ch12.delivering_is_not_partiality`, `Ch12.the_deliverer_is_not_an_agent` |
| "dwell in Me" (12.8) / the dwelling of 9.5 | 12.8 against 9.5 | `Ch12.dwelling_in_me_is_not_9_5` |
| the ranking of practices (12.12) / a ranking of persons | 12.12 against 7.17 | `Ch12.the_knowledge_of_12_12_is_not_ranked_by_persons` |
| hating no one (12.13) / not fighting | 12.13 with 2.31–37 | `Ch12.hating_none_he_fights` |
| `renouncedUndertakings` / performing no act | 12.16 against 3.5 | `Ch12.renouncing_undertakings_is_not_inaction` |
| `homeless` / having no realm | 12.19 against 11.33 | `Ch12.homeless_is_not_without_a_kingdom` |
| `VeryDear`, `DearToKrishna` / `Favored` | 12.20 against 9.29 | `Ch12.very_dear_is_not_partiality` |
| `Experiences` / `AttachedToGunas` | 13.22 with 2.51 (nobody in a body at life's end could be released) | `Ch13.experiencing_is_not_attachment` |
| the soul of 13.22 (`Person`) / the Self of 13.32 (`Atman`) | 13.22 against 13.32 | `Ch13.attachment_is_not_a_taint_of_the_self` |
| `InjuresSelf` / destroying the Self | 13.29 against 2.19 (empties it; not a contradiction) | `Ch13.injuring_is_not_destroying` |
| lacking a mark of 13.8–12 / `Ignorant` | 13.12 against 5.16 (every knower would need them all) | `Ch13.if_the_rest_were_ignorance` |
| the Self's not acting / being excused | 13.30 with 2.33 | `Ch13.the_self_as_non_agent_excuses_no_one` |
| `Binds` / a taint of the Self | 14.5 against 13.32 | `Ch14.bondage_is_not_a_taint_of_the_self` |
| `Appears … .delusion` / `Deluded` | 14.22 against 2.72 | `Ch14.delusion_appearing_is_not_being_deluded` |
| the light of sattva (14.11, 14.17) / `HasKnowledge` | 14.17 against 4.19 (one sattvic moment would end desire for good) | `Ch14.the_light_of_sattva_is_not_Knowledge` |
| `ClingsTo … .happiness` / `Desires` | 14.6 against 3.37 | `Ch14.clinging_is_not_desire` |
| `Deluded` / tamas predominating | 14.17 against 3.37–40 | `Ch14.not_all_delusion_is_of_tamas` |
| going down (14.18) / `DeplorableEnd` | 14.18 with 9.31 (devotees could not die in tamas; not a contradiction) | `Ch14.going_down_is_not_the_deplorable_end` |
| "sitting like one indifferent" (14.23) / performing no act | 14.23–25 against 3.5 | `Ch14.sitting_unmoved_is_not_inaction` |
| `PartOfKrishna` / a fragment that does not pervade all | 15.7 against 2.24 | `Ch15.a_part_is_not_a_fragment` |
| departing from a body / the Self's moving away | 15.8 against 2.24 | `Ch15.departing_is_not_moving_away` |
| `ExperiencesObject` / `Desires` | 15.9 with 6.24 (nobody released could experience anything) | `Ch15.experiencing_is_not_desiring` |
| `Strives` / `SeesSoul` | 15.11 | `Ch15.striving_is_not_enough` |
| `RecollectionFromKrishna` / `CreatesFor … .results` | 15.15 against 5.14 | `Ch15.coming_from_krishna_is_not_being_assigned` |
| the immutable of 15.16 / whatever has the marks of 12.3 | 15.17 with 2.24 | `Ch15.the_immutable_is_not_that_of_12_3` |
| `KnowsAll` / `Comprehends` | 15.19 against 10.15 (only Krishna could know him so) | `Ch15.all_knowing_is_not_comprehending` |
| `BornTo` / `HasNature`, or a settled end | 16.3–6 with 9.32 (nobody born demoniac could turn; not a contradiction) | `Ch16.if_birth_settled_the_end` |
| casting down (16.19) / hatred, real agency, assigning results | 16.19 against 9.29, 4.13, 5.14 | `Ch16.casting_is_not_hating` |
| an open gate (16.21) / hell; `EntersHell` / `DeplorableEnd` | 16.21 with 9.31 (no devotee could die desiring; not a contradiction) | `Ch16.an_open_gate_is_not_yet_hell` |
| "ruinous to the self" (16.21) / destroying the Self | 16.21 against 2.17–19 | `Ch16.bg_16_21` |
| nothing left to do (15.20) / nothing one ought to do | 15.20 with 3.25 | `Ch15.understanding_does_not_excuse_arjuna` |

Rebirth (2.22) applies only to those not `Released` *at life's end* (`AtLifesEnd`), corrected in
Chapter 8. One Self or many is deliberately
undecided, and by the user's decision at Chapter 13 it stays so; do not settle it. 5.7's "the Self of the selves of all beings"
was left out for this reason (`Ch05.bg_5_7_one_self`), and 6.29–32 were encoded as ways of seeing
(`Ch06.bg_6_29_one_self`). 7.18, "the Self itself", was encoded as Krishna's regard
(`Ch07.bg_7_18_one_self`). For 8.22, "by whom all this is pervaded", see `Ch08.bg_8_22_one_self`.
9.22, "non-different from Me", was read as "single-minded" (`Ch09.bg_9_22_one_self`).
10.20, "I am the Self … of all beings", was left out (`Ch10.bg_10_20_one_self`); it is the most direct
statement so far, and here no translator offers a weaker wording. It decides the question only if "the
Self" is each one's own Self; it can also mean that Krishna is the inner Self within each self.

11.40, "You pervade everything; thus You are all", was left out as well (`Ch11.bg_11_40_one_self`). Chapter 12 settles nothing
here: the marks of 12.3 fit every Self (`Ch12.bg_12_3`).

14.2, "identity with Me", was read as attaining Krishna (`Ch14.bg_14_2_one_self`), and 14.27 is data.

15.7 and 15.17 are encoded as said; `Ch15.bg_15_7_one_or_many`, `bg_15_17_many_selves` and `bg_15_17_one_self` show which stronger reading would decide the question.

**The user decided at Chapter 13 to keep the question open.** 13.3 is encoded literally, and what it lacks for one Self is proved: that a
body has only one knower (`Ch13.bg_13_3_one_self`, `two_knowers_if_many`, `bg_13_3_exactly_what_is_missing`). Keep `one_self_model`,
`many_selves_model` and `held_as_self_model` true. In later chapters (18.20–21) encode what is said, and show in a theorem
which stronger reading would decide it. One caution if a school file ever chooses one Self: persons must stay distinct from their
Selves, or Krishna and Arjuna would be one person, against 4.5; and `bg_7_5`, which leaves Krishna out, would hold of his Self too.

Verses that bear on it, checked in the data:

- toward one Self: 7.18 ("the Self itself"), 7.19 ("Vasudeva is all"), 9.22 ("non-different from
  Me", but the Sanskrit is ambiguous), 10.20, 11.40, 13.3 (one knower in all the fields), 13.17 ("undivided, appears
  divided"), 13.31, 13.34 (one sun), 18.20–21 (seeing one entity is sattvic, seeing distinct
  selves rajasic);
- found on reading Chapter 13: 13.3 (*kṣetrajña*, singular, "in all the fields") is the strongest, but does not say that a field has only
  one knower. That unstated step, with "each one's Self is the knower of their own body" (13.2), would give one Self for everyone who
  ever has a body. 13.17 is about Brahman, the Knowable (13.13), and is not expressly about the Selves. 13.33 has "bodies" in the data, but *dehe*
  is singular. 13.34 has one sun, but also one field. 13.28 is about the Lord in all beings. Against: 13.22, the soul's attachment to the
  gunas and its births, beside 13.23, the supreme Person "in this body" (Adidevananda takes both as the same self);
- toward many, or a real difference: 2.12 ("I … you … these rulers"), 15.7 (the soul is "a part
  of Mine"), 15.16–17 (the Supreme Person "is different");
- as a way of seeing: 4.35, 6.29–32;
- either way: 7.5 (Krishna's higher Nature "has taken the form of individual souls").

## The schools (Advaita, Vishishtadvaita, Dvaita)

Agreed with the user: the schools' disagreements go in the table "Where the schools differ" at the
end of `COVERAGE.md`, never into a chapter's premises. Add a row only when one of our choices
touches a real dispute, and say so when a choice is not neutral. An idea for after Chapter 18, not
decided: optional files such as `Gita/Schools/Advaita.lean`, each adding one school's premises on
top of the finished base, with no chapter depending on them.

## Results worth reusing

- `Ch01.fate`: what becomes of each step of Arjuna's argument. Chapter 18 can sharpen it; the nine `unanswered` steps are the ones to look at.
- `Ch01.if_he_sins_in_fighting`: if he sins in fighting, he desires something and lacks equanimity. `Ch01.the_chain_breaks`: fighting `FreedFromGates` refutes some link of 1.38–42.
- `Ch01.bg_1_32`: refusing without wanting the prizes means wanting something else.
- `Ch17.serenity_and_restraint_steady`: `SensesControlled` gives `Steady`, no desire and `Released` at once, `Serene` then or later.
- `Ch17.driven_by_desire_is_not_sattva`: whoever `ResortsToOthers` is not under sattva then.
- `Ch17.bg_17_28`: a deed without faith is of no use, and duty without seeking any result still frees.
- `Ch16.bg_16_22`: `FreedFromGates` (from now on no desire, anger or greed) gives no sin and no hell, and then or later `AtHighestGoal`, `AttainsKrishna` and `Released`.
- `Ch16.bg_16_5_bondage`, `bg_16_7`: while `HasNature .demoniac`, one is bound, unreleased, deluded and without refuge.
- `Ch16.if_one_turns`: whoever takes refuge after being demoniac is demoniac no more and reaches the highest Goal.
- `Ch16.bg_16_23`: casting scripture aside and desiring exclude `Perfected`, `Happy` and `AtHighestGoal`.
- `Ch15.all_paths_have_one_end`: refuge, constant striving, devotion and Knowledge all lead to `AttainsKrishna` and `AtHighestGoal`, which are the same by the bridge of Ch 15.
- `Ch15.bg_15_20`: `UnderstandsTeaching` gives, then or later, nothing left to do for oneself, and still the ought of 3.25.
- `Ch15.bg_15_19`: undeluded and `KnowsSupremePerson` give `KnowsAll` and `Devoted` at once, `AttainsKrishna` and `Released` then or later.
- `Ch15.bg_15_4`, `bg_15_5`: `SeeksState`, or the marks of 15.5, give `AtHighestGoal` without return, then or later.
- `Ch14.release_is_transcending`: for anyone in a body at life's end, `Released` holds exactly when `BeyondGunas` does.
- `Ch14.bg_14_20`: `BeyondGunas` gives `Immortal`, `Released` and no sorrow, at once, without a bridge.
- `Ch14.bg_14_25`: `MarksOfBeyond` gives `BeyondGunas`, `InBrahman`, `Steady`, no delusion and `Released`, at once.
- `Ch14.bg_14_26`: `SoleDevotion` gives `BeyondGunas`, `FitForBrahman`, `Immortal` and `Released`, then or later, and `AttainsKrishna`.
- `Ch14.bg_14_6`, `bg_14_7`, `bg_14_8`: what each quality does, while it predominates, to one not beyond the qualities.
- `Ch14.bg_14_14`, `bg_14_15`: where one unreleased goes who dies in each quality.
- `Ch13.bg_13_22`: at life's end, `Released` holds exactly when one is not `AttachedToGunas`.
- `Ch13.bg_13_35`: `KnowsField` gives `HasKnowledge` and `SeenSupreme` at once, and no delusion, desire or sin from then on.
- `Ch13.bg_13_12_released`: `MarksOfKnowledge` gives Knowledge, steadiness, yoga and release at once.
- `Ch13.bg_13_30`: whatever anyone does, a guna born of Nature does it, and the person's Self does not.
- `Ch13.bg_13_31`: `SeesAllRootedInOne` gives `InBrahman` and `Released` at once.
- `Ch12.bg_12_12`: `RenouncesResults` (controlled mind, no result sought) gives peace, yoga, no desire and release, at once.
- `Ch12.bg_12_7`: `AbsorbedInKrishna` gives `DeliveredByKrishna`, `AttainsKrishna` and `Released`, then or later.
- `Ch12.bg_12_4`: `UnmanifestMeditator` gives both `AttainsKrishna` and `AtHighestGoal`, then or later.
- `Ch12.bg_12_14`, `bg_12_17`, `bg_12_19`: whoever has these marks is dear to Krishna and released already.
- `Ch12.ladder`: what 12.8 and 12.10 lead to, for anyone. `bg_12_8` adds release; `bg_12_9` (practice, once the mind strays no more) comes from 8.8; `bg_12_10` is about Arjuna.
- `Ch11.bg_11_54`: `SoleDevotion` gives `KnowsKrishna`, `AttainsKrishna` and `Released`, each then or
  later. `Ch11.sole_devotion_brings_knowledge`: and `HasKnowledge`.
- `Ch11.bg_11_33`: if Arjuna fights, he wins and enjoys the earth. `Ch11.two_outcomes_from_11_34` proves what the
  bridge `interp_battle_two_outcomes` assumed.
- `Ch10.bg_10_3`: `KnowsBirthless` gives no delusion, no desire and `FreeOfSin`, at once.
- `Ch10.bg_10_7`: `KnowsMajesty` gives lasting `Disciplined` and `Released`, then or later.
- `Ch10.bg_10_8`: `KnowsAsSource` gives `Devoted`, `MindOnKrishna` and `AbidesInKrishna` at once, and release
  in the end.
- `Ch10.bg_10_2`: only Krishna `Comprehends` himself.
- `Ch09.bg_9_32`: `TakesRefuge` gives `AtHighestGoal` and `Released`, then or later, whatever the birth.
- `Ch09.Textual.bg_9_29_mutual`: `Devoted` gives `AbidesInKrishna` at once.
- `Ch09.bg_9_9`: Krishna is `Unattached` and never bound.
- `Ch08.no_return_is_release`: at life's end, or without a body, `Released` holds exactly when no new body
  lies ahead (`¬ Returns`). `Ch08.released_do_not_return` holds at any time. A later verse that ends in
  "they do not return" (15.4, 15.6) gives release only under that condition.
- `Ch08.desire_excludes_release`.
- `Ch07.devotee_is_released`: `Devoted` at any time gives `AttainsKrishna` and `Released`, then or
  later. `Ch07.arjuna_will_be_released` has no hypothesis at all.
- `Ch07.knower_is_released`, `Ch07.bg_7_17`: `Devoted` and `HasKnowledge` give release and yoga at once.
- `Ch07.knowledge_brings_devotion`, `Ch07.brahman_brings_devotion`: with `VirtuousDeeds`, Knowledge or
  being in Brahman gives `Devoted`.
- `Ch06.yogi_is_released`: `Disciplined` (*yukta*) gives no desire, no result sought, enlightened,
  released and unbound. `Ch06.bg_6_1`: doing one's duty without seeking results gives all of that.
- `Ch06.fallen_is_freed_if_he_strives`: the answer to 6.37, for one still fallen at life's end; release only if he keeps striving.
- `Ch05.in_brahman_is_released`: `InBrahman` gives steady, enlightened, released and unbound, at
  once. Any later verse that ends in "established in Brahman" now gets release for free.
- `Ch05.bg_5_26`: controlled senses and Knowledge give `OneWithBrahman`.
- `Ch06.desire_binds_in_duty`, `sin_binds_in_duty`: whoever desires or sins while doing an obligatory duty is bound, *without* `interp_bg_3_clinging_binds`.
- `Ch05.delusion_binds`, `Ch05.sin_binds`: delusion, and sin, imply bondage and no release (through `interp_bg_3_clinging_binds`).
- `Ch03.steady_is_released`, `Ch04.knowledge_ends_desire`, `Ch02.bg_2_70_happy`.

## Decisions by the user

- **Accepted or decided explicitly:** the grief bridge; `interp_ought`; `interp_2_55_marks` (the
  steady have no desire at all); `interp_taste_is_desire` (chosen to fit the previous one);
  `interp_battle_two_outcomes` (their reason: the war is not over while Arjuna lives); all of
  Ch 3's bridges and its readings of 3.16 and 3.17; both Ch 4 bridges, Krishna's descent, and
  `Performs` / `ReallyDoes`.
- **Also accepted (Ch 5):** decisions 20–27, including `interp_bg_5_sankhya_renounces`, and
  waiting for Ch 13 on "the Self of the selves of all beings" (5.7).
- **Also accepted (Ch 6):** the four `interp_bg_6_…` bridges and decisions 28–38, including the
  literal reading of 6.1–2.
- **Also accepted (Ch 7):** the two `interp_bg_7_…` bridges and decisions 39–49, including that
  every devotee, Arjuna among them, is released in the end.
- **Also accepted (Ch 8):** `interp_bg_8_knowing_all_three` and decisions 50–60. The user judged the old
  2.22 flawed and had it corrected (decision 51).
- **Open question for the user:** 8.5 could now be read more strongly, straight to Krishna
  (decision 52).
- **Also accepted (Ch 9):** decisions 63–73, including reading 9.22 as "single-minded" and 9.32 without
  any condition of birth.
- **Also accepted (Ch 10):** decisions 74–85, including that 10.20 stays open until Chapter 13.
- **Also accepted (Ch 11):** decisions 86–98, including that single-minded devotion brings Knowledge (11.54), that
  11.40 stays open until Chapter 13, and that the "supreme Abode" (11.38) waits for 15.6.
- **Also accepted (Ch 12):** `interp_bg_12_you_is_anyone` and decisions 99–113, including that peace follows renunciation at once
  (12.12), that the marks of 12.13–19 do not exclude fighting, and that the link with the highest Goal waits for 15.6.
- **Decided (Ch 13):** one Self or many stays open (decision 114). **Also accepted:**
  `interp_bg_13_immortality_releases` and decisions 115–127.
- **Also accepted (Ch 14):** `interp_bg_14_binding_is_attachment` and decisions 128–141.
- **Decided after Ch 14:** the corrections of 3.43, 3.31 and 3.20 (decisions 142–144). The translator's readings in 2.53 and
  3.42 were pointed out and left as they are, with no explicit verdict; 2.51, 3.9 and 3.15 were corrected later (216, 217, 227).
- **Decided (Ch 15):** reaching the highest Goal is attaining Krishna (decision 145). **Also accepted:** decisions 146–159.
- **Decided (Ch 16):** whether the demoniac are lost forever stays open (decision 160). **Also accepted:** `interp_bg_16_demoniac_is_evildoer` and decisions 161–171.
- **Decided (Ch 17):** 17.1 stays open (decision 172). **Also accepted:** decisions 173–183.
- **Decided (Ch 1):** Arjuna's argument is a named structure and none of it a premise (decision 184). **Also accepted:** decisions 185–195.
- **Decided (Ch 18):** decisions 196–200. **Also accepted:** `interp_bg_18_battle_still_before_him` and decisions 201–214.
- **Rule of thumb from 2.22, 6.41 and 6.43:** a premise about rebirth should apply at life's end, not at
  any moment, and should say that the body is new (decisions 51, 61 and 62).
- **Decided after the comparison with the translators:** that the 13 premises, the 9 guarantees, 3.9 and 2.51 be corrected (decisions 215–224), the six open readings settled (225–230), and the wording corrected after the second check (231–235). All accepted.
- **Presented without objection, not explicitly accepted:** the other seven Ch 2 bridges.

## Forward references

None is left to check. Chapter 18 proves `interp_bg_3_own_duty_obligatory` (18.47), supports `interp_bg_3_alms_not_kshatriya` (18.43) and
`interp_bg_7_knowing_krishna_is_knowledge` (18.55) without proving them, and leaves `interp_bg_5_sankhya_renounces` an assumption.

Settled by Chapter 14: `interp_bg_3_sattva_excludes_rajas` is proved from 14.10, and the exception in `bg_8_19` is confirmed by 14.2.
Only in part: `interp_bg_13_immortality_releases` holds for those beyond the qualities (14.20) but not in general
(`Model.immortality_model`), and `interp_bg_7_crossing_ends_delusion` is supported by 14.22–25, not proved. Both are still used.

Partly proved in Chapter 8 (`Ch08.attaining_releases_at_lifes_end`): `interp_bg_4_attaining_releases`
(8.16) and `interp_bg_6_highest_goal_releases` (8.21), at life's end or without a body. In the middle of
a life they are still needed, so theorems go on using them.

15.19 supports `interp_bg_7_knowing_krishna_is_knowledge` and does not prove it (`Ch15.knowing_krishna_is_knowledge_if` names the two missing links), so it stays. 18.55 does not settle it either.

## How Chapter 18 answers Chapter 1

`Ch18.finalFate` and `Ch18.the_end_of_the_argument`; the table is under "The end of Arjuna's argument" in `COVERAGE.md`. Denied: 1.31, 1.46, and now 1.36. Denied on a condition: 1.37. Standing: 1.32 and 1.45. Never answered: the nine steps
about the family (1.38–44). Say so honestly; do not read an answer into 18.66.

## Ideas for what comes next

None is agreed.

- Have the notes on the schools checked against the commentaries (many cells say "Check").
- One optional file per school, on top of the finished base (see "The schools").
- Independence models: which premises follow from the others, so that the base can be made smaller. 42 premises are used by no theorem. Done for one bridge: `Model.clinging_bridge_is_independent`, through the parameter `unbound` of `Params`; `AllButTwo` holds everything but the bridges it and Ch 15 test.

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

def chapters := [`Gita.Ch01, `Gita.Ch02, `Gita.Ch03, `Gita.Ch04, `Gita.Ch05, `Gita.Ch06, `Gita.Ch07, `Gita.Ch08,
  `Gita.Ch09, `Gita.Ch10, `Gita.Ch11, `Gita.Ch12, `Gita.Ch13, `Gita.Ch14, `Gita.Ch15, `Gita.Ch16, `Gita.Ch17,
  `Gita.Ch18]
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
  for k in classes.filter (isStructure env ·) do
    for f in getStructureFields env k do
      unless all.contains (k ++ f) do logInfo m!"UNUSED {k} {f}"
```
