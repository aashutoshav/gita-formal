# Coverage

Source: Swami Gambirananda's translation in `data/gita.json`.

| Chapter | Verses | Formalized | Recorded as data | Status |
|---|---|---|---|---|
| 2 | 72 | 51 | 21 | Complete |
| 3 | 43 | 29 | 14 | Complete |
| 4 | 42 | 28 | 14 | Complete |
| 1, 5–18 | 544 | 0 | 0 | Not started |

"Formalized" means at least one premise, definition or theorem encodes the verse. It does not
mean that every phrase is encoded; the Notes column says what was left out.

## Chapter 2 totals

- 61 textual premises (`Ch02.Textual`)
- 12 interpretive bridges (`Ch02.Interp`)
- 46 theorems in `Ch02.lean`
- Consistency: `Ch02.consistent`; jointly with chapters 3 and 4, `Ch04.consistent`

The premises are fields of the classes `Textual` and `Interp`, not Lean `axiom`s. That is what
makes consistency provable inside Lean. `#print axioms` on any theorem shows at most Lean's
own `propext`, `Classical.choice` and `Quot.sound`.

No theorem in chapters 2 to 4 uses these 5 premises yet: `bg_2_15`, `bg_2_23`, `bg_2_25_unmanifest`, `bg_2_34`, `bg_2_52`.
Chapter 3 put five more to use that chapter 2 had left idle: `bg_2_49`, `bg_2_55`, `bg_2_57`,
`bg_2_59_vision` and `bg_2_61`. Chapter 4 did the same for `bg_2_56`.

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

## Chapter 3 totals

- 38 textual premises (`Ch03.Textual`)
- 3 interpretive bridges (`Ch03.Interp`), all forward references
- 27 theorems in `Ch03.lean`
- Consistency of chapters 2 and 3 together: `Ch03.consistent`, from `Model.finite_model`
- `Core.lean` and `Ch02.lean` were not changed

No theorem in chapters 3 or 4 uses these 5 premises yet: `bg_3_4`, `bg_3_5_gunas`, `bg_3_7`, `bg_3_31`, `bg_3_32`.

### Forward references

Bridges that a later chapter may turn into a derived result. The cited verses were checked in
`data/gita.json`. All three are accepted by the project author.

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_3_own_duty_obligatory` | One's own duty is obligatory | 18.48: do not give up the duty to which one is born |
| `interp_bg_3_alms_not_kshatriya` | Living on alms is not a kshatriya's own duty | 18.43: the natural duties of kshatriyas |
| `interp_bg_3_sattva_excludes_rajas` | Sattva and rajas do not predominate together | 14.10: sattva increases by subduing rajas |

## Chapter 3 verse by verse

"Reused" lists chapter 2 declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2 | Notes |
|---|---|---|---|---|---|
| 3.1 | – | – | – | – | Data. Arjuna's question; `steady_still_acts` answers it |
| 3.2 | – | – | – | – | Data. Arjuna's question |
| 3.3 | – | – | `bg_3_3_paths` | – | Data. The two paths are listed as data |
| 3.4 | `bg_3_4` | – | `nobody_is_actionless` | – | "Nor … fulfillment merely through renunciation" not encoded; renunciation belongs to Ch 5 and 18 |
| 3.5 | `bg_3_5`<br>`bg_3_5_gunas` | – | `nobody_is_actionless`<br>`freedom_is_through_action` | – |  |
| 3.6 | `bg_3_6` | – | `hypocrite_falls` | `bg_2_63`<br>`bg_2_72_undeluded` |  |
| 3.7 | `bg_3_7` | – | `karma_yogi_is_steady` | `KarmaYoga`<br>`bg_2_57` | Conclusion "excels" is left unanalyzed |
| 3.8 | `bg_3_8` | `interp_bg_3_own_duty_obligatory` | `bg_3_8_fight` | `bg_2_31`<br>`interp_arjuna_kshatriya` | "Action is superior to inaction" not encoded: inaction is not an act here. Bodily upkeep not encoded |
| 3.9 | `bg_3_9` | – | `karma_yogi_dedicates`<br>`freedom_is_through_action` | `bg_2_39`<br>`interp_action_bondage_is_rebirth` | "God" is the translator's reading of *yajña* |
| 3.10 | – | – | – | – | Data. Creation story |
| 3.11 | – | – | – | – | Data. Creation story |
| 3.12 | – | – | – | – | Data. Creation story; no encoded argument uses it |
| 3.13 | `bg_3_13_remnants`<br>`bg_3_13_selfish` | – | `yoga_keeps_the_wheel` | `bg_2_50` |  |
| 3.14 | `bg_3_14_food`<br>`bg_3_14_rain`<br>`bg_3_14_sacrifice`<br>`bg_3_14_action` | – | `bg_3_15` | – |  |
| 3.15 | `bg_3_15_veda`<br>`bg_3_15_immutable` | – | `bg_3_15` | – | "Forever based on sacrifice" not encoded |
| 3.16 | `bg_3_16` | – | `yoga_keeps_the_wheel`<br>`off_the_wheel_not_one_pointed` | `bg_2_44`<br>`bg_2_50` | Exempts the person content in the Self; see decision 12 |
| 3.17 | `bg_3_17` | – | `steady_still_acts`<br>`no_need_is_not_no_ought` | `interp_2_55_marks`<br>`bg_2_37_therefore_fight` | See decision 11 |
| 3.18 | `bg_3_18` | – | `steady_is_released` | `bg_2_51`<br>`steady_has_yoga`<br>`interp_2_55_marks` | "No dependence on any object" not encoded separately |
| 3.19 | `bg_3_19`<br>`bg_3_8` | – | `bg_3_19_taste_ends`<br>`Unattached` | `bg_2_59_vision` |  |
| 3.20 | – | – | – | – | Data. Example of Janaka; acting for the world's sake is formalized at 3.25 |
| 3.21 | `bg_3_21` | – | – | – | "Whatever they uphold as authority" not encoded |
| 3.22 | `bg_3_22_no_duty`<br>`bg_3_22_nothing_sought` | – | `bg_3_22` | – |  |
| 3.23 | – | – | – | – | Data. Counterfactual: 3.5 rules out its "if", so as a plain implication it would be empty |
| 3.24 | – | – | – | – | Data. Counterfactual: 3.5 rules out its "if", so as a plain implication it would be empty |
| 3.25 | `bg_3_25` | – | `steady_still_acts` | `bg_2_51` |  |
| 3.26 | – | – | – | – | Data. Practical advice |
| 3.27 | `bg_3_27`<br>`bg_3_5_gunas` | – | `brahman_ends_doership`<br>`doership_is_pitiable` | `bg_2_49`<br>`bg_2_72_undeluded` |  |
| 3.28 | `bg_3_28` | – | `bg_3_28_not_doer` | – | "The organs act on the objects" not encoded |
| 3.29 | `bg_3_29` | – | `doership_is_pitiable`<br>`bg_3_28_not_doer` | `bg_2_49` | "Should not disturb" not encoded |
| 3.30 | – | – | `Teaching`<br>`bg_3_30_fights` | `bg_2_53`<br>`arjuna_in_yoga_fights` | "Engage in battle" is derived, not assumed |
| 3.31 | `bg_3_31` | – | – | – | "Faithfully … without cavil" not encoded |
| 3.32 | `bg_3_32` | – | – | – |  |
| 3.33 | – | – | – | – | Data. Rhetorical question. Forward reference: 18.59 |
| 3.34 | – | – | – | – | Data. Exhortation; for the effect of being free of the two, see `Ch02.bg_2_65` |
| 3.35 | `bg_3_35` | `interp_bg_3_alms_not_kshatriya` | `bg_3_35_battle`<br>`battle_better_than_alms` | `bg_2_31`<br>`interp_arjuna_kshatriya` | "Death is better" not encoded |
| 3.36 | – | – | – | – | Data. Arjuna's question; answered at 3.37 |
| 3.37 | `bg_3_37_sin`<br>`bg_3_37_rajas` | `interp_bg_3_sattva_excludes_rajas` | `no_desire_no_sin`<br>`refusal_is_desire`<br>`sattva_is_sinless` | `bg_2_33_sin` | "This anger" not encoded separately; see `bg_2_62_anger` |
| 3.38 | – | – | – | – | Data. Similes |
| 3.39 | `bg_3_39` | – | `anatomy_of_sin` | `bg_2_70` |  |
| 3.40 | `bg_3_40` | – | `anatomy_of_sin` | – | Organs, mind and intellect as desire's abode not encoded |
| 3.41 | – | – | `bg_3_41` | `bg_2_61`<br>`interp_2_55_marks` |  |
| 3.42 | `bg_3_42_organs`<br>`bg_3_42_mind`<br>`bg_3_42_intellect`<br>`bg_3_42_self` | – | `bg_3_42` | – | "He" read as the Self, following 3.43 |
| 3.43 | `bg_3_43` | – | `bg_3_43_victory` | `bg_2_55` |  |

## Chapter 4 totals

- 29 textual premises (`Ch04.Textual`)
- 2 interpretive bridges (`Ch04.Interp`), one of them a forward reference
- 24 theorems in `Ch04.lean`
- Consistency of chapters 2 to 4 together: `Ch04.consistent`, from `Model.finite_model`
- `Core.lean`, `Ch02.lean` and `Ch03.lean` were not changed

No theorem uses these 8 premises yet: `bg_4_3`, `bg_4_5_krishna`, `bg_4_5_arjuna`, `bg_4_7`, `bg_4_9_attains`, `bg_4_14_knower`, `bg_4_23`, `bg_4_35_sees`.

### Forward references

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_4_attaining_releases` | Attaining Krishna frees from rebirth | 8.16: there is no return after reaching Me |

`interp_bg_4_burned_does_not_bind` (burned actions do not bind) is not a forward reference. It
gives a meaning to the image of 4.37, in line with 4.41. Both bridges are accepted by the
project author.

## Chapter 4 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–3 | Notes |
|---|---|---|---|---|---|
| 4.1 | – | – | `bg_4_1_succession` | – | Data. Line of succession |
| 4.2 | – | – | – | – | Data. Line of succession |
| 4.3 | `bg_4_3` | – | – | – | Only "My devotee" is encoded |
| 4.4 | – | – | – | – | Data. Arjuna's question; answered at 4.5–6 |
| 4.5 | `bg_4_5_krishna`<br>`bg_4_5_arjuna`<br>`bg_4_5_knows`<br>`bg_4_5_not_knows` | – | `krishna_is_not_arjuna` | – | "Many" is reduced to at least one earlier form or body |
| 4.6 | – | – | `bg_4_6`<br>`descent_is_not_rebirth` | `bg_2_12`<br>`nothing_comes_to_be` | See decision 16. "Lord of beings" not encoded |
| 4.7 | `bg_4_7` | – | – | – |  |
| 4.8 | `bg_4_8` | – | `bg_4_6`<br>`descent_is_not_rebirth` | `bg_2_51`<br>`bg_2_51_unborn`<br>`bg_3_22_nothing_sought` | The purposes (protecting the pious, destroying evil-doers) are not encoded |
| 4.9 | `bg_4_9_no_rebirth`<br>`bg_4_9_attains` | – | `bg_4_9` | `bg_2_51_unborn` |  |
| 4.10 | `bg_4_10` | `interp_bg_4_attaining_releases` | `bg_4_10_released` | `bg_2_56` | "Many … have" read as a general rule |
| 4.11 | – | – | – | – | Data. Krishna's way of responding |
| 4.12 | – | – | – | – | Data. Observation; cf. `bg_2_49` |
| 4.13 | `bg_4_13_agent`<br>`bg_4_13_non_agent` | – | `performing_is_not_doing`<br>`krishna_is_beyond_imitation` | `bg_3_21` | See decision 17. The basis in gunas and duties is not encoded |
| 4.14 | `bg_4_14_untainted`<br>`bg_4_14_knower` | – | `bg_4_14` | `bg_3_22_nothing_sought`<br>`freedom_is_through_action` |  |
| 4.15 | – | – | – | – | Data. Exhortation |
| 4.16 | – | – | – | – | Data. Announces the topic |
| 4.17 | – | – | `ActionKind` | – | Data. The three kinds are listed as data |
| 4.18 | `bg_4_18` | – | `bg_4_18_yoga`<br>`steady_inaction_in_action`<br>`hypocrite_action_in_inaction` | `bg_2_50`<br>`bg_3_5`<br>`bg_3_6`<br>`bg_3_18`<br>`interp_disciplined_is_yoga` | "Performers of all actions" not encoded |
| 4.19 | `bg_4_19` | – | `bg_4_19_no_grief` | `bg_2_11` |  |
| 4.20 | `bg_4_20` | – | `steady_inaction_in_action` | `bg_3_5`<br>`bg_3_18`<br>`interp_2_55_marks` |  |
| 4.21 | – | – | `bg_4_21` | `bg_3_41` | Derived; no new premise |
| 4.22 | – | – | `bg_4_22` | `bg_2_51`<br>`bg_3_5`<br>`interp_action_bondage_is_rebirth` | Derived; no new premise. "Free from spite" not encoded |
| 4.23 | `bg_4_23` | – | – | – | "Sacrifice" (*yajña*) reuses `ForGod` |
| 4.24 | `bg_4_24` | – | `bg_4_24_no_relapse` | `bg_2_72_no_relapse` |  |
| 4.25 | – | – | `bg_4_25_sacrifices` | – | Data. Catalog of sacrifices |
| 4.26 | – | – | `bg_4_25_sacrifices` | – | Data. Catalog of sacrifices |
| 4.27 | – | – | `bg_4_25_sacrifices` | – | Data. Catalog of sacrifices |
| 4.28 | – | – | `bg_4_25_sacrifices` | – | Data. Catalog of sacrifices |
| 4.29 | – | – | `bg_4_25_sacrifices` | – | Data. Catalog of sacrifices |
| 4.30 | – | – | `bg_4_30`<br>`bg_4_25_sacrifices` | `bg_3_13_remnants` |  |
| 4.31 | `bg_4_31` | – | `bg_4_30` | `bg_3_13_remnants` | Loss of both worlds without sacrifice not encoded; cf. `bg_3_16` |
| 4.32 | – | – | `bg_4_32` | `bg_3_14_action` | Restates 3.14 |
| 4.33 | – | – | `bg_4_33` | – | "Greater than sacrifices requiring materials" not encoded |
| 4.34 | – | – | – | – | Data. How to learn from a teacher |
| 4.35 | `bg_4_35_undeluded`<br>`bg_4_35_sees` | – | `knowledge_ends_desire` | `bg_3_39`<br>`bg_3_40`<br>`no_desire_no_sin` | Whether this implies a single Self is left open |
| 4.36 | – | – | `bg_4_36` | – | Derived; no new premise |
| 4.37 | `bg_4_37` | `interp_bg_4_burned_does_not_bind` | `bg_4_37_unbound` | `freedom_is_through_action` |  |
| 4.38 | `bg_4_38` | – | `bg_4_33` | `KarmaYoga` | "Nothing purifying … comparable" not encoded |
| 4.39 | `bg_4_39_knowledge`<br>`bg_4_39_peace` | – | `bg_4_39` | – |  |
| 4.40 | `bg_4_40_ruin`<br>`bg_4_40_unhappy` | – | `bg_4_40` | – | "Neither this world nor the next" not encoded |
| 4.41 | `bg_4_42` | – | `bg_4_22`<br>`bg_4_37_unbound` | `interp_action_bondage_is_rebirth` | Derived, apart from knowledge dispelling doubt |
| 4.42 | `bg_4_42` | – | `bg_4_42_rise` | `arjuna_in_yoga_fights` |  |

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

From chapter 3:

11. **"No duty" (3.17) is not "nothing one ought to do".** `NeedsToDo` is a duty outstanding for
    one's own sake; `Ought` also covers acting for the world (3.25). With a single notion,
    Arjuna could not follow the teaching on the battlefield without contradiction
    (`no_need_is_not_no_ought`). The Sanskrit uses *kārya* in both 3.17 and 3.19, so this
    distinction is ours. Accepted by the project author.
12. **The wheel (3.16) exempts the person content in the Self,** because 3.17 continues with
    "But". The verse itself states no exception. Accepted by the project author.
13. **Sin and the desire behind it (3.37) are placed at the same time.**
14. **"Unattached" means attached neither to objects nor to results.** Chapter 3 does not say
    which it means in each place.
15. **3.23–24 are kept as data.** They ask what would follow if Krishna did not act, which 3.5
    makes impossible. Encoding them needs a logic of counterfactuals.

From chapter 4:

16. **Krishna's descent (4.6–8) is not ordinary embodiment.** His forms are `TakesForm`, not
    `Wears`. If they were the same, then by 2.51 he could not have the yoga he teaches and still
    come in every age (`descent_is_not_rebirth`). Accepted by the project author.
17. **Performing an act is not the same as really doing it.** `Performs` says the act goes on
    through someone, `ReallyDoes` that they are its real agent. 4.13 and 4.20 affirm the first
    and deny the second (`performing_is_not_doing`). Accepted by the project author.
18. **"Inaction in action" is exemplified by the steady, "action in inaction" by the hypocrite**
    of 3.6. The text does not name these examples.
19. **Seeing all beings "in the Self and also in Me" (4.35)** is recorded without deciding
    whether there is one Self.
