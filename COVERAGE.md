# Coverage

Source: Swami Gambirananda's translation in `data/gita.json`.

| Chapter | Verses | Formalized | Recorded as data | Status |
|---|---|---|---|---|
| 2 | 72 | 51 | 21 | Complete |
| 1, 3–18 | 629 | 0 | 0 | Not started |

"Formalized" means at least one premise, definition or theorem encodes the verse. It does not
mean that every phrase is encoded; the Notes column says what was left out.

## Chapter 2 totals

- 61 textual premises (`Ch02.Textual`)
- 12 interpretive bridges (`Ch02.Interp`)
- 46 theorems in `Ch02.lean`
- Consistency: `Ch02.consistent`, from `Model.finite_model`

The premises are fields of the classes `Textual` and `Interp`, not Lean `axiom`s. That is what
makes consistency provable inside Lean. `#print axioms` on any theorem shows at most Lean's
own `propext`, `Classical.choice` and `Quot.sound`.

These 11 textual premises are encoded but no theorem uses them yet: `bg_2_15`, `bg_2_23`, `bg_2_25_unmanifest`, `bg_2_34`, `bg_2_49`, `bg_2_52`, `bg_2_55`, `bg_2_56`, `bg_2_57`, `bg_2_59_vision`, `bg_2_61`.

## Chapter 2 verse by verse

| Verse | Textual premise | Bridge | Theorem or definition | Notes |
|---|---|---|---|---|
| 2.1 | – | – | – | Data. Narrative frame |
| 2.2 | – | – | – | Data. Exhortation |
| 2.3 | – | – | – | Data. Exhortation |
| 2.4 | – | – | – | Data. Arjuna's doubt |
| 2.5 | – | – | – | Data. Arjuna's doubt |
| 2.6 | – | – | – | Data. Arjuna's doubt |
| 2.7 | – | – | – | Data. Arjuna's doubt |
| 2.8 | – | – | – | Data. Arjuna's doubt |
| 2.9 | – | – | – | Data. Narrative frame |
| 2.10 | – | – | – | Data. Narrative frame |
| 2.11 | – | `interp_learned_grieve_rightly`<br>`interp_grief_needs_loss` | `bg_2_11` | Proved from the argument that follows it |
| 2.12 | `bg_2_12` | `interp_2_12_generalizes` | – | Axiom covers only those the verse names |
| 2.13 | – | – | `bg_2_13` | Ages-of-life comparison not encoded |
| 2.14 | `bg_2_14_produce`<br>`bg_2_14_transient` | – | `bg_2_14` | "Bear them" not encoded |
| 2.15 | `bg_2_15` | – | – |  |
| 2.16 | `bg_2_16_unreal`<br>`bg_2_16_real` | – | `being_is_constant`<br>`nothing_comes_to_be`<br>`nothing_ceases_to_be`<br>`self_is_real`<br>`being_is_not_manifestation` | "Seers of truth" not encoded |
| 2.17 | `bg_2_17` | – | – |  |
| 2.18 | – | – | `bg_2_18_self`<br>`bg_2_18_bodies`<br>`bg_2_37_therefore_fight` | "Indeterminable" not encoded |
| 2.19 | `bg_2_19_not_killer` | – | `bg_2_19` |  |
| 2.20 | – | – | `bg_2_20`<br>`bg_2_20_eternal`<br>`bg_2_20_not_killed` |  |
| 2.21 | – | – | `bg_2_21` | "That person" read as the person's Self; the knowledge condition is dropped as unnecessary |
| 2.22 | `bg_2_22` | – | `unrestricted_rebirth_contradicts_release` | Restricted to the unreleased; clothes simile not encoded |
| 2.23 | `bg_2_23` | – | – |  |
| 2.24 | `bg_2_24_omnipresent` | – | `bg_2_20_eternal` | Restates 2.23; "stationary, unmoving" not encoded |
| 2.25 | `bg_2_25_unmanifest` | `interp_grief_needs_loss` | `bg_2_30` | "Inconceivable, unchangeable" not encoded |
| 2.26 | – | – | `bg_2_26` | Kept as a hypothetical |
| 2.27 | `bg_2_27_death`<br>`bg_2_27_grief`<br>`bg_2_22` | – | `bg_2_28_no_grief` | Rebirth half is in `bg_2_22` |
| 2.28 | `bg_2_28` | – | `bg_2_28_no_grief` | "Beings" read as bodies |
| 2.29 | – | – | – | Data. The Self as a wonder |
| 2.30 | – | – | `bg_2_30`<br>`bg_2_30_not_killed`<br>`nothing_is_grievable` |  |
| 2.31 | `bg_2_31_duty`<br>`bg_2_31_best` | `interp_arjuna_kshatriya` | `bg_2_31` |  |
| 2.32 | – | – | – | Data. "Presents itself" motivates the `Occasion` predicate |
| 2.33 | `bg_2_33_righteous`<br>`bg_2_33_sin` | – | `arjuna_in_yoga_fights` |  |
| 2.34 | `bg_2_34` | – | – | "Worse than death" not encoded |
| 2.35 | – | – | – | Data. Social consequence |
| 2.36 | – | – | – | Data. Social consequence |
| 2.37 | `bg_2_37_slain`<br>`bg_2_37_wins` | `interp_battle_two_outcomes`<br>`interp_ought` | `bg_2_37`<br>`bg_2_37_therefore_fight` |  |
| 2.38 | `bg_2_38` | – | `bg_2_38_yoga` |  |
| 2.39 | – | `interp_action_bondage_is_rebirth` | `bg_2_39` |  |
| 2.40 | – | – | – | Data. Claim about effort; no encoded argument uses it |
| 2.41 | – | – | – | Data. One-pointedness is formalized at 2.44 |
| 2.42 | `bg_2_43_enjoyment`<br>`bg_2_43_desire` | – | – | One sentence with 2.43 |
| 2.43 | `bg_2_43_enjoyment`<br>`bg_2_43_desire` | – | `ritualist_not_steady` |  |
| 2.44 | `bg_2_44` | – | `bg_2_44_ritualist` |  |
| 2.45 | – | – | `bg_2_45_objects` | Data. Exhortation; the three qualities are listed as data |
| 2.46 | – | – | – | Data. Simile |
| 2.47 | `bg_2_47_action`<br>`bg_2_47_result` | `interp_2_47_universal` | `bg_2_47`<br>`KarmaYoga` |  |
| 2.48 | – | – | `Yoga`<br>`KarmaYoga` | Definitional verse; extended to every pair of opposites |
| 2.49 | `bg_2_49` | – | – | "Action is inferior" not encoded |
| 2.50 | `bg_2_50` | – | `arjuna_in_yoga_fights` | "Skilfulness in action" not encoded |
| 2.51 | `bg_2_51`<br>`bg_2_51_unborn` | – | `bg_2_51_karma_yoga` |  |
| 2.52 | `bg_2_52` | – | – |  |
| 2.53 | `bg_2_53` | – | `bg_2_53_beyond_sin` |  |
| 2.54 | – | – | – | Data. Question that 2.55–72 answers |
| 2.55 | `bg_2_55` | `interp_2_55_marks` | – |  |
| 2.56 | `bg_2_56` | – | – |  |
| 2.57 | `bg_2_57` | – | – |  |
| 2.58 | `bg_2_58` | – | – | Tortoise simile kept in the docstring |
| 2.59 | `bg_2_59_taste`<br>`bg_2_59_vision` | `interp_taste_is_desire` | `bg_2_59` |  |
| 2.60 | – | – | – | Data. States a possibility ("can"); the logic has no modality |
| 2.61 | `bg_2_61` | – | – | "Focused on Me" deferred to `DevotionVocab` |
| 2.62 | `bg_2_62_attachment`<br>`bg_2_62_desire`<br>`bg_2_62_anger` | – | `dwelling_angers`<br>`dwelling_unsteadies` |  |
| 2.63 | `bg_2_63_delusion`<br>`bg_2_63_memory`<br>`bg_2_63_understanding`<br>`bg_2_63_ruin` | – | `anger_ruins`<br>`bg_2_63` |  |
| 2.64 | `bg_2_64` | – | – |  |
| 2.65 | `bg_2_65_sorrow`<br>`bg_2_65_steady` | – | `bg_2_65` | "Soon" dropped |
| 2.66 | `bg_2_66_wisdom`<br>`bg_2_66_meditation`<br>`bg_2_66_peace`<br>`bg_2_66_happiness` | `interp_disciplined_is_yoga` | `bg_2_66`<br>`steady_has_yoga` |  |
| 2.67 | `bg_2_67` | – | – | Boat simile not encoded |
| 2.68 | – | – | `bg_2_68` |  |
| 2.69 | – | – | – | Data. Metaphor |
| 2.70 | `bg_2_70` | – | `bg_2_70_happy` | Ocean simile not encoded; see decision 8 |
| 2.71 | `bg_2_71` | – | `Relinquished`<br>`steady_attains_peace` |  |
| 2.72 | `bg_2_72_state`<br>`bg_2_72_undeluded`<br>`bg_2_72_end` | `interp_nirvana_releases` | `bg_2_72`<br>`bg_2_72_no_relapse`<br>`relinquished_not_reborn` |  |

## Interpretive decisions

1. **Two notions of existence.** `HasBeing` (2.16) and `ManifestAt` (2.14, 2.28) are separate.
   `being_is_not_manifestation` proves that identifying them contradicts the text.
2. **One Self or many.** Not decided. `one_self_model` and `many_selves_model` show that the
   premises allow both.
3. **Rebirth is restricted to the unreleased.** 2.22 and 2.27 state no exception, but 2.51
   promises freedom from birth. `unrestricted_rebirth_contradicts_release` shows the clash.
4. **"One perishes" (2.63) is about the person,** never the Self, which 2.17 calls
   indestructible.
5. **"Therefore fight" needs an is-to-ought step,** `interp_ought`. Accepted by the
   project author.
6. **2.37's dilemma skips surviving a defeat.** `interp_battle_two_outcomes` assumes the battle
   ends for Arjuna, sooner or later, in death or victory. Reason (project author): he is the
   strongest on his side, so the war is not over while he lives. This is not stated in
   chapter 2.
7. **2.55–2.61 give sufficient conditions for steadiness.** Only 2.55 is also read as
   necessary, through `interp_2_55_marks`. Decided by the project author: steady wisdom leaves
   no desire at all.
8. **Desires "enter" the peaceful man (2.70) but are "rejected" (2.55, 2.71).** `Desires` means
   active hankering, which the peaceful lack. What "enters" is left in the simile.
9. **"From A arises B" (2.62–63)** means that B holds at that time or later. Other
   "when … then" verses place both sides at the same time, except that the outcome in 2.37 may
   come later than the fighting.
10. **The lingering taste (2.59) counts as desire,** through `interp_taste_is_desire`. Chosen to
    fit decision 7: if the steady have no desire, they should have no taste for objects either.
