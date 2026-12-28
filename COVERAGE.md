# Coverage

Source: Swami Gambirananda's translation in `data/gita.json`.

| Chapter | Verses | Formalized | Recorded as data | Status |
|---|---|---|---|---|
| 1 | 47 | 18 | 29 | Complete |
| 2 | 72 | 51 | 21 | Complete |
| 3 | 43 | 29 | 14 | Complete |
| 4 | 42 | 28 | 14 | Complete |
| 5 | 29 | 28 | 1 | Complete |
| 6 | 47 | 34 | 13 | Complete |
| 7 | 30 | 24 | 6 | Complete |
| 8 | 28 | 23 | 5 | Complete |
| 9 | 34 | 29 | 5 | Complete |
| 10 | 42 | 17 | 25 | Complete |
| 11 | 55 | 19 | 36 | Complete |
| 12 | 20 | 19 | 1 | Complete |
| 13 | 35 | 30 | 5 | Complete |
| 14 | 27 | 24 | 3 | Complete |
| 15 | 20 | 18 | 2 | Complete |
| 16 | 24 | 18 | 6 | Complete |
| 17 | 28 | 27 | 1 | Complete |
| 18 | 78 | 63 | 15 | Complete |
| **All** | **701** | **499** | **202** | **Complete** |

"Formalized" means at least one premise, definition or theorem encodes the verse. It does not
mean that every phrase is encoded; the Notes column says what was left out.

## Chapter 2 totals

- 62 textual premises (`Ch02.Textual`)
- 12 interpretive bridges (`Ch02.Interp`)
- 47 theorems in `Ch02.lean`
- `bg_2_22` was corrected while working on chapter 8 (decision 51)
- Consistency: `Ch02.consistent`; jointly with all the other chapters, `Ch18.consistent`

The premises are fields of the classes `Textual` and `Interp`, not Lean `axiom`s. That is what
makes consistency provable inside Lean. `#print axioms` on any theorem shows at most Lean's
own `propext`, `Classical.choice` and `Quot.sound`.

Every premise of chapter 2 is now used by some theorem; the last was `bg_2_34`, in chapter 1.
Chapter 3 put five more to use that chapter 2 had left idle: `bg_2_49`, `bg_2_55`, `bg_2_57`,
`bg_2_59_vision` and `bg_2_61`. Chapter 4 did the same for `bg_2_56`,
chapter 6 for `bg_2_15`, `bg_2_25_unmanifest` and `bg_2_52`, and chapter 12 for `bg_2_23`.

### Flaws in the English of the data

Compared with the Sanskrit after chapter 14. None of them reached a premise.

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 2.6 | "whom we do not wish to *kill*" | *yān eva hatvā na jijīviṣāmaḥ*, "having killed whom we would not wish to *live*" (Sivananda has the same slip) | Data; not in the summary |
| 2.45 | "free from *worldliness*" | *nistraiguṇya*, "free from the *three qualities*", the theme of 14.19–26 | Data |
| 2.67 | "carries away his wisdom like a boat on the waters" | *vāyur nāvam iva*, "as the *wind* carries away a boat" | Simile not encoded |
| 2.68 | "*this* wisdom … all *its* senses are withdrawn" | "*his* wisdom, whose senses are *restrained*" (*nigṛhīta*) | `bg_2_68` is proved for the senses withdrawn (2.58); for controlled senses, 2.61 says it |
| 2.72 | "in the closing *years* of one's life" | *anta-kāle*, "at the time of *death*" | Sanskrit followed (`AtLifesEnd`) |

Not flaws, but the translator's reading:

| Verse | In the data | Remark |
|---|---|---|
| 2.51 | "they *become* enlightened men by giving up the fruits" | *manīṣiṇaḥ*, "the wise", only describes them. Sanskrit followed: `bg_2_51_wise` keeps "the wise" as a description, `bg_2_51` has only the freedom from birth (decision 217) |
| 2.53 | "steadfast in the *Self*" | *samādhau*, "in concentration" (Sivananda has "in the Self" too). `bg_2_53` follows the English |
| 2.71 | "devoid of *pride*" | *nirahaṅkāra*, "without egoism", the word of 3.27 |
| 2.72 | "*identification* with Brahman" | *brahma-nirvāṇa*. The wording leans toward Advaita |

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
| 2.13 | – | – | `bg_2_13` | At life's end, like 2.22. Ages-of-life comparison not encoded |
| 2.14 | `bg_2_14_produce`<br>`bg_2_14_transient` | – | `bg_2_14` | "Bear them" not encoded |
| 2.15 | `bg_2_15` | – | – |  |
| 2.16 | `bg_2_16_unreal`<br>`bg_2_16_real` | – | `being_is_constant`<br>`nothing_comes_to_be`<br>`nothing_ceases_to_be`<br>`self_is_real`<br>`being_is_not_manifestation` | "Seers of truth" not encoded |
| 2.17 | `bg_2_17` | – | – |  |
| 2.18 | – | – | `bg_2_18_self`<br>`bg_2_18_bodies`<br>`bg_2_37_therefore_fight` | "Indeterminable" not encoded |
| 2.19 | `bg_2_19_not_killer` | – | `bg_2_19` |  |
| 2.20 | – | – | `bg_2_20`<br>`bg_2_20_eternal`<br>`bg_2_20_not_killed` |  |
| 2.21 | – | – | `bg_2_21` | "That person" read as the person's Self; the knowledge condition is dropped as unnecessary |
| 2.22 | `bg_2_22` | – | `unrestricted_rebirth_contradicts_release`<br>`rebirth_from_any_moment_excludes_freedom_in_this_life` | Restricted to the unreleased, at life's end; clothes simile not encoded. See decisions 3 and 51 |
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
| 2.44 | `bg_2_44` | – | `bg_2_44_ritualist` | Both conditions of the verse (decision 215) |
| 2.45 | – | – | `bg_2_45_objects` | Data. Exhortation; the three qualities are listed as data |
| 2.46 | – | – | – | Data. Simile |
| 2.47 | `bg_2_47_action`<br>`bg_2_47_result` | `interp_2_47_universal` | `bg_2_47`<br>`KarmaYoga` |  |
| 2.48 | – | – | `Yoga`<br>`KarmaYoga` | Definitional verse; extended to every pair of opposites |
| 2.49 | `bg_2_49` | – | – | "Action is inferior" not encoded |
| 2.50 | `bg_2_50` | – | `arjuna_in_yoga_fights` | "Skilfulness in action" not encoded. "Casts off": carries none and gathers none (decision 219) |
| 2.51 | `bg_2_51_wise`<br>`bg_2_51`<br>`bg_2_51_unborn` | – | `bg_2_51_karma_yoga` | See decision 217 |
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
| 2.65 | `bg_2_65_sorrow`<br>`bg_2_65_steady` | – | `bg_2_65` | "Soon" is "then or later" (decision 215) |
| 2.66 | `bg_2_66_wisdom`<br>`bg_2_66_meditation`<br>`bg_2_66_peace`<br>`bg_2_66_happiness` | `interp_disciplined_is_yoga` | `bg_2_66`<br>`steady_has_yoga` |  |
| 2.67 | `bg_2_67` | – | – | Boat simile not encoded |
| 2.68 | – | – | `bg_2_68` |  |
| 2.69 | – | – | – | Data. Metaphor |
| 2.70 | `bg_2_70` | – | `bg_2_70_happy` | Ocean simile not encoded; see decision 8 |
| 2.71 | `bg_2_71` | – | `Relinquished`<br>`steady_attains_peace` |  |
| 2.72 | `bg_2_72_state`<br>`bg_2_72_undeluded`<br>`bg_2_72_end` | `interp_nirvana_releases` | `bg_2_72`<br>`bg_2_72_no_relapse`<br>`relinquished_not_reborn` |  |

## Chapter 3 totals

- 38 textual premises (`Ch03.Textual`)
- 4 interpretive bridges (`Ch03.Interp`), three of them forward references
- 27 theorems in `Ch03.lean`
- Consistency of chapters 2 and 3 together: `Ch03.consistent`, from `Model.finite_model`
- `Core.lean` and `Ch02.lean` were not changed for this chapter
- `bg_3_31` and `bg_3_43` were corrected from the Sanskrit after chapter 14 (decisions 142 and 143)

No theorem in chapters 3 to 17 uses `bg_3_7` yet. Chapter 16 put `bg_3_32` to use.
Chapter 5 put `bg_3_5_gunas` and `bg_3_31` to use, and chapter 6 `bg_3_4`.

### Forward references

Bridges that a later chapter may turn into a derived result. The cited verses were checked in
`data/gita.json`. All three are accepted by the project author.
The fourth bridge, `interp_bg_3_clinging_binds`, is no forward reference: whoever is attached to an act is bound by action (decision 218).
It is accepted by the project author, and proved independent of the other premises (`Model.clinging_bridge_is_independent`).

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_3_own_duty_obligatory` | One's own duty is obligatory | **Proved** from 18.47 (`Ch18.Textual.bg_18_47_niyata`), if *niyata* there is the "obligatory" of 3.8. Chapter 3 keeps the bridge, because it cannot import a later chapter |
| `interp_bg_3_alms_not_kshatriya` | Living on alms is not a kshatriya's own duty | **Supported, not proved.** 18.43 does not list it; that settles it only if the list is complete (`Ch18.alms_not_kshatriya_if`) |
| `interp_bg_3_sattva_excludes_rajas` | Sattva and rajas do not predominate together | **Proved** from 14.10 (`Ch14.sattva_excludes_rajas`). Chapter 3 keeps the bridge, because it cannot import a later chapter |

### Flaws in the English of the data

Compared with the Sanskrit after chapter 14. The first two had reached premises, and the third a summary.

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 3.43 | "the enemy … *vanishes*" | *jahi*, "*slay* the enemy", a command; the other three compared have it | Premise corrected (decision 142) |
| 3.31 | "Those who faithfully follow" | *nityam*, "*constantly*", is missing | Premise corrected (decision 143) |
| 3.20 | Janaka and others "*strove to attain* liberation" | *saṁsiddhim āsthitāḥ*, "*attained* perfection" | Summary corrected (decision 144) |
| 3.7 | "controlling the *organs of action* with the mind" | Controlling the *senses* with the mind, and engaging in karma-yoga *with* the organs of action | Already so (`SensesControlled`) |
| 3.28 | "The *organs* act on the objects of the organs" | *guṇā guṇeṣu vartante*, "the *qualities* act on the qualities" | Already so (`KnowsGunas`) |
| 3.30 | "free from … *egoism*" | *nirmama*, "without the sense of *mine*" | Already so (`MeAndMine`) |
| 3.43 | A bracketed remark at the start | – | Commentary; not used |

Not flaws, but the translator's reading:

| Verse | In the data | Remark |
|---|---|---|
| 3.9 | actions "intended for *God*" | *yajña*, "sacrifice". Sanskrit followed (`ForSacrifice`, decision 216) |
| 3.15 | "the *Vedas*" | *brahma*. The schools differ; see the table at the end |
| 3.42 | "superior to *the gross body*" | Supplied; no body is named. Adidevananda takes the final "He" to be desire, not the Self |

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
| 3.9 | `bg_3_9` | – | `karma_yogi_dedicates`<br>`freedom_is_through_action` | `bg_2_39`<br>`interp_action_bondage_is_rebirth` | *Yajña*, "sacrifice" (decision 216) |
| 3.10 | – | – | – | – | Data. Creation story |
| 3.11 | – | – | – | – | Data. Creation story |
| 3.12 | – | – | – | – | Data. Creation story; no encoded argument uses it |
| 3.13 | `bg_3_13_remnants`<br>`bg_3_13_selfish` | – | `yoga_keeps_the_wheel` | `bg_2_50` | "Freed from all sins" (decision 219) |
| 3.14 | `bg_3_14_food`<br>`bg_3_14_rain`<br>`bg_3_14_sacrifice`<br>`bg_3_14_action` | – | `bg_3_15` | – |  |
| 3.15 | `bg_3_15_brahma`<br>`bg_3_15_immutable` | – | `bg_3_15` | – | "Forever based on sacrifice" not encoded. See decision 227 |
| 3.16 | `bg_3_16` | – | `yoga_keeps_the_wheel`<br>`off_the_wheel_not_one_pointed` | `bg_2_44`<br>`bg_2_50` | Exempts the person content in the Self; see decision 12 |
| 3.17 | `bg_3_17` | – | `steady_still_acts`<br>`no_need_is_not_no_ought` | `interp_2_55_marks`<br>`bg_2_37_therefore_fight` | See decision 11 |
| 3.18 | `bg_3_18` | – | `steady_is_released` | `bg_2_51`<br>`steady_has_yoga`<br>`interp_2_55_marks` | "No dependence on any object" not encoded separately |
| 3.19 | `bg_3_19`<br>`bg_3_8` | – | `bg_3_19_taste_ends`<br>`Unattached` | `bg_2_59_vision` |  |
| 3.20 | – | – | – | – | Data. Example of Janaka, who *attained* perfection (decision 144); acting for the world's sake is formalized at 3.25 |
| 3.21 | `bg_3_21` | – | – | – | "Whatever they uphold as authority" not encoded |
| 3.22 | `bg_3_22_no_duty`<br>`bg_3_22_nothing_sought` | – | `bg_3_22` | – |  |
| 3.23 | – | – | – | – | Data. Counterfactual: 3.5 rules out its "if", so as a plain implication it would be empty |
| 3.24 | – | – | – | – | Data. Counterfactual: 3.5 rules out its "if", so as a plain implication it would be empty |
| 3.25 | `bg_3_25` | – | `steady_still_acts` | `bg_2_51` |  |
| 3.26 | – | – | – | – | Data. Practical advice |
| 3.27 | `bg_3_27`<br>`bg_3_5_gunas` | – | `brahman_ends_doership`<br>`doership_binds` | `bg_2_72_undeluded` |  |
| 3.28 | `bg_3_28` | – | `bg_3_28_not_doer` | – | "The organs act on the objects" not encoded |
| 3.29 | `bg_3_29` | `interp_bg_3_clinging_binds` | `doership_binds`<br>`bg_3_28_not_doer` | `ClingsToAct` | "Should not disturb" not encoded. See decision 218 |
| 3.30 | – | – | `Teaching`<br>`bg_3_30_fights` | `bg_2_53`<br>`arjuna_in_yoga_fights` | "Engage in battle" is derived, not assumed |
| 3.31 | `bg_3_31` | – | – | – | "With faith … without cavil" not encoded. Corrected: "constantly" (decision 143) |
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
| 3.43 | `bg_3_43` | – | `bg_3_43_victory` | `bg_2_55` | Corrected: a command, and desire ends then or later (decision 142) |

## Chapter 4 totals

- 30 textual premises (`Ch04.Textual`)
- 2 interpretive bridges (`Ch04.Interp`), one of them a forward reference
- 24 theorems in `Ch04.lean`
- Consistency of chapters 2 to 4 together: `Ch04.consistent`, from `Model.finite_model`
- `Core.lean`, `Ch02.lean` and `Ch03.lean` were not changed

No theorem in chapters 4 to 17 uses these 7 premises yet: `bg_4_5_krishna`, `bg_4_5_arjuna`, `bg_4_7`, `bg_4_9_attains`, `bg_4_14_knower`, `bg_4_23`, `bg_4_35_sees`.
Chapter 7 put `bg_4_3` to use.

### Forward references

| Bridge | Assumes | Status |
|---|---|---|
| `interp_bg_4_attaining_releases` | Attaining Krishna frees from rebirth | Partly proved in chapter 8, from 8.16: at life's end or without a body (`Ch08.attaining_releases_at_lifes_end`). Still needed in the middle of a life (decision 50) |

`interp_bg_4_burned_does_not_bind` (burned actions do not bind) is not a forward reference. It
gives a meaning to the image of 4.37, in line with 4.41. Both bridges are accepted by the
project author.

### Flaws in the English of the data

Compared with the Sanskrit after chapter 14. None of them reached a premise.

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 4.31 | "This world *ceases to exist* for one who does not perform sacrifices" | *nāyaṁ loko 'sti*, "this world is *not for* him" | Not encoded |
| 4.34 | "Know that the wise ones … will impart the Knowledge to you through prostration" | *tad viddhi praṇipātena*, "*learn* it by prostration …; the wise will teach you" | Followed in the summary |
| 4.38 | "realizes *That*" | *tat* is the *knowledge* just named | Already so (`HasKnowledge`) |

Not flaws, but the translator's reading:

| Verse | In the data | Remark |
|---|---|---|
| 4.21 | actions "for the maintenance of the body" | *śārīraṁ kevalaṁ karma*, "merely bodily action" |
| 4.24 | "The *ladle* is Brahman" | *arpaṇa*, the offering, or its instrument |
| 4.40 | "ignorant and faithless, and has a doubting mind" | Can also be three people: the ignorant, the faithless and the doubter. The encoding, which asks for all three together, is the weaker claim |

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
| 4.10 | `bg_4_10` | `interp_bg_4_attaining_releases` | `bg_4_10_released` | `bg_2_56` | "Many … have" read as: someone has (decision 221) |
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
| 4.23 | `bg_4_23` | – | – | – | "Sacrifice" (*yajña*) is `ForSacrifice` (decision 216) |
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
| 4.35 | `bg_4_35_undeluded`<br>`bg_4_35_sees` | – | `knowledge_ends_desire` | `bg_3_39`<br>`bg_3_40`<br>`no_desire_no_sin` | "In this way" (*evam*) not encoded, see decision 229. Whether this implies a single Self is left open |
| 4.36 | `bg_4_36` | – | `bg_4_36` | – | Premise: past sins are gone. That none is incurred is derived. See decision 219 |
| 4.37 | `bg_4_37` | `interp_bg_4_burned_does_not_bind` | `bg_4_37_unbound` | `freedom_is_through_action` |  |
| 4.38 | `bg_4_38` | – | `bg_4_33` | `PerfectedInYoga` | "Nothing purifying … comparable" not encoded. See decision 231 |
| 4.39 | `bg_4_39_knowledge`<br>`bg_4_39_peace` | – | `bg_4_39` | – |  |
| 4.40 | `bg_4_40_ruin`<br>`bg_4_40_unhappy` | – | `bg_4_40` | – | "Neither this world nor the next" not encoded |
| 4.41 | `bg_4_42` | – | `bg_4_22`<br>`bg_4_37_unbound` | `interp_action_bondage_is_rebirth` | Derived, apart from knowledge dispelling doubt |
| 4.42 | `bg_4_42` | – | `bg_4_42_rise` | `arjuna_in_yoga_fights` |  |

## Chapter 5 totals

- 29 textual premises (`Ch05.Textual`)
- 1 interpretive bridge (`Ch05.Interp`), a forward reference
- 33 theorems in `Ch05.lean`
- Consistency of chapters 2 to 5 together: `Ch05.consistent`, from `Model.finite_model`
- `Core.lean` and chapters 2 to 4 were not changed

No theorem in chapters 5 to 17 uses these 2 premises: `bg_5_4_fools`, `bg_5_12_peace`.
Chapter 6 put `bg_5_21_self` to use.

**A gap in the source, found while working on chapter 6.** The English of 5.3 in `data/gita.json`
lacks the verse's second line. The Sanskrit continues: "free from the pairs of opposites, he is
easily freed from bondage". Chapter 5 was not changed; the missing line is now a theorem,
`Ch06.constant_renouncer_is_released`.

### Forward references

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_5_sankhya_renounces` | Those who follow Sankhya are the ones who renounce actions | **Still an assumption.** 18.49 has *sannyāsa*, not "monasticism", and does not mention the Sankhyas (`Ch18.bg_18_49`) |

The bridge is accepted by the project author. `RenouncesActions` was compared with 6.1–2 in
chapter 6 and kept apart from its monk (decision 28). 18.2 gives *sannyāsa* a definition of its own (`Ch18.Sannyasa`), not linked to it (decision 198).

## Chapter 5 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–4 | Notes |
|---|---|---|---|---|---|
| 5.1 | – | – | – | – | Data. Arjuna's question; answered at 5.2 and by `refusal_binds` |
| 5.2 | `bg_5_2_renunciation`<br>`bg_5_2_excels` | – | `bg_5_2`<br>`renunciation_is_not_inaction` | `bg_2_51_karma_yoga`<br>`bg_3_5` | The karma-yoga half is derived. See decision 20 |
| 5.3 | – | – | `ConstantRenouncer`<br>`bg_5_3_acts` | `bg_2_65`<br>`steady_inaction_in_action` | Definitional verse. "Constant" not encoded |
| 5.4 | `bg_5_4_fools` | `interp_bg_5_sankhya_renounces` | `bg_5_4` | `bg_2_51_karma_yoga` | "The results of both" is reduced to release. See decision 21 |
| 5.5 | – | `interp_bg_5_sankhya_renounces` | `bg_5_4` | `bg_2_51_karma_yoga` | Derived with 5.4. "Is seen by one who sees … as one" not encoded |
| 5.6 | `bg_5_6` | – | `bg_5_6_steady` | `KarmaYoga` | "Hard to attain without yoga" not encoded; the logic has no notion of difficulty |
| 5.7 | – | – | `bg_5_7`<br>`bg_5_7_one_self` | `bg_2_61`<br>`bg_3_5`<br>`steady_is_released` | Derived; no new premise. "The Self of the selves of all beings" left out: see decision 26. The second sentence is the translator's explanation |
| 5.8 | – | – | `bg_5_8`<br>`bg_5_8_activities` | `bg_2_57`<br>`bg_3_28`<br>`bg_3_28_not_doer`<br>`steady_inaction_in_action` | Derived; no new premise. The thought "I do nothing" is encoded only as not thinking "I am the doer" |
| 5.9 | – | – | `bg_5_8`<br>`bg_5_8_activities` | – | Shares its translation with 5.8 |
| 5.10 | `bg_5_10` | – | `bg_5_10_teaching` | `Teaching`<br>`bg_3_31` | Lotus simile not encoded |
| 5.11 | `bg_5_11` | – | `purification_is_not_a_sought_result` | `bg_3_5` | See decision 22. "Solely through the body, mind …" not encoded |
| 5.12 | `bg_5_12_peace`<br>`bg_5_12_bound` | – | `Ch06.desire_binds_in_duty`<br>`Ch06.sin_binds_in_duty` | `Ch06.bg_6_1`<br>`bg_3_37_sin` | Binds without the bridge of 3.29, for one doing his duty. See decision 218 |
| 5.13 | `bg_5_13_happy`<br>`bg_5_13_not_causing` | – | `bg_5_13` | `bg_2_61`<br>`steady_inaction_in_action` | "Without doing" is derived |
| 5.14 | `bg_5_14` | – | `bg_5_14` | `bg_3_5_gunas` | "Nature" is read as the gunas. *Karmāṇi*, "actions" (decision 215) |
| 5.15 | `bg_5_15_sin`<br>`bg_5_15_virtue`<br>`bg_5_15_covered` | – | `bg_5_15`<br>`ignorance_is_not_lack_of_knowledge` | `bg_2_24_omnipresent`<br>`bg_3_29`<br>`bg_3_40` | "The Omnipresent" is read as the Self, not as God. See decision 23 |
| 5.16 | `bg_5_16` | – | `bg_5_16` | `bg_2_59_vision`<br>`bg_4_35_undeluded` | That ignorance is destroyed is derived. Sun simile not encoded |
| 5.17 | `bg_5_17` | – | `bg_5_17` | `bg_2_51_unborn` | "Whose Self is That" not analyzed |
| 5.18 | `bg_5_18` | – | `bg_5_18_learned`<br>`bg_5_18_beings` | – | Read as "from some time on", because `Learned` has no time. See decision 24 |
| 5.19 | `bg_5_19` | – | `bg_5_19`<br>`in_brahman_is_released` | `bg_2_51_unborn`<br>`steady_is_released` | The data's "mirth attained" looks like an error for "birth conquered". That clause is derived. See decision 25 |
| 5.20 | `bg_5_20` | – | `bg_5_20`<br>`in_brahman_is_released` | `bg_2_57`<br>`bg_2_72_undeluded`<br>`bg_2_72_no_relapse`<br>`steady_is_released` | Steady intellect and freedom from delusion are derived |
| 5.21 | `bg_5_21_self`<br>`bg_5_21_undying` | – | `bg_5_21` | `bg_2_70_happy` |  |
| 5.22 | `bg_5_22_sorrow`<br>`bg_5_22_wise` | – | `bg_5_22`<br>`ritualist_not_wise` | `bg_2_14_transient`<br>`bg_2_43_enjoyment` |  |
| 5.23 | `bg_5_23` | – | `bg_5_23_no_desire` | `bg_2_70_happy` | "Can" is folded into one predicate, since the logic has no modality |
| 5.24 | `bg_5_24_become`<br>`bg_5_24_absorbed` | – | `bg_5_24` | – |  |
| 5.25 | `bg_5_25` | – | `bg_5_25` | `bg_2_61` | "Attenuated" sins read as no longer incurred. Since decision 219: freed from those carried too |
| 5.26 | `bg_5_26` | – | `bg_5_26` | `bg_2_63_delusion`<br>`bg_4_35_undeluded`<br>`knowledge_ends_desire` | "Either way" read as: now, not only at life's end (2.72). See decision 27 |
| 5.27 | – | – | `bg_5_28`<br>`bg_5_27_practice` | `bg_2_61`<br>`steady_is_released` | Practice kept as data; compare Ch 6 |
| 5.28 | – | – | `bg_5_28` | `bg_2_61`<br>`steady_is_released` | Derived; no new premise. Shares its translation with 5.27 |
| 5.29 | `bg_5_29` | – | `bg_5_29` | `bg_2_70` | The three titles are one predicate |

## Chapter 6 totals

- 32 textual premises (`Ch06.Textual`)
- 4 interpretive bridges (`Ch06.Interp`), one of them a forward reference
- 32 theorems in `Ch06.lean`
- `bg_6_41` and `bg_6_43` were corrected after chapter 8 (decisions 61 and 62)
- Consistency of chapters 2 to 6 together: `Ch06.consistent`, from `Model.finite_model`.
  `Model.fallen_yogi_model` shows that someone can really die fallen from yoga and later be released.
  `Model.freed_in_this_life_model` shows someone who falls and recovers in the same life.
- `Core.lean` and chapters 2 to 5 were not changed

No theorem in chapters 6 to 17 uses these 4 premises: `bg_6_3_wishes` (idle since decision 224), `bg_6_30`, `bg_6_31`, `bg_6_32`.
Chapter 7 put `bg_6_46` to use.

The four bridges and decisions 28 to 38 are accepted by the project author.

### Bridges

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_6_constant_renouncer_is_monk` | The constant renouncer of 5.3 is a monk in the sense of 6.1 | – |
| `interp_bg_6_seeking_is_expecting` | Whoever seeks the result of an act has expectations | – |
| `interp_bg_6_yoga_is_good` | The one who falls from yoga was engaged in good | – |
| `interp_bg_6_highest_goal_releases` | The highest Goal is release | Partly proved in chapter 8, from 8.21: at life's end or without a body (`Ch08.attaining_releases_at_lifes_end`). Still needed in the middle of a life (decision 50) |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 6.30 | "I do not lose sight of him, and he also is not lost to My vision" (the same thing twice) | "I am not lost to him, and he is not lost to Me" | Only the second clause is a premise |
| 6.35 | The mind is "untamable", yet "can be brought under control" | *durnigraha*, "hard to restrain" | "Untamable" is not encoded |
| 6.1 | "does not keep afire" | *niragni*, "without a fire" | Not encoded |
| 5.3 | The second line is missing | "free from the pairs of opposites, he is easily freed from bondage" | Proved: `Ch06.constant_renouncer_is_released` |

## Chapter 6 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–5 | Notes |
|---|---|---|---|---|---|
| 6.1 | `bg_6_1` | `interp_bg_6_seeking_is_expecting` | `bg_6_1`<br>`bg_6_1_not_by_restraint` | `bg_2_51`<br>`bg_3_4` | See decisions 28 and 29. That the actionless one is no monk is derived. "Does not keep [a] fire" not encoded; the data has "afire" |
| 6.2 | `bg_6_2_same`<br>`bg_6_2_expectations` | `interp_bg_6_seeking_is_expecting`<br>`interp_bg_6_constant_renouncer_is_monk` | `yogi_is_released`<br>`constant_renouncer_is_released`<br>`monk_is_not_the_renouncer_of_5_2` | `bg_2_51`<br>`ConstantRenouncer` | See decisions 28 and 31 |
| 6.3 | `bg_6_3_wishes`<br>`bg_6_3_ascended` | – | `calm_is_not_performing_nothing`<br>`bg_6_3_calm`<br>`ascended_comes_to_inaction` | `bg_3_5`<br>`bg_5_21_self`<br>`steady_inaction_in_action` | *Śama*, "calm". See decisions 30 and 224 |
| 6.4 | – | – | `Ascended` | `Unattached` | Definitional verse |
| 6.5 | – | – | `bg_6_5` | – | Derived from 6.6. "One should save oneself by oneself" not encoded. See decision 32 |
| 6.6 | `bg_6_6_friend`<br>`bg_6_6_enemy` | – | `bg_6_5` | – | "Conquered" read as 6.7's control of body and organs |
| 6.7 | `bg_6_7_composed`<br>`bg_6_7_poised` | – | `bg_6_7`<br>`composed_is_not_manifest` | `bg_2_15`<br>`bg_2_25_unmanifest`<br>`bg_2_61`<br>`steady_has_yoga` | "Honor and dishonor" not encoded. See decisions 33 and 228 |
| 6.8 | – | – | `bg_6_8` | `bg_2_61`<br>`bg_2_66_wisdom`<br>`interp_2_55_marks` | Derived; no new premise. Treating gold and stone alike is read as desiring neither |
| 6.9 | `bg_6_9` | – | `bg_6_9_learned`<br>`bg_6_9_persons` | `bg_5_18` | The persons are listed as data |
| 6.10 | – | – | `bg_6_10_practice` | – | Data. Practice; the word `Practices` stands for 6.10–14 |
| 6.11 | – | – | `bg_6_10_practice` | – | Data. Practice |
| 6.12 | – | – | `bg_6_10_practice` | – | Data. Practice |
| 6.13 | – | – | `bg_6_10_practice` | – | Data. Practice |
| 6.14 | – | – | `bg_6_10_practice` | – | Data. Practice |
| 6.15 | `bg_6_15` | – | `bg_6_15_arjuna` | `bg_2_52` | The *peace* abides in Krishna (decision 215) |
| 6.16 | `bg_6_16` | – | `bg_6_17` | – |  |
| 6.17 | – | – | `Moderate`<br>`bg_6_17` | – | Derived from 6.16 and 6.23. Moderate effort in works not encoded |
| 6.18 | `bg_6_18` | – | `bg_6_18_knower` | `bg_3_43` | "Rests in the Self" reuses 2.53's `SteadfastInSelf` |
| 6.19 | – | – | – | – | Data. Simile |
| 6.20 | – | – | `Absorption`<br>`bg_6_20` | `bg_2_66` | Definitional, with 6.21 |
| 6.21 | `bg_6_21_happy`<br>`bg_6_21_unswerving` | – | `Absorption`<br>`bg_6_20` | `bg_2_66`<br>`bg_2_70_happy` | "Does not swerve from Reality" read as: goes on seeing the Self |
| 6.22 | `bg_6_22` | – | `bg_6_20` | `bg_2_70_happy` | No other acquisition being superior is derived, read as desiring no object |
| 6.23 | `bg_6_23` | – | `bg_6_20`<br>`bg_6_17` | – | Read in one direction only. "Should be practiced with perseverance" not encoded |
| 6.24 | `bg_6_24` | – | `yogi_is_released`<br>`bg_6_3_calm` | – | Only "desires that arise from thoughts" is encoded; the rest is exhortation. See decision 31 |
| 6.25 | – | – | – | – | Data. Practice |
| 6.26 | – | – | – | – | Data. Practice |
| 6.27 | `bg_6_27` | – | `bg_6_27` | `bg_2_72_no_relapse`<br>`no_desire_no_sin` | "Untainted" is redundant. `RajasStilled`, see decision 234. "Alone" is not in the Sanskrit |
| 6.28 | `bg_6_28` | – | `bg_6_28` | `bg_2_66` | "Easily" not encoded |
| 6.29 | `bg_6_29` | – | `bg_6_29`<br>`bg_6_29_either_way`<br>`bg_6_29_one_self` | `bg_2_24_omnipresent`<br>`bg_2_66_wisdom`<br>`bg_5_19`<br>`Ch05.bg_5_20` | See decision 34 |
| 6.30 | `bg_6_30` | – | – | – | The data garbles the first clause, "I am not lost to him"; it is left out. See decision 34 |
| 6.31 | `bg_6_31` | – | – | – | "Unity" not analyzed. See decision 34 |
| 6.32 | `bg_6_32` | – | – | – | See decision 38 |
| 6.33 | – | – | `bg_6_35_answer` | – | Data. Arjuna's objection; answered at 6.35–36 |
| 6.34 | – | – | – | – | Data. Arjuna's objection |
| 6.35 | `bg_6_35` | – | `bg_6_35_answer`<br>`bg_6_15_arjuna` | `bg_2_52` | "Detachment" reuses `Dispassionate`. The data's "untamable" is *durnigraha*, "hard to restrain". See decision 35 |
| 6.36 | `bg_6_36` | – | `bg_6_35_answer` | – | "Difficult" not encoded. See decision 35. "Can": for one who keeps striving with a controlled mind (decision 221) |
| 6.37 | – | – | `FallenFromYoga`<br>`fallen_did_not_have_yoga` | `bg_2_51_unborn` | Arjuna's question, encoded as a definition; answered by `fallen_is_freed_if_he_strives` |
| 6.38 | – | – | `deplorable_end_is_not_ruin` | – | Data. Arjuna's question |
| 6.39 | – | – | – | – | Data. Arjuna's question |
| 6.40 | `bg_6_40` | `interp_bg_6_yoga_is_good` | `bg_6_40`<br>`deplorable_end_is_not_ruin` | `bg_2_62_anger`<br>`bg_2_63_memory`<br>`bg_2_63_understanding`<br>`bg_2_63_ruin`<br>`anger_ruins` | The general rule is the premise; the claim about the fallen yogi is derived. See decision 36 |
| 6.41 | `bg_6_41` | – | `fallen_is_born_again`<br>`fallen_did_not_have_yoga`<br>`rebirth_from_any_fall_excludes_recovery` | `bg_2_51_unborn` | Applies at life's end. See decision 61. "Eternal years" cannot be endless, since a birth follows |
| 6.42 | `bg_6_41` | – | `fallen_is_born_again` | – | One premise with 6.41. "More difficult to come by" not encoded |
| 6.43 | `bg_6_43` | – | `fallen_is_freed_if_he_strives` | – | "There" is the new birth after dying fallen. See decision 62 |
| 6.44 | – | – | – | – | Data. The seeker's transcending Vedic rituals is not encoded; compare 2.42–46 |
| 6.45 | `bg_6_45` | `interp_bg_6_highest_goal_releases` | `fallen_is_freed_if_he_strives` | – | See decision 37. For one who keeps striving (decision 221) |
| 6.46 | `bg_6_46` | – | `bg_6_47_arjuna` | `bg_2_31`<br>`interp_arjuna_kshatriya`<br>`interp_bg_3_own_duty_obligatory` | "Those of knowledge" are not the men of Knowledge of 4.38 and 7.17; proved in chapter 7, see decision 41 |
| 6.47 | `bg_6_47` | – | `bg_6_47_arjuna` | – | See decision 38 |

## Chapter 7 totals

- 33 textual premises (`Ch07.Textual`)
- 2 interpretive bridges (`Ch07.Interp`), both forward references
- 35 theorems in `Ch07.lean`
- Consistency of chapters 2 to 7 together: `Ch07.consistent`, from `Model.finite_model`.
  `Model.held_as_self_model` shows that 7.18 leaves the number of Selves open, and
  `Model.never_freed_model` that not everyone has to be released.
- `Core.lean` and chapters 2 to 6 were not changed. `Model.lean` was: from chapter 7 on, Arjuna must
  be released at some time (`arjuna_will_be_released`), so the models in which he is lost forever
  were replaced.

No theorem in chapters 7 to 17 uses these 2 premises yet: `bg_7_24`, `bg_7_25`. Chapter 15 put `bg_7_5` to use.
Chapter 9 put `bg_7_6_source`, `bg_7_17_dear` and `bg_7_23_gods` to use.

Both bridges and decisions 39 to 49 are accepted by the project author.

### Bridges

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_7_crossing_ends_delusion` | Whoever has crossed Maya is no longer deluded | 14.20: **supported, not proved.** 14.22–25 give it if whoever has crossed Maya has the marks of one beyond the qualities (`Ch14.crossing_ends_delusion_if_marks`). No verse says so |
| `interp_bg_7_knowing_krishna_is_knowledge` | Whoever knows Krishna in truth has Knowledge | 15.19: who knows Me thus is all-knowing. Checked: supported, not discharged (decision 151) |

### The English of the data

No line is missing and no clause is garbled. Points where the wording matters:

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 7.13 | "these three qualities made of the gunas" (circular) | *bhāva*, "states" or "things", as in 7.12 | Nothing depends on it |
| 7.18 | "the man of Knowledge is the Self itself. This is my opinion." | *ātmā eva me matam*; the other four translators read "My (own) Self" | Decision 40 |
| 7.19 | "attains Me" | *prapadyate*, rendered "take refuge" in 7.14–15 and "resort to" in 7.20 | English followed; decision 46 |
| 7.29 | Bracketed sentences on "aspirants of the middle class" | Not in the verse | Commentary; not used |

## Chapter 7 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–6 | Notes |
|---|---|---|---|---|---|
| 7.1 | `bg_7_1` | `interp_bg_7_knowing_krishna_is_knowledge` | `bg_7_1` | `knowledge_ends_desire`<br>`interp_bg_4_attaining_releases` | See decision 44 |
| 7.2 | `bg_7_2` | – | `bg_7_1` | – | "Combined with realization" not encoded |
| 7.3 | `bg_7_3` | – | `no_one_knows_needs_an_exception` | – | Read as: someone does know him. Rarity and "endeavors for perfection" not encoded |
| 7.4 | – | – | `bg_7_4_eightfold`<br>`bg_7_5_agrees_with_3_42` | `Ch03.bg_3_42` | Data. The eight divisions are listed as data |
| 7.5 | `bg_7_5` | – | `bg_7_5_agrees_with_3_42` | `Ch03.bg_3_42` | "By which this world is upheld" not encoded. Bears on decision 2 |
| 7.6 | `bg_7_6_source`<br>`bg_7_6_origin` | – | `origin_is_not_beginning`<br>`origin_is_not_agency` | `nothing_comes_to_be`<br>`bg_4_13_non_agent` | See decision 45. "The universe" read as whatever is ever manifest |
| 7.7 | `bg_7_7_highest`<br>`bg_7_7_strung` | – | `bg_7_12` | – | Pearl simile not encoded |
| 7.8 | – | – | `bg_7_8_manifestations` | – | Data. What Krishna is in things; compare Ch 10 |
| 7.9 | – | – | `bg_7_8_manifestations` | – | Data |
| 7.10 | – | – | `bg_7_8_manifestations` | – | Data |
| 7.11 | – | – | `bg_7_8_manifestations`<br>`righteous_desire_still_deludes` | `bg_2_70`<br>`bg_3_39`<br>`bg_3_40` | Data. Righteous desire is still desire for the one who has it |
| 7.12 | `bg_7_12` | – | `bg_7_12`<br>`being_in_is_not_pervading` | `bg_2_24_omnipresent` | "They are within Me" is 7.7. See decision 45 |
| 7.13 | `bg_7_13` | `interp_bg_7_crossing_ends_delusion` | `bg_7_14`<br>`gunas_work_through_krishna` | `bg_3_5_gunas`<br>`bg_4_13_agent` | That the gunas delude is carried by the bridge. The data's "qualities made of the gunas" is *bhāva*, "states" |
| 7.14 | `bg_7_14` | `interp_bg_7_crossing_ends_delusion` | `bg_7_14`<br>`crossing_is_not_stopping_the_gunas` | `bg_3_5`<br>`bg_3_5_gunas` | "Difficult" not encoded. See decision 43. "Alone" (decision 222) |
| 7.15 | `bg_7_15_deprived`<br>`bg_7_15_no_refuge` | – | `bg_7_15` | `bg_3_40` | "Foolish" is derived. "By Maya" not encoded. Compare 9.30 |
| 7.16 | `bg_7_16` | – | `OfClass`<br>`desiring_devotee`<br>`virtuous_deeds_are_not_accrued_virtue` | `bg_2_50`<br>`bg_3_39`<br>`bg_3_40`<br>`HasKnowledge` | See decision 49 |
| 7.17 | `bg_7_17_steadfast`<br>`bg_7_17_excels`<br>`bg_7_17_dear` | – | `SoleDevotion`<br>`bg_7_17`<br>`knower_is_best_yogi`<br>`those_of_knowledge_are_not_the_knowers`<br>`knower_is_released` | `knowledge_ends_desire`<br>`bg_6_46`<br>`bg_6_47`<br>`yogi_is_released` | One-pointed devotion is derived. "I am very dear to" him not encoded. See decision 41 |
| 7.18 | `bg_7_18_self`<br>`bg_7_18_set` | – | `bg_7_18_one_self`<br>`desiring_devotee` | `MindOnKrishna` | "Noble" not encoded. See decision 40 |
| 7.19 | `bg_7_19` | – | `knower_is_not_reborn`<br>`bg_7_1` | `bg_2_51_unborn` | "At the end of many births" and rarity not encoded. See decisions 41 and 46 |
| 7.20 | `bg_7_20` | – | `bg_7_20`<br>`bg_7_17` | `bg_3_39`<br>`bg_3_40` | "Deprived of their wisdom" is derived. "Guided by their own nature" not encoded. See decision 47 |
| 7.21 | – | – | – | – | Data. Krishna strengthens that faith |
| 7.22 | `bg_7_22` | – | `bg_7_23`<br>`dispensing_is_not_creating` | `bg_5_14` | See decision 47 |
| 7.23 | `bg_7_23_limited`<br>`bg_7_23_gods`<br>`bg_7_23_devotees` | – | `bg_7_23`<br>`devotee_is_released`<br>`arjuna_will_be_released` | `bg_4_3`<br>`interp_bg_4_attaining_releases` | See decision 39 |
| 7.24 | `bg_7_24` | – | `bg_7_24` | `bg_2_25_unmanifest`<br>`bg_4_8` | The theorem explains the verse; the premise itself is not used yet. See decision 48 |
| 7.25 | `bg_7_25`<br>`bg_7_13` | – | `bg_7_25` | `bg_2_12`<br>`bg_4_14_untainted`<br>`delusion_binds` | "Enveloped by yoga-maya" not encoded |
| 7.26 | `bg_7_26_knows`<br>`bg_7_26_unknown` | – | `bg_7_26`<br>`no_one_knows_needs_an_exception`<br>`knowing_takes_refuge` | `bg_2_28` | See decision 42 |
| 7.27 | `bg_7_27` | – | `nobody_is_born_knowing`<br>`bg_7_25` | `bg_4_35_undeluded` | "Upon their birth" is a moment, `AtBirth`, not the whole life |
| 7.28 | `bg_7_28` | – | `knowledge_brings_devotion`<br>`brahman_brings_devotion` | `knowledge_ends_desire`<br>`bg_2_72_no_relapse`<br>`no_desire_no_sin` | "Firm in their convictions" not encoded. See decision 49. See decision 219 |
| 7.29 | `bg_7_29` | – | `bg_7_29` | `bg_6_45`<br>`interp_bg_6_highest_goal_releases` | Its bracketed sentences are the translator's commentary and are not used |
| 7.30 | `bg_7_30` | – | `bg_7_30` | – | Compare 2.72 and 8.5 |

## Chapter 8 totals

- 18 textual premises (`Ch08.Textual`)
- 1 interpretive bridge (`Ch08.Interp`)
- 29 theorems in `Ch08.lean`
- Consistency of chapters 2 to 8 together: `Ch08.consistent`, from `Model.finite_model`.
  `Model.dark_course_model` shows that a practicing yogi can really go by the dark course, return, and
  later be released. `Model.freed_in_this_life_model` shows someone who sinned and is freed in the same
  body. `Model.no_return_alone_is_not_release` shows that 8.16 and 8.21 do not prove the two bridges.
- `Core.lean` and chapters 3, 4, 5 and 7 were not changed. At the project author's decision, `bg_2_22`
  (with `bg_2_13`) was corrected in chapter 2, and `bg_6_41` and `bg_6_43` in chapter 6. `Model.lean` changed too: bodies are now manifest
  only in one of the two phases (the other is Brahma's night), the lost can also be at life's end and
  are reborn only then, and `Practices` holds of whoever will be freed.

No theorem in chapters 8 to 17 uses `bg_8_20` yet.

The bridge and decisions 50 to 60 are accepted by the project author.

### Bridge

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_8_knowing_all_three` | Whoever knows Brahman, the individual Self and all about actions (7.29) is a knower of Brahman (8.24) | – (it only unpacks what chapter 7 bundled) |

### Forward references

| Premise | What is ours | Compare |
|---|---|---|
| `bg_8_19` | The exception for the released | 14.2: those who attain identity with Krishna "are not born even during creation". **Confirmed** (`Ch14.bg_14_2_confirms_8_19`) |

### Flaws in the English of the data

No whole line is missing. Six places differ from the Sanskrit:

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 8.16 | "no *return* after reaching Me" | *punar janma na vidyate*, "no *rebirth*", as in 8.15. The other translators have "rebirth" | `Returns` is defined as having a new birth ahead, so nothing is lost |
| 8.19 | The beings dissolve "of its own accord" | *avaśaḥ*, "helplessly", nearly the opposite | Not encoded |
| 8.25 | Scrambled: "returns, smoke, night, as also the dark fortnight …" | Smoke, night and the rest are the stations of the path | Encoded in the Sanskrit order (`bg_8_24_stations`) |
| 8.11 | Those who enter the Goal "aspire for it" | It is those who practice celibacy who aspire for it | Not encoded |
| 8.9 | "he attains the Supreme Person" | Supplied from 8.10; the two verses are one sentence | 8.9 kept as data |
| 8.20 | "*distinct from* that Unmanifested" | *paraḥ*, "higher than", "beyond" | The two are kept apart; no ranking is encoded |

**A gap in the comparison.** In `data/translation.json` the text given for Swami Adidevananda in this
chapter is nearly word for word Swami Gambirananda's, in 26 of 28 verses. In the other chapters this
happens once in all. So for chapter 8 he is no independent witness, and the data has no translation
from Ramanuja's school. `data/` was not changed.

## Chapter 8 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–7 | Notes |
|---|---|---|---|---|---|
| 8.1 | – | – | `Topic` | – | Data. Arjuna's questions, about the terms of 7.29–30 |
| 8.2 | – | – | `Topic` | – | Data. How Krishna is known at death is answered by 7.30 and 8.5 |
| 8.3 | – | – | `bg_8_3_answers` | – | Data. "Action" is narrower than `Act`. See decision 59 |
| 8.4 | – | – | `bg_8_3_answers` | – | Data. "I Myself am … within this body" may bear on one Self or many |
| 8.5 | – | – | `bg_8_5`<br>`bg_8_5_if_straight` | `MindOnKrishna`<br>`AttainsKrishna`<br>`bg_2_22` | Derived from 8.6. See decision 52 |
| 8.6 | `bg_8_6` | – | `ThinksOf`<br>`GoesTo`<br>`last_thought_is_not_the_last_word`<br>`attaining_an_entity_is_not_rebirth` | `bg_7_23_devotees` | See decisions 52 and 53 |
| 8.7 | – | – | `bg_8_7` | `MindOnKrishna` | Derived from 8.5. "And fight": `Model.obedient_arjuna_model` |
| 8.8 | `bg_8_8` | – | `bg_8_14` | `Practices`<br>`MindOnKrishna` | "Existing in the effulgent region" not encoded. See decision 57 |
| 8.9 | – | – | `bg_8_9_titles` | – | Data. Description of the supreme Person |
| 8.10 | – | – | `bg_8_5`<br>`bg_8_12_practice` | – | Derived: a case of 8.5. The practice is data |
| 8.11 | – | – | `bg_8_11` | `bg_6_45` | Derived; no new premise. Freedom from attachment is not needed |
| 8.12 | `bg_8_13` | – | `DepartsInYoga`<br>`bg_8_12_practice` | – | One sentence with 8.13 in the Sanskrit (decision 222) |
| 8.13 | `bg_8_13` | – | `bg_8_13` | `AtHighestGoal` | With the disciplines of 8.12 (decision 222) |
| 8.14 | `bg_8_14` | – | `bg_8_14` | `Disciplined`<br>`MindOnKrishna` | "Easily" not encoded |
| 8.15 | `bg_8_16` | – | `attaining_releases_at_lifes_end` | – | Says the same as 8.16. "Abode of sorrows" not encoded |
| 8.16 | `bg_8_16`<br>`bg_8_16_worlds` | – | `Returns`<br>`no_return_is_release`<br>`released_do_not_return`<br>`attaining_releases_at_lifes_end`<br>`desire_excludes_release`<br>`bg_8_16` | `bg_2_22`<br>`bg_2_51_unborn`<br>`InRighteousWorlds`<br>`WithGods` | See decisions 50 and 60 |
| 8.17 | `bg_8_17` | – | – | – | Only that day and night alternate without end. Their length is not encoded |
| 8.18 | `bg_8_18_emerge`<br>`bg_8_18_dissolve` | – | `bg_8_18`<br>`two_unmanifests` | `bg_7_6_origin` | See decision 56 |
| 8.19 | `bg_8_19` | – | `no_return_is_release`<br>`dissolution_needs_an_exception` | – | See decision 50 |
| 8.20 | `bg_8_20` | – | `dissolution_is_not_ceasing_to_be`<br>`bg_8_20_fits_every_self` | `nothing_ceases_to_be`<br>`something_is_manifest`<br>`bg_2_18_self`<br>`bg_2_20_eternal`<br>`bg_2_25_unmanifest` | See decision 56 |
| 8.21 | `bg_8_21` | – | `attaining_releases_at_lifes_end`<br>`highest_goal_if_krishnas_abode` | `AtHighestGoal`<br>`bg_6_45` | "My supreme abode" not encoded. See decision 58 |
| 8.22 | – | – | `bg_8_22`<br>`bg_8_22_one_self` | `bg_2_24_omnipresent`<br>`bg_7_7_strung`<br>`bg_7_23_devotees`<br>`SoleDevotion` | Derived; no new premise. Bears on decision 2 |
| 8.23 | – | – | `Returns` | `NewBodyAt` | Definitional, with 8.26. "Time" read as the course taken |
| 8.24 | `bg_8_24` | `interp_bg_8_knowing_all_three` | `bg_8_24`<br>`the_established_need_no_course`<br>`bg_8_24_stations` | `bg_2_72_end`<br>`in_brahman_is_released` | See decision 55 |
| 8.25 | `bg_8_25` | – | `dark_course_yogi_does_not_have_yoga`<br>`dark_course_is_not_the_end` | `yogi_is_released`<br>`bg_6_45` | See decision 54 |
| 8.26 | `bg_8_26_bright`<br>`bg_8_26_dark` | – | `bg_8_26` | – | "Eternal" not encoded |
| 8.27 | `bg_8_27` | – | `bg_8_27`<br>`bg_8_27_therefore` | `delusion_binds`<br>`yogi_is_released` | See decision 54 |
| 8.28 | `bg_8_28` | – | `bg_8_28` | `bg_3_39`<br>`bg_3_40` | "This" read as the two courses. Transcending the results of righteous deeds not encoded |

## Chapter 9 totals

- 23 textual premises (`Ch09.Textual`)
- No interpretive bridge
- 27 theorems in `Ch09.lean`
- Consistency of chapters 2 to 9 together: `Ch09.consistent`, from `Model.finite_model`.
  `Model.sinner_devotee_model` shows that 9.30–31 can really happen to someone.
  `Model.never_freed_model` now also shows a worshipper "by the wrong method" (9.23) who is never freed.
- `Core.lean` and chapters 2 to 8 were not changed. In `Model.lean`, `AbidesInKrishna` now holds of whoever
  will be freed, since 9.29 says it of every devotee.

No theorem in chapters 9 to 17 uses these 3 premises: `bg_9_9` (idle since decision 233), `bg_9_21`, `bg_9_22`.
Chapter 10 put `bg_9_29_impartial` to use, and chapter 14 `bg_9_31_devotee`.

Decisions 63 to 73 are accepted by the project author.

### Flaws in the English of the data

No line is missing.

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 9.3 | "*disregarding* this Dharma" | *aśraddadhānāḥ*, "without faith in"; all the others have "faith" | `DisregardsDharma` is explained as lacking faith in it |
| 9.15 | Scrambled; "in many ways" | *ekatvena*, *pṛthaktvena*: "as one", "as distinct" | Encoded in the Sanskrit sense (`Way`) |
| 9.22 | "becoming *non-different from Me*" | *ananyāḥ*; the others have "thinking of no one else" or the like, and Gambirananda himself has "single-minded" for *ananya* in 9.13 and 9.30 | Read as single-minded. See decision 69 |
| 9.25 | "the *Beings*" | *bhūta*, spirits, not the beings of 9.4–8 | `Lesser.spirits` |
| 9.32 | A long bracket; "sin-women" | The bracket is the translator's note | Bracket not used |
| 9.33 | "devoted, *wise sages*" | *rājarṣi*, "royal sages" | Not encoded |
| 9.34 | "Me, *who am thus the Self*" | *ātmānam*; three of the other four take it as one's own self or mind | Not encoded |

## Chapter 9 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Theorem or definition | Reused from Ch 2–8 | Notes |
|---|---|---|---|---|
| 9.1 | – | `bg_9_1` | `knowledge_ends_desire`<br>`bg_7_19`<br>`interp_bg_7_knowing_krishna_is_knowledge`<br>`interp_bg_4_attaining_releases` | Derived. "Evil" read as sin and rebirth |
| 9.2 | – | `bg_9_2_praise` | – | Data |
| 9.3 | `bg_9_3` | `bg_9_3` | `bg_8_16`<br>`released_do_not_return` | At life's end. See decision 71 |
| 9.4 | `bg_9_4` | `bg_9_4`<br>`being_in_krishna_is_not_dwelling_there` | `bg_2_24_omnipresent`<br>`bg_2_25_unmanifest`<br>`bg_7_7_strung` | See decision 63 |
| 9.5 | `bg_9_5_dwell`<br>`bg_9_5_sustain` | `bg_9_5`<br>`being_in_krishna_is_not_dwelling_there` | `bg_2_28`<br>`bg_7_6_origin` | See decision 63 |
| 9.6 | – | `bg_9_4` | `bg_7_7_strung` | Derived. The simile of wind and space is not encoded |
| 9.7 | `bg_9_7_return`<br>`bg_9_7_project` | `bg_9_7` | `Night`<br>`bg_8_18_dissolve`<br>`bg_8_19` | See decision 70 |
| 9.8 | – | `bg_9_8` | `bg_8_17` | Derived. The beings' powerlessness is 3.5 |
| 9.9 | `bg_9_9` | `bg_9_9` | `bg_2_62_desire`<br>`bg_2_62_anger`<br>`bg_2_63_delusion`<br>`bg_3_22_nothing_sought`<br>`bg_3_29`<br>`bg_4_14_untainted` | Unattached to the projecting: premise; to every act and object: derived, with `interp_bg_3_clinging_binds` (decisions 218 and 233) |
| 9.10 | – | `bg_9_10` | `bg_3_5_gunas`<br>`bg_4_13_non_agent`<br>`bg_7_6_source` | Derived. "Supervisor" not encoded. See decision 70 |
| 9.11 | `bg_9_12` | `bg_9_11` | `Ch07.bg_7_15` | One premise with 9.12 |
| 9.12 | `bg_9_12` | `bg_9_11` | `EvilDoer` | Vain hopes, actions and knowledge not encoded |
| 9.13 | `bg_9_13` | `bg_9_13` | `SoleDevotion`<br>`bg_7_23_devotees` | The highest Goal if they stay noble |
| 9.14 | `bg_9_14` | `bg_9_13` | `bg_6_45` | See decision 72 |
| 9.15 | `bg_9_15` | `bg_9_15` | `devotee_is_released` | See decision 69 |
| 9.16 | – | `bg_9_16_manifestations` | – | Data |
| 9.17 | – | `bg_9_16_manifestations` | – | Data |
| 9.18 | – | `bg_9_16_manifestations` | – | Data |
| 9.19 | – | `bg_9_16_manifestations` | – | Data. "Existence and non-existence" would need care beside 2.16 |
| 9.20 | `bg_9_21` | `seekers_of_heaven_return` | `Ritualist`<br>`WithGods` | One premise with 9.21. "Purified of sin" not encoded |
| 9.21 | `bg_9_21` | `seekers_of_heaven_return` | `bg_2_43_desire`<br>`desire_excludes_release`<br>`no_return_is_release` | At life's end. The return is also derived; the exhaustion of merit is not encoded |
| 9.22 | `bg_9_22` | `bg_9_22_one_self` | `SoleDevotion`<br>`MindOnKrishna` | See decision 69. In 2.45 Arjuna is told not to be anxious for these same two things |
| 9.23 | `bg_9_23` | `worship_by_the_wrong_method_is_not_devotion` | `devotee_is_released` | See decision 65 |
| 9.24 | – | `bg_9_24` | `bg_7_20`<br>`desire_excludes_release`<br>`no_return_is_release` | Derived. Enjoyer and Lord of sacrifices: compare 5.29 |
| 9.25 | `bg_9_25` | `bg_9_25` | `bg_7_23_gods`<br>`bg_7_23_devotees` | – |
| 9.26 | `bg_9_26` | `accepting_a_gift_is_not_accepting_virtue` | `bg_5_15_virtue`<br>`bg_2_24_omnipresent` | See decision 73 |
| 9.27 | – | `OffersAll`<br>`unbound_offers_all`<br>`bg_9_27_offerings` | `ForGod`<br>`bg_3_9` | Definition; an exhortation. That the unbound offer all needs a link between sacrifice and Krishna (decision 216) |
| 9.28 | `bg_9_28` | `bg_9_28` | `interp_bg_4_attaining_releases` | For Arjuna. "Yoga of renunciation" not encoded |
| 9.29 | `bg_9_29_impartial`<br>`bg_9_29_mutual` | `none_dear_is_not_7_17`<br>`existing_in_devotees_is_not_containment` | `bg_7_17_dear`<br>`AbidesInKrishna` | See decisions 66 and 67 |
| 9.30 | `bg_9_30` | `bg_9_31`<br>`bad_conduct_is_not_lack_of_virtuous_deeds` | `bg_7_16` | See decision 68 |
| 9.31 | `bg_9_31_peace`<br>`bg_9_31_devotee` | `bg_9_31`<br>`not_ruined_is_not_2_63` | `bg_2_70`<br>`no_desire_no_sin`<br>`devotee_is_released`<br>`bg_2_62_anger`<br>`anger_ruins`<br>`DeplorableEnd` | See decisions 67 and 68. "Soon" not encoded |
| 9.32 | `bg_9_32` | `bg_9_32`<br>`bg_9_32_even_they` | `TakesRefuge`<br>`AtHighestGoal`<br>`interp_bg_6_highest_goal_releases` | See decision 64 |
| 9.33 | – | `bg_9_32` | – | Derived: the same for every order. "Fleeting, miserable world" not encoded |
| 9.34 | – | `bg_9_34` | `bg_7_23_devotees` | Derived. Repeated in 18.65 |

## Chapter 10 totals

- 13 textual premises (`Ch10.Textual`)
- No interpretive bridge
- 23 theorems in `Ch10.lean`
- Consistency of chapters 2 to 10 together: `Ch10.consistent`, from `Model.finite_model`.
  `Model.grace_model` shows that 10.7–11 can really happen to someone who starts out desiring and ignorant.
- `Core.lean` and chapters 2 to 9 were not changed. In `Model.lean`, `MindOnKrishna` now holds of whoever
  will be freed, since 10.9 says it of all who realize that Krishna is the origin.

Every premise of this chapter is used by some theorem.

Decisions 74 to 85 are accepted by the project author.

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 10.4 | "birth, death, and fearlessness" | *bhayaṁ cābhayam eva ca*, "*fear* and also fearlessness"; all the others have it | `fear` restored in `Disposition` |
| 10.23 | Eleven names: Aja, Ekapada, … Isvara | One name, *Śaṅkara*; three of the other four have it | "Shankara" in the list |
| 10.25 | "the ritual of Japa of the immovables, the Himalayas" | Two clauses: of rituals, Japa; of immovable things, the Himalaya | Separated in the list |
| 10.36 | "the irresistible *end* of the mighty"; "excellence" | *tejas tejasvinām*, "splendor of the splendid"; *jaya*, "victory" | Sanskrit followed in the list |
| 10.41 | "Whatever object [all living beings]" | *sattvam*, "being" | Read as any entity |
| 10.12–13, 10.21, 10.27, 10.34 | Brackets | The translator's notes | Not used |

Not flaws, but the wording matters:

| Verse | In the data | Remark |
|---|---|---|
| 10.2, 10.7 | "majesty" in both | Two Sanskrit words, *prabhava* (origin, power) and *vibhūti* (manifestation). Decision 74 |
| 10.6 | "the four Manus" | Two others: "the ancient four and the Manus" |
| 10.11 | "residing in their hearts" | Others: "in their mental activity as its object", "as their very Self" |
| 10.12 | "the supreme Light" | *paraṁ dhāma*, the "supreme abode" of 8.21. Decision 78 |
| 10.15 | "You alone" | *svayam eva*, "Yourself indeed". Two others agree; one has no "alone", and one has "know Yourself alone" |
| 10.28 | "Kandarpa, the Progenitor" | The god of love as the cause of offspring, not a creator. Not corrupted |
| 10.34 | "bestower of prosperity" | Two others: "origin of all that is to be born" |

`data/translation.json` has no translation of 10.30 by Dr. Sankaranarayan, and his 10.31 is mixed up with
10.30. Swami Adidevananda's text is independent of Swami Gambirananda's in this chapter, unlike in
chapter 8.

## Chapter 10 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Theorem or definition | Reused from Ch 2–9 | Notes |
|---|---|---|---|---|
| 10.1 | – | – | – | Data. Announces the topic |
| 10.2 | `bg_10_2_alone` | `bg_10_2` | `bg_2_28`<br>`bg_7_6_origin` | For everyone, with 7.26. That his being their source is the *reason* is not analyzed. See decisions 74 and 225 |
| 10.3 | `bg_10_3`<br>`bg_10_3_sins` | `bg_10_3`<br>`bg_10_3_if_in_truth` | `bg_3_39`<br>`bg_3_40`<br>`no_desire_no_sin` | "Undeluded" and "freed from past sins" are premises; no new sin is derived. See decision 75. See decision 219 |
| 10.4 | `bg_10_5` | `Disposition`<br>`bg_10_5` | – | One premise with 10.5. "Fear" restored from the Sanskrit |
| 10.5 | `bg_10_5` | `bg_10_5`<br>`springing_from_krishna_is_not_being_assigned` | `bg_2_14_produce`<br>`bg_2_14_transient`<br>`bg_5_14`<br>`bg_7_6_origin` | See decision 81 |
| 10.6 | – | `bg_10_6_progenitors` | – | Data. Compare 4.1 |
| 10.7 | `bg_10_7` | `bg_10_7`<br>`bg_10_7_if_at_once`<br>`the_promised_knowing_is_not_comprehending` | `Disciplined`<br>`yogi_is_released` | See decisions 74 and 76 |
| 10.8 | `bg_10_8` | `bg_10_8` | `KnowsAsSource`<br>`bg_9_29_mutual`<br>`devotee_is_released` | "Everything moves on due to Me" and "filled with fervor" not encoded. See decision 79 |
| 10.9 | `bg_10_9` | `bg_10_8`<br>`rejoicing_is_not_2_66` | `MindOnKrishna`<br>`Ch02.bg_2_66`<br>`bg_5_15_covered`<br>`yogi_is_released` | Dedicating their lives and enlightening one another not encoded. See decision 80 |
| 10.10 | `bg_10_10_given`<br>`bg_10_10_leads` | `EverDevoted`<br>`bg_10_10`<br>`grace_is_not_partiality` | `AttainsKrishna`<br>`interp_bg_4_attaining_releases`<br>`bg_9_29_impartial` | See decision 77 |
| 10.11 | `bg_10_11_lamp`<br>`bg_10_11_darkness` | `bg_10_11`<br>`bg_10_11_if_knowledge` | `Ignorant`<br>`bg_9_29_mutual`<br>`knower_is_released` | See decision 77 |
| 10.12 | – | `bg_10_12`<br>`bg_10_12_titles` | `bg_2_24_omnipresent`<br>`Ch04.bg_4_6` | Derived for "eternal", "Birthless" and "Omnipresent"; the other titles are data. "Supreme Light" is *dhāma*, the "abode" of 8.21: see decision 78 |
| 10.13 | – | `bg_10_12`<br>`bg_10_13_witnesses` | – | Shares its translation with 10.12 |
| 10.14 | – | `bg_10_2` | – | Derived, with 10.2. Arjuna's acceptance is not encoded |
| 10.15 | – | `bg_10_2`<br>`knowing_in_truth_is_not_comprehending` | `bg_10_2_alone`<br>`bg_7_3` | Derived, "alone" only, from Krishna's own words. Arjuna's words are no premise. See decisions 74 and 225 |
| 10.16 | – | – | – | Data. Arjuna's request. Pervading is 2.24 |
| 10.17 | – | – | – | Data. Arjuna's question; see decision 75 |
| 10.18 | – | – | – | Data. Arjuna's request |
| 10.19 | – | – | – | Data. "No end": see decision 85 |
| 10.20 | – | `bg_10_20`<br>`bg_10_20_one_self` | `bg_2_24_omnipresent`<br>`bg_2_28`<br>`bg_7_6_origin`<br>`bg_9_5_sustain` | Derived, **except "I am the Self", which is left out**. See decision 78 |
| 10.21 | – | `bg_10_21_manifestations` | – | Data |
| 10.22 | – | `bg_10_21_manifestations` | – | Data |
| 10.23 | – | `bg_10_21_manifestations` | – | Data. Eleven names replaced by *Śaṅkara*, as in the Sanskrit |
| 10.24 | – | `bg_10_21_manifestations` | – | Data |
| 10.25 | – | `bg_10_21_manifestations` | – | Data. Two clauses separated, as in the Sanskrit |
| 10.26 | – | `bg_10_21_manifestations` | – | Data |
| 10.27 | – | `bg_10_21_manifestations` | – | Data |
| 10.28 | – | `bg_10_21_manifestations` | – | Data |
| 10.29 | – | `bg_10_21_manifestations` | – | Data |
| 10.30 | – | `bg_10_21_manifestations` | – | Data |
| 10.31 | – | `bg_10_21_manifestations` | – | Data |
| 10.32 | – | `bg_10_21_manifestations` | – | Data. "Beginning, middle and end" is 10.20 again |
| 10.33 | – | `bg_10_21_manifestations` | – | Data |
| 10.34 | – | `bg_10_21_manifestations` | – | Data. The bracket is the translator's note |
| 10.35 | – | `bg_10_21_manifestations` | – | Data |
| 10.36 | – | `bg_10_21_manifestations` | – | Data. "Splendor" and "victory", as in the Sanskrit |
| 10.37 | – | `bg_10_21_manifestations`<br>`i_am_is_not_identity` | `krishna_is_not_arjuna` | Data. The theorem shows what "I am" cannot mean. See decision 84 |
| 10.38 | – | `bg_10_21_manifestations` | – | Data |
| 10.39 | – | `bg_10_39` | `bg_7_6_origin`<br>`bg_7_7_strung` | Derived, with 10.42 for the sustaining. The "seed" repeats 7.10. See decision 82 |
| 10.40 | – | – | – | Data. "No limit": see decision 85 |
| 10.41 | `bg_10_41` | `bg_10_41` | – | See decision 83 |
| 10.42 | `bg_10_42` | `a_part_is_not_a_piece_of_the_self`<br>`bg_10_42` | `bg_2_24_omnipresent`<br>`something_is_manifest`<br>`bg_9_4`<br>`bg_9_5_sustain` | "In a special way" not encoded. See decision 83 |

## Chapter 11 totals

- 7 textual premises (`Ch11.Textual`)
- No interpretive bridge
- 24 theorems in `Ch11.lean`
- Consistency of chapters 2 to 11 together: `Ch11.consistent`, from `Model.finite_model`.
  `Model.vision_model` shows that 11.24, 11.32–34 and 11.54 can really happen together.
- `Core.lean` and chapters 2 to 10 were not changed. In `Model.lean`, a warrior other than Arjuna now falls in the
  battle, and Arjuna is destined to be freed from the earlier moment on, not only from `now`.

Every premise of this chapter is used by some theorem. It also put `bg_7_7_highest` to use, which chapter 7 had
left idle.

Decisions 86 to 98 are accepted by the project author.

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 11.30 | "flaming mouths that fill the entire world with heat" | Two clauses: he devours all with flaming mouths; *bhāsas tavogrāḥ pratapanti*, "Your fierce rays scorch" the world, filling it with brilliance. "O Vishnu" is missing too | Followed in the paraphrase |
| 11.43 | "to You, the Teacher, are they worthy of worship" | *tvam asya pūjyaś ca gurur garīyān*, "You are worthy of its worship and its greatest teacher" | "The greatest Teacher" in the titles |
| 11.48 | "who has not received My grace" | Not there, nor in any other translator | Not used |
| 11.40 | "in the East" | *purastāt*, "in front"; all the others have it | Data only |
| 11.41 | Not a complete sentence | It is completed by 11.42 | Data only |

`data/gita.json` also has nearly all of the transliteration of 11.19 missing, and that of 11.27 repeated in 11.26. The
Devanagari in `data/verse.json` is complete.

Not flaws, but the wording matters:

| Verse | In the data | Remark |
|---|---|---|
| 11.4 | "Your eternal Self" | *ātmānam avyayam*, also "Yourself, the undecaying". Decision 93 |
| 11.32 | "will cease to exist" | *na bhaviṣyanti*, the verb that 2.12 denies of "us all". Decision 87 |
| 11.38 | "the supreme Abode" | *paraṁ dhāma*, as in 8.21 and 10.12. Decision 97 |
| 11.47 | "the power of My own Yoga" | *ātma-yogāt*. Others: "My own free will", "your concentration on the Self" |

## Chapter 11 verse by verse

"Reused" lists earlier declarations that the row's theorems use directly.

| Verse | Textual premise | Theorem or definition | Reused from Ch 2–10 | Notes |
|---|---|---|---|---|
| 11.1 | – | `bg_11_1_if_all_delusion` | `bg_3_39`<br>`bg_3_40`<br>`no_desire_no_sin` | Data, except that the theorem shows what "all delusion" would mean. Compare 18.73. See decision 92 |
| 11.2 | – | – | – | Data. Repeats 7.6 and 10.7 |
| 11.3 | – | – | – | Data. Arjuna's request |
| 11.4 | – | `showing_himself_is_not_manifesting_the_self` | `bg_2_25_unmanifest` | The request itself is data. See decision 93 |
| 11.5 | – | – | – | Data |
| 11.6 | – | `bg_11_22_hosts` | – | Data |
| 11.7 | – | `bg_11_13` | `bg_7_7_strung`<br>`bg_9_4` | Derived, with 11.13 |
| 11.8 | `bg_11_8` | `bg_11_8`<br>`HasDivineEye` | – | That Krishna grants the eye is in the docstring only |
| 11.9 | – | – | – | Data. Narrative frame |
| 11.10 | – | `bg_11_10_form` | – | Data |
| 11.11 | – | `bg_11_10_form` | – | Data |
| 11.12 | – | `bg_11_10_form` | – | Data. Simile |
| 11.13 | – | `bg_11_13` | `bg_7_7_strung`<br>`bg_9_4` | Derived. "In the body" is read as being in him |
| 11.14 | – | – | – | Data. Narrative frame |
| 11.15 | – | `bg_11_22_hosts` | – | Data |
| 11.16 | – | `bg_11_10_form` | – | Data |
| 11.17 | – | `bg_11_10_form` | – | Data |
| 11.18 | – | `bg_11_38`<br>`bg_11_18_titles` | `bg_2_12` | Derived for "eternal"; the other titles are data |
| 11.19 | – | `bg_11_10_form` | – | Data |
| 11.20 | – | `bg_11_38` | `bg_2_24_omnipresent` | Derived for the pervading. That the three worlds tremble is data: see decision 94 |
| 11.21 | – | `bg_11_22_hosts` | – | Data |
| 11.22 | – | `bg_11_22_hosts`<br>`if_all_creatures_saw_the_form` | `devotee_is_released` | Data. See decision 94 |
| 11.23 | – | `bg_11_10_form` | – | Data. Its "so am I" belongs to `bg_11_24` |
| 11.24 | `bg_11_24` | `bg_11_24` | `Peaceful`<br>`bg_2_71`<br>`bg_2_66_happiness` | An event, used as a premise. See decision 92 |
| 11.25 | – | – | – | Data. Repeats 11.24 |
| 11.26 | – | `bg_11_26_warriors` | – | Data |
| 11.27 | – | – | – | Data |
| 11.28 | – | – | – | Data. Simile |
| 11.29 | – | – | – | Data. Simile |
| 11.30 | – | – | – | Data. Second half restored from the Sanskrit in the paraphrase |
| 11.31 | – | – | – | Data. Arjuna's question |
| 11.32 | `bg_11_32` | `ceasing_to_exist_is_not_of_the_self`<br>`settled_death_leaves_the_duty` | `Ch02.bg_2_20_eternal`<br>`bg_2_33_sin`<br>`Ch02.bg_2_37_therefore_fight` | "I am Time" is not encoded; compare 10.30 and 10.33. See decisions 86, 87 and 230 |
| 11.33 | – | `bg_11_33`<br>`bg_11_33_instrument`<br>`already_killed_is_not_yet_dead`<br>`killed_by_me_is_not_by_his_self` | `bg_2_37_wins`<br>`bg_4_20`<br>`bg_2_19_not_killer` | Derived from 11.34. See decisions 86, 87 and 89 |
| 11.34 | `bg_11_34_slain`<br>`bg_11_34_conquers` | `bg_11_33`<br>`two_outcomes_from_11_34` | – | See decision 88 |
| 11.35 | – | – | – | Data. Narrative frame |
| 11.36 | – | – | – | Data |
| 11.37 | – | `bg_11_18_titles` | – | Data. "Being and non-being" as in 9.19 |
| 11.38 | – | `bg_11_38`<br>`bg_11_18_titles` | `bg_2_24_omnipresent`<br>`bg_7_6_origin`<br>`bg_7_7_strung` | Derived for the pervading and the refuge. "Supreme Abode": see decision 97 |
| 11.39 | – | `bg_11_18_titles` | – | Data |
| 11.40 | – | `bg_11_40`<br>`bg_11_40_one_self` | `bg_2_24_omnipresent`<br>`bg_2_25_unmanifest`<br>`something_is_manifest` | **"Thus You are all" is left out.** See decision 96 |
| 11.41 | – | – | – | Data. Half of a sentence |
| 11.42 | – | – | – | Data. The other half |
| 11.43 | – | `bg_11_43` | `bg_7_7_highest`<br>`bg_10_2_alone` | Derived. "No equal" only in comprehending him; Father and Teacher are data |
| 11.44 | – | – | – | Data. Apology |
| 11.45 | – | – | – | Data. Delight and fear together; see `bg_11_24` |
| 11.46 | – | – | – | Data. Arjuna's request |
| 11.47 | – | `showing_the_form_is_not_partiality`<br>`no_body_is_always_there` | `bg_9_29_impartial`<br>`bg_2_28` | "No one other than you has seen before" is not a premise. See decisions 93 to 95 |
| 11.48 | `bg_11_53` | `bg_11_48_insufficient` | `SoleDevotion` | One premise with 11.53. The clause on grace is not in the Sanskrit |
| 11.49 | – | – | – | Data. Reassurance |
| 11.50 | – | – | – | Data. Narrative frame |
| 11.51 | – | – | – | Data. The fear is over |
| 11.52 | – | – | – | Data. What the gods long for |
| 11.53 | `bg_11_53` | `arjuna_will_know_but_not_comprehend`<br>`if_all_creatures_saw_the_form` | `SoleDevotion` | See decision 91 |
| 11.54 | `bg_11_53`<br>`bg_11_54_known` | `bg_11_54`<br>`bg_11_54_seen`<br>`sole_devotion_brings_knowledge`<br>`arjuna_will_know_but_not_comprehend` | `KnowsKrishna`<br>`devotee_is_released`<br>`bg_4_35_undeluded`<br>`interp_bg_7_knowing_krishna_is_knowledge` | "Entered into" is derived from 7.23. See decision 90. "Can be seen" is proved of someone (decision 221) |
| 11.55 | – | `bg_11_55` | `devotee_is_released` | Derived from devotion alone. See decision 98 |

## Chapter 12 totals

- 16 textual premises (`Ch12.Textual`)
- 1 interpretive bridge (`Ch12.Interp`)
- 27 theorems in `Ch12.lean`
- Consistency of chapters 2 to 12 together: `Ch12.consistent`, from `Model.finite_model`. Four more models:
  `deliverance_model` (12.6–7 for one who still desires), `dear_warrior_model` (all the marks of 12.13–19 in an Arjuna who
  fights), `seeker_is_very_dear_model` (12.20 for one who still desires) and `off_the_ladder_model` (12.8–11).
- `Core.lean` and chapters 2 to 11 were not changed. In `Model.lean`, `ForGod` and `BestYogi` now hold of whoever is destined
  to be freed, and no longer only of the freed.

Every premise of this chapter is used by some theorem.

The bridge and decisions 99 to 113 are accepted by the project author.

### Bridge

| Bridge | Verse | Forward reference |
|---|---|---|
| `interp_bg_12_you_is_anyone` | 12.8–10: "you" is anyone, not only Arjuna | None. Compare `interp_2_47_universal` |

### Flaws in the English of the data

No line is missing.

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 12.17 | "nor fret" | *na dveṣṭi*, "nor *hate*", as all the others have it. With *na kāṅkṣati* it repeats 5.3 word for word | Sanskrit followed; this makes 5.3 applicable |
| 12.16 | "free from fear" | *gata-vyatha*, "free from distress". The verb is that of 2.15, "do not torment". Fear (*bhaya*) is in 12.15 | Read as not tormented |
| 12.10 | "[Identify with Brahman.]" | Commentary, and probably garbled for "Identity with Brahman" | Not used |
| 12.10 | "By undertaking works for Me as well" | *api*, "*even* by" | Followed in the reading |
| 12.1 | "[here, yoga means samadhi …]" | Commentary | Not used |
| 12.11 | "and afterwards" | *tataḥ*, here "then", answering "if" | Decision 104 |
| 12.20 | "which is indistinguishable from the virtues as stated above" | *yathoktam*, "as stated" | Read as the virtues of 12.13–19 |
| 12.18 | "attachment *to all*" | "To all" is not there | Not used |
| 12.3–4, 12.6–7, 12.13–14, 12.18–19 | Each pair is one sentence split in two. 12.6 ends in ".-" | – | Read together |

`data/gita.json` also gives the transliteration of 12.4 a second time, inside that of 12.3.

Not flaws, but the wording matters:

| Verse | In the data | Remark |
|---|---|---|
| 12.2 | "the most perfect yogis" | *yuktatama*, the word translated "the best of the yogis" in 6.47 |
| 12.2 | "with steadfast devotion" | *nitya-yukta*, "constant steadfastness" in 7.17. Decision 101 |
| 12.3 | "all-pervasive", "incomprehensible", "immovable" | The words that 2.24–25 use of the Self. Decision 99 |
| 12.5 | "the Goal, which is the Unmanifest" | *avyakta*, *akṣara* and *gati* are the words of 8.21. Decision 99 |
| 12.7 | "without delay" | *na cirāt*; 5.6 has the same, and was read "then or later". Decision 100 |
| 12.12 | "superior to practice …" | Sankaranarayan has a chain of causes from the second step on: "due to knowledge, meditation"; "from meditation arises the renunciation". The ablative allows it. Decision 105 |
| 12.16 | "has no desires" | *anapekṣa*, "expecting nothing". Two of the others have "desires" or "wants", two "expect" |
| 12.16 | "has renounced every undertaking" | *sarvārambha-parityāgī*, again in 14.25 |

## Chapter 12 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–11 | Notes |
|---|---|---|---|---|---|
| 12.1 | – | – | `the_two_groups_meet` | `brahman_brings_devotion`<br>`bg_5_19` | The question itself is data |
| 12.2 | `bg_12_2` | – | `bg_12_2_if_already_yogis` | `BestYogi`<br>`MindOnKrishna`<br>`yogi_is_released` | 6.47 without the condition of having yoga. See decision 101 |
| 12.3 | `bg_12_4` | – | `UnmanifestMeditator`<br>`bg_12_3`<br>`bg_12_3_marks` | `bg_2_23`<br>`bg_2_24_omnipresent`<br>`bg_2_25_unmanifest` | "Indefinable" and "incomprehensible" are data. See decision 99 |
| 12.4 | `bg_12_4` | – | `bg_12_4` | `SeesSameness`<br>`DoesGoodToAll`<br>`Ch05.bg_5_19` | "Me *alone*" is not encoded. See decision 99 |
| 12.5 | `bg_12_5` | – | `desire_bars_the_unmanifest` | `AtHighestGoal`<br>`bg_3_41` | Difficulty is not encoded. See decision 102 |
| 12.6 | `bg_12_7` | – | `AbsorbedInKrishna` | `OffersAll`<br>`SoleDevotion`<br>`MindOnKrishna` | "Accepted Me as the supreme" is not encoded |
| 12.7 | `bg_12_7` | – | `bg_12_7`<br>`bg_12_7_if_without_rebirth`<br>`delivering_is_not_partiality`<br>`the_deliverer_is_not_an_agent` | `bg_7_23_devotees`<br>`no_return_is_release`<br>`bg_9_29_impartial`<br>`bg_4_13_non_agent` | "Without delay" is not encoded. See decision 100 |
| 12.8 | `bg_12_8` | `interp_bg_12_you_is_anyone` | `Ladder`<br>`ladder`<br>`bg_12_8`<br>`dwelling_in_me_is_not_9_5` | `AbidesInKrishna`<br>`bg_8_5`<br>`bg_9_5_dwell` | See decisions 103 and 106 |
| 12.9 | – | – | `bg_12_9` | `Practices`<br>`bg_8_8`<br>`interp_bg_4_attaining_releases` | Advice, not a promise. "Unable" is not encoded. See decisions 103 and 221 |
| 12.10 | `bg_12_10` | `interp_bg_12_you_is_anyone` | `bg_12_10` | `OffersAll`<br>`Ch09.bg_9_28` | "Perfection" has its own word. See decision 107 |
| 12.11 | – | – | `RenouncesResults`<br>`bg_12_12` | `MindControlled` | "Resort to the Yoga for Me" is left out. See decision 104 |
| 12.12 | `bg_12_12_knowledge`<br>`bg_12_12_meditation`<br>`bg_12_12_renunciation`<br>`bg_12_12_peace` | – | `bg_12_12`<br>`Outranks`<br>`bg_12_12_ranking`<br>`renouncing_results_brings_knowledge_if`<br>`the_knowledge_of_12_12_is_not_ranked_by_persons` | `bg_2_66_peace`<br>`bg_4_38`<br>`Ch07.bg_7_17`<br>`yogi_is_released` | See decisions 104 and 105 |
| 12.13 | `bg_12_14` | – | `FriendOfAll`<br>`hating_none_he_fights` | `MeAndMine`<br>`Proud`<br>`refusal_is_desire` | See decisions 108 and 110 |
| 12.14 | `bg_12_14` | – | `bg_12_14` | `DearToKrishna`<br>`bg_6_8` | See decision 108 |
| 12.15 | `bg_12_15` | – | `Untroubled`<br>`very_dear_is_not_partiality` | `Fearful`<br>`Perturbed` | The only one without devotion. See decision 109 |
| 12.16 | `bg_12_16` | – | `Detached`<br>`undertakings_renounced_he_fights`<br>`renouncing_undertakings_is_not_inaction` | `Tormented`<br>`refusal_is_desire`<br>`bg_3_5` | See decision 111 |
| 12.17 | `bg_12_17` | – | `BeyondGoodAndBad`<br>`bg_12_17` | `ConstantRenouncer`<br>`constant_renouncer_is_released` | "Fret" read as "hate". See decision 108 |
| 12.18 | `bg_12_19` | – | `SameToAll` | `SeesSameness`<br>`Tormented` | "Friend and foe" as in 6.9 |
| 12.19 | `bg_12_19` | – | `bg_12_19`<br>`homeless_is_not_without_a_kingdom` | `steady_is_released`<br>`Ch11.bg_11_33` | See decision 112 |
| 12.20 | `bg_12_20` | – | `the_marks_are_not_required`<br>`very_dear_is_not_partiality` | `Faithful`<br>`bg_9_29_impartial` | See decisions 109 and 113 |

## Chapter 13 totals

- 22 textual premises (`Ch13.Textual`)
- 1 interpretive bridge (`Ch13.Interp`), a forward reference
- 30 theorems in `Ch13.lean`
- Consistency of chapters 2 to 13 together: `Ch13.consistent`, from `Model.finite_model`. Four more models:
  `one_knower_model` and `two_knowers_model` (13.2–3 fit one Self and fit many), `field_knower_model` (13.8–12, 13.22 and 13.30
  together, in an Arjuna who fights) and `hearer_model` (13.26 for one who still desires).
- `Core.lean` and chapters 2 to 12 were not changed. `FieldVocab`, reserved in `Core.lean`, is used for the first time.

Every premise of this chapter is used by some theorem.

The bridge and decisions 115 to 127 are accepted by the project author, who also decided that one Self or many stays open (decision 114).

### Forward references

| Bridge | Verse | Check at |
|---|---|---|
| `interp_bg_13_immortality_releases` | 13.13, 13.26: the immortality promised is release | 14.20, "free from birth, death … experiences Immortality". **Confirmed for those beyond the qualities** (`Ch14.bg_14_20`), not in general (`Model.immortality_model`). What is missing: that this is the only way to immortality (`Ch14.immortality_releases_if_only_so`) |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 13.1 | No translation by Gambirananda; many editions omit the verse | – | Data |
| 13.32 | "without beginning and without *end*" | *nirguṇatvāt*, "being without *qualities*", as all the others have it | Noted; the reason is not encoded |
| 13.33 | "present everywhere in *bodies*" | *dehe*, singular: "in *the body*". The plural sounds more like one Self in all | Not used as evidence for one Self |
| 13.28–29 | "existing *truly* in all beings", "by *truly* seeing God" | *samam*, "*alike*" (Sivananda has "truly" too) | Sanskrit followed (`SeesLordAlike`) |
| 13.22 | "*Contact* with the qualities" | *guṇa-saṅga*. Three of the others have "attachment", and *saṅga* is "attachment" in 2.62 | Read as attachment (decision 119) |
| 13.18 | "the Known" | *jñāna-gamya*, "to be reached by knowledge" | Data |
| 13.31 | "their manifestation" | *vistāra*, "expansion" | Noted |
| 13.6–7, 13.8–12 | One sentence each, split up | – | Read together |

Not flaws, but the wording matters:

| Verse | In the data | Remark |
|---|---|---|
| 13.3 | "the 'Knower of the field' in all the fields" | Singular, but no verse says that a field has only one knower (decision 114) |
| 13.13 | "The supreme Brahman is without any beginning" | *anādimatparam* can also be divided "beginningless, having Me as the highest" (Adidevananda). The schools differ |
| 13.34 | "the entire field" | One sun, but also *one* field |
| 13.23 | "the supreme Person in this body" | Adidevananda takes this to be the individual self |

## Chapter 13 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–12 | Notes |
|---|---|---|---|---|---|
| 13.1 | – | – | – | – | Data. Not translated by Gambirananda |
| 13.2 | `bg_13_2_field`<br>`bg_13_2_knower` | – | `bg_13_2` | `bg_2_28`<br>`bg_2_18_self` | See decision 114 |
| 13.3 | `bg_13_3`<br>`bg_13_3_knowledge` | – | `bg_13_3_one_self`<br>`two_knowers_if_many`<br>`bg_13_3_exactly_what_is_missing` | `HasKnowledge` | See decisions 114 and 116 |
| 13.4 | – | – | – | – | Data. Announces the topics |
| 13.5 | – | – | – | – | Data. Appeals to the seers and the Vedas |
| 13.6 | `bg_13_7` | – | `Constituent`<br>`all_below_the_self_is_the_field` | `Ch03.bg_3_42` |  |
| 13.7 | `bg_13_7` | – | `Modification`<br>`bg_13_20` | – | Happiness and sorrow belong to the field |
| 13.8 | `bg_13_12` | – | `MarksOfKnowledge`<br>`harming_none_he_fights` | `SensesControlled`<br>`HasTrait`<br>`refusal_is_desire` | See decision 118 |
| 13.9 | `bg_13_12` | – | `MarksOfKnowledge` | `Dispassionate`<br>`Proud` |  |
| 13.10 | `bg_13_12` | – | `MarksOfKnowledge` | `AttachedTo`<br>`EvenIn` | "Fondness for sons, wives, homes" is a name only |
| 13.11 | `bg_13_12` | – | `MarksOfKnowledge` | `SoleDevotion` |  |
| 13.12 | `bg_13_12` | – | `bg_13_12_released`<br>`if_the_rest_were_ignorance` | `bg_2_61`<br>`Ch07.bg_7_17`<br>`Ch05.bg_5_16` | "Ignorance is what is other" is not encoded. See decision 117 |
| 13.13 | `bg_13_13` | `interp_bg_13_immortality_releases` | `bg_13_13`<br>`beginningless_is_not_unreal` | `bg_2_16_unreal` | "Neither being nor non-being" is data. See decisions 115 and 120 |
| 13.14 | – | – | `the_marks_of_the_knowable` | `bg_2_24_omnipresent` | Only the pervading; the rest is data |
| 13.15 | – | – | – | – | Data. Paradoxes |
| 13.16 | – | – | `the_marks_of_the_knowable` | `bg_2_24_omnipresent` | Only "outside and inside". "Incomprehensible" is data |
| 13.17 | – | – | `the_marks_of_the_knowable`<br>`bg_13_17_one_self` | `Ch10.bg_10_20` | See decisions 114 and 120 |
| 13.18 | – | – | – | – | Data. The Light of lights |
| 13.19 | – | – | `bg_13_19` | `Ch07.knower_is_released`<br>`bg_7_23_devotees` | Proved |
| 13.20 | `bg_13_20_born` | – | `bg_13_20` | `Ch02.bg_2_20` | That Nature is without beginning is not encoded |
| 13.21 | – | – | `bg_13_20` | `bg_7_6_source` | See decision 119 |
| 13.22 | `bg_13_22_experiences`<br>`bg_13_22_cause` | – | `bg_13_22`<br>`experiencing_is_not_attachment`<br>`attachment_is_not_a_taint_of_the_self` | `Returns`<br>`no_return_is_release` | See decision 119 |
| 13.23 | – | – | `bg_13_23`<br>`bg_13_23_titles` | `bg_9_4`<br>`bg_9_5_sustain` | Proved of Krishna. See decision 121 |
| 13.24 | `bg_13_24` | – | `bg_13_24` | `Returns`<br>`desire_excludes_release` | See decision 122 |
| 13.25 | `bg_13_25_meditation`<br>`bg_13_25_sankhya`<br>`bg_13_25_karma` | – | `bg_13_25` | `SeesSelf`<br>`Practices`<br>`FollowsSankhya`<br>`KarmaYoga` | "Some … others": someone has (decisions 123, 221 and 232) |
| 13.26 | `bg_13_26` | `interp_bg_13_immortality_releases` | `bg_13_26` | – | See decisions 115 and 123 |
| 13.27 | – | – | `bg_13_27` | `nothing_comes_to_be` | Follows from 13.3. That things come from the combination is not encoded |
| 13.28 | – | – | `bg_13_28` | `bg_2_24_omnipresent`<br>`bg_2_18_self`<br>`bg_2_18_bodies` | "He sees indeed": what he sees is proved to be so |
| 13.29 | `bg_13_29_injury`<br>`bg_13_29_goal` | – | `bg_13_29`<br>`injuring_is_not_destroying` | `AtHighestGoal`<br>`bg_2_19` | See decision 124 |
| 13.30 | `bg_13_32_acts` | – | `bg_13_30`<br>`the_self_as_non_agent_excuses_no_one` | `bg_3_5_gunas`<br>`Ch05.sin_binds` | See decision 125 |
| 13.31 | `bg_13_31` | – | `bg_13_31` | `InBrahman`<br>`in_brahman_is_released` | See decision 126 |
| 13.32 | `bg_13_32_acts`<br>`bg_13_32_tainted` | – | `attachment_is_not_a_taint_of_the_self` | – | See decision 125 |
| 13.33 | `bg_13_32_tainted` | – | `attachment_is_not_a_taint_of_the_self` | – | The simile of space is not encoded |
| 13.34 | `bg_13_34` | – | `bg_13_34` | – | See decision 114 |
| 13.35 | `bg_13_35_distinct` | – | `bg_13_35`<br>`bg_13_2` | `bg_5_16`<br>`knowledge_ends_desire` | "Annihilation of the Matrix" not encoded. See decision 116 |

## Chapter 14 totals

- 23 textual premises (`Ch14.Textual`)
- 1 interpretive bridge (`Ch14.Interp`)
- 31 theorems in `Ch14.lean`
- Consistency of chapters 2 to 14 together: `Ch14.consistent`, from `Model.finite_model`. Three more models:
  `death_in_each_quality_model` (14.14–15 for someone who really dies in sattva, in rajas or in tamas, bound and unreleased),
  `beyond_the_qualities_model` (all the marks of 14.22–25 in an Arjuna who fights, whichever quality predominates) and
  `immortality_model` (14.20 does not make the bridge of chapter 13 superfluous).
- `Core.lean` and chapters 2 to 13 were not changed. `Model.lean` was: which quality predominates used to be fixed by who is lost. Now it
  is a choice of its own (`mood`), and the lost desire only under rajas, so that people can die in sattva or in tamas.

Every premise of this chapter is used by some theorem.

The bridge and decisions 128 to 141 are accepted by the project author.

### Bridge

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_14_binding_is_attachment` | Whoever is bound by a quality (14.5–9) is attached to the qualities in the sense of 13.22 | – |

### What this chapter does for earlier ones

| Earlier | Verse | Result |
|---|---|---|
| `interp_bg_3_sattva_excludes_rajas` | 14.10 | Proved (`sattva_excludes_rajas`) |
| the exception in `bg_8_19` | 14.2 | Confirmed (`bg_14_2_confirms_8_19`) |
| `interp_bg_13_immortality_releases` | 14.20 | Confirmed for those beyond the qualities; still needed for 13.13 and 13.26 |
| `interp_bg_7_crossing_ends_delusion` | 14.20–25 | Supported; still needed |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 14.5 | The qualities "*are the immutable embodiments belonging to* the body" | *nibadhnanti dehe dehinam avyayam*, "*bind the immutable embodied one in* the body", as all the others have it | Sanskrit followed (`Binds`) |
| 14.25 | "gone beyond *dualities*" | *guṇātīta*, "beyond the *qualities*", the very word Arjuna asked about in 14.21. Sivananda's text in the data has the same slip | Sanskrit followed (`BeyondGunas`) |
| 14.2 | "*identity* with Me" | *sādharmya*, "having the same nature, or attributes" | Decision 136 |
| 14.27 | "the Abode of Brahman—the indestructible, immutable, eternal, Dharma, and absolute Bliss" | Genitives: the abode of Brahman, *of* the eternal Dharma and *of* absolute bliss | Data, in the Sanskrit order |
| 14.3–4 | "the great *sustainer*" | *mahad brahma*, "the great *Brahman*" | Read as Nature (decision 137) |
| 14.12 | "*restlessness*"; "agitation" | *pravṛtti*, "*activity*", the word of 14.22; *aśama*, "restlessness" | Sanskrit followed (`Sign`) |
| 14.13 | "*non-discrimination*"; "without exception" | *aprakāśa*, "absence of *light*", the opposite of 14.11; only *eva*, "indeed" | Sanskrit followed |
| 14.14 | "*exclusively* predominant" | *pravṛddha*, "grown strong" | "Exclusively" not used |
| 14.15 | "the *stupid species*" | *mūḍha-yoni*, "wombs of the *deluded*", the root of "delusion" in 14.13 | Sanskrit followed (`Company`) |
| 14.24 | "*iron*" | *aśman*, "*stone*" | Sanskrit followed (`SameToGold`) |
| 14.19 | "the *witness*" | *draṣṭṛ*, "the *seer*"; the Witness of 13.23 is another word | Noted |
| 14.6 | An untranslated word, *nirmala*, and a bracketed gloss | "Because of its purity, luminous and harmless" | The gloss is commentary |

Not flaws, but the Sanskrit allows two readings:

| Verse | In the data | Also possible |
|---|---|---|
| 14.7 | rajas "born of" hankering and attachment | the *source* of them |
| 14.20 | the qualities "which are the origin of the body" | which *arise in* the body (Adidevananda) |

## Chapter 14 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–13 | Notes |
|---|---|---|---|---|---|
| 14.1 | – | – | – | – | Data. Announces the topic |
| 14.2 | `bg_14_2_pain` | – | `bg_14_2`<br>`bg_14_2_confirms_8_19`<br>`bg_14_2_one_self` | `bg_7_19`<br>`Ch08.bg_8_16`<br>`bg_7_23_devotees` | See decision 136 |
| 14.3 | – | – | `bg_14_4` | `bg_7_6_source`<br>`Ch10.bg_10_20` | Proved. See decision 137 |
| 14.4 | – | – | `bg_14_4` | `bg_4_13_non_agent`<br>`nothing_comes_to_be` | Proved. See decision 137 |
| 14.5 | `bg_14_5` | `interp_bg_14_binding_is_attachment` | `bg_14_5`<br>`bondage_is_not_a_taint_of_the_self` | `bg_13_20_born`<br>`bg_13_32_tainted` | See decisions 128 and 133 |
| 14.6 | `bg_14_6` | – | `bg_14_6`<br>`clinging_is_not_desire` | `bg_3_37_rajas`<br>`no_desire_no_sin` | See decision 135 |
| 14.7 | `bg_14_7` | – | `bg_14_7` | `ClingsToAct`<br>`interp_bg_3_clinging_binds`<br>`yogi_is_released` | "Of the nature of passion, born of hankering" not encoded. See decision 218 |
| 14.8 | `bg_14_8` | – | `bg_14_8` | `bg_5_15_covered`<br>`bg_3_40` | That it deludes is proved. "Born of ignorance" not encoded |
| 14.9 | `bg_14_9` | – | `bg_14_6`<br>`bg_14_7`<br>`bg_14_8` | `Predominates` | "Obscuring knowledge" is proved. See decision 132 |
| 14.10 | `bg_14_10` | – | `sattva_excludes_rajas` | `Predominates` | Proves a bridge of chapter 3 |
| 14.11 | `bg_14_11` | – | `bg_14_11` | – | See decision 134 |
| 14.12 | `bg_14_12` | – | `Sign`<br>`qualityOf` | – | See decision 134 |
| 14.13 | `bg_14_13` | – | `Sign`<br>`qualityOf` | – | See decision 134 |
| 14.14 | `bg_14_14` | – | `bg_14_14` | `no_return_is_release` | See decisions 130 and 132 |
| 14.15 | `bg_14_15_rajas`<br>`bg_14_15_tamas` | – | `bg_14_15`<br>`death_in_rajas_needs_an_exception` | `NewBodyAt`<br>`released_do_not_return` | See decisions 130 and 132 |
| 14.16 | `bg_14_16`<br>`bg_14_17_tamas` | – | `bg_14_16` | `bg_3_37_rajas`<br>`desire_excludes_release` | "The result of good work is pure and sattvic" not encoded |
| 14.17 | `bg_14_17_sattva`<br>`bg_14_17_tamas` | – | `the_light_of_sattva_is_not_Knowledge`<br>`not_all_delusion_is_of_tamas` | `Ignorant`<br>`knowledge_ends_desire` | See decision 134 |
| 14.18 | `bg_14_18` | – | `levelOf`<br>`bg_14_14`<br>`bg_14_15`<br>`going_down_is_not_the_deplorable_end` | `bg_9_31_devotee` | See decision 130 |
| 14.19 | `bg_14_19` | – | `SeesBeyond`<br>`bg_14_19` | `KnowsGunas`<br>`Ch13.bg_13_30`<br>`interp_bg_4_attaining_releases` | See decision 139 |
| 14.20 | `bg_14_20_free`<br>`bg_14_20_sorrow`<br>`bg_14_20_immortal` | `interp_bg_14_binding_is_attachment` | `bg_14_20`<br>`release_is_transcending`<br>`immortality_releases_if_only_so` | `Immortal`<br>`Ch13.bg_13_22` | Old age not encoded. See decisions 128, 129 and 140 |
| 14.21 | – | – | – | – | Data. Arjuna's question |
| 14.22 | `bg_14_25` | – | `MarksOfBeyond`<br>`bg_14_22`<br>`delusion_appearing_is_not_being_deluded` | `bg_3_5`<br>`bg_3_5_gunas` | See decision 134 |
| 14.23 | `bg_14_25` | – | `MarksOfBeyond`<br>`sitting_unmoved_is_not_inaction` | `KnowsGunas` | See decision 138 |
| 14.24 | `bg_14_25` | – | `MarksOfBeyond` | `EvenIn`<br>`SteadfastInSelf`<br>`HasTrait` | "Wise" (*dhīra*) not encoded |
| 14.25 | `bg_14_25` | – | `bg_14_25`<br>`beyond_the_qualities_he_fights` | `SeesSameness`<br>`HasTrait`<br>`bg_5_19` | See decision 138 |
| 14.26 | `bg_14_26` | – | `bg_14_26`<br>`if_devotion_transcended_at_once` | `SoleDevotion`<br>`bg_7_23_devotees` | See decision 131 |
| 14.27 | – | – | `bg_14_27_abode_of` | – | Data. See decision 131 |

## Chapter 15 totals

- 21 textual premises (`Ch15.Textual`)
- 1 interpretive bridge (`Ch15.Interp`)
- 31 theorems in `Ch15.lean`
- Consistency of chapters 2 to 15 together: `Ch15.consistent`, from `Model.finite_model`. Two more models: `prepared_arjuna_model` (15.5–20
  for an Arjuna who once died of unprepared self, taking his senses along, and who now understands the teaching and fights) and
  `goal_link_is_an_assumption` (without the bridge, reaching the highest Goal and attaining Krishna can come apart in time, in either direction).
- `Core.lean` and chapters 2 to 14 were not changed. `Model.lean` was: who has attained Krishna (`arrived`) and who is at the highest Goal
  (`atGoal`) used to be one thing there. Now they are two, so that the bridge can be shown to be an assumption.

No theorem in chapters 15 to 17 uses these 4 premises yet: `bg_15_1`, `bg_15_4`, `bg_15_9`, `bg_15_15_vedas`.

The bridge and decision 145 were decided by the project author; decisions 146 to 159 are accepted by the project author.

### Bridge

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_15_goal_is_attaining_krishna` | To be at the highest Goal and to have attained Krishna are the same (15.6, 8.21) | – (compare 18.55–56, 18.62) |

### What this chapter does for earlier ones

| Earlier | Verse | Result |
|---|---|---|
| `interp_bg_7_knowing_krishna_is_knowledge` | 15.19 | Supported, not discharged. Two links are missing (`knowing_krishna_is_knowledge_if`) |
| `interp_bg_4_attaining_releases`, `interp_bg_6_highest_goal_releases` | 15.6 | Equivalent, given the bridge of this chapter; one of them is still needed within a life (`one_release_bridge_suffices`) |
| decisions 58, 78, 97, 99 | 15.6 | Settled: the highest Goal is attaining Krishna (decision 145) |
| `bg_7_5` | 15.7 | Used for the first time (`bg_15_7`) |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 15.6 | "*to* which they do not return" | *yad gatvā na nivartante*, "*having gone* to which, they do not return". The English has them not come back *to* the abode; the verse, not come back *from* it | Sanskrit followed (`bg_8_21`) |
| 15.8 | "When the master *leaves* it and even when he *assumes* a body, he departs" | "Whatever body he *obtains*, and whatever he *departs from*, he goes taking these along". Order reversed, and he departs on assuming a body | Sanskrit followed (decision 150) |
| 15.16 | "the one *existing as Maya*" | *kūṭastha*, "the *unchanging*", the word of 6.8 and 12.3. "Maya" is Shankara's explanation | Not encoded (decision 147) |
| 15.16 | "two kinds of *people*"; "all *things*" | *puruṣau*, two "*Persons*", the word of 15.17–18; *bhūtāni*, "all *beings*" | Sanskrit followed (`Purusha`) |
| 15.4 | "must be sought"; 15.3 is left a fragment | One sentence: "*having cut* this tree … *then* that state is to be sought". An ought | Encoded as an ought (decision 152) |
| 15.20 | "*fulfills* their duties" | *kṛta-kṛtya*, "one who has *done* what was to be done" | Sanskrit followed (decision 148) |
| 15.5 | "*non-discrimination*"; "the evil of *association*"; "devoted to *spirituality*"; "the *wise* ones" | *moha*, "*delusion*"; *saṅga*, "*attachment*"; *adhyātma-nitya*, "constant in the *Self*"; *amūḍhāḥ*, "the *undeluded*" | Sanskrit followed (`MarksOfUndeluded`) |
| 15.7 | "*becoming* the *eternal* individual soul" | "Eternal" can go with "part": "an *eternal part* of Mine, having become the individual soul" (Adidevananda, Sivananda) | Eternity is proved, not assumed |
| 15.10 | "*diversely* deluded" | *vimūḍha*, "deluded" | "Diversely" not used |
| 15.11 | "who *lack self-control*"; "within *themselves*" | *akṛtātman*, "of *unprepared* self"; *ātmani*, "in the *self*" | A word of its own (`Unprepared`) |
| 15.3 | "*continuance*" | *sampratiṣṭhā*, "*foundation*" | Data, corrected |
| 15.4 | "*eternal Manifestation*" | *pravṛttiḥ purāṇī*, "the *ancient going forth*" | Noted |
| 15.17 | "*transcendental* Self" | *paramātman*, "*supreme* Self", as in 13.23 | Noted |

Slips of the other translators: in 15.4 Adidevananda has "one *should* seek refuge" and Sankaranarayan makes it a result, for *prapadye*, "*I* take refuge";
in 15.16 Sankaranarayan has "the one that *speaks*" for the unchanging; in 15.15 Purohit and Sankaranarayan have "discrimination" and "discernment" for
*apohana*, "loss".

## Chapter 15 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–14 | Notes |
|---|---|---|---|---|---|
| 15.1 | `bg_15_1` | – | `bg_15_1_tree` | – | The tree is data |
| 15.2 | – | – | `bg_15_1_tree` | – | Data. The bracketed note is commentary |
| 15.3 | `bg_15_4` | – | `bg_15_1_tree` | `AttachedTo` | The tree is data; the sword is detachment. See decision 152 |
| 15.4 | `bg_15_4`<br>`bg_15_4_refuge` | – | `bg_15_4` | `TakesRefuge`<br>`Ch09.bg_9_32`<br>`bg_8_21` | See decisions 145, 146 and 152 |
| 15.5 | `bg_15_5` | – | `MarksOfUndeluded`<br>`bg_15_5` | `AtHighestGoal`<br>`HasMark`<br>`no_desire_no_sin` | See decision 146 |
| 15.6 | – | `interp_bg_15_goal_is_attaining_krishna` | `bg_15_6`<br>`all_paths_have_one_end`<br>`one_release_bridge_suffices` | `bg_8_21`<br>`no_return_is_release` | No return is proved. Lights: data. See decisions 145 and 146 |
| 15.7 | `bg_15_7` | – | `bg_15_7`<br>`a_part_is_not_a_fragment`<br>`bg_15_7_one_or_many` | `bg_7_5`<br>`bg_2_24_omnipresent`<br>`Ch02.bg_2_20_eternal` | See decision 149 |
| 15.8 | `bg_15_8` | – | `bg_15_8`<br>`bg_15_8_last_thought`<br>`departing_is_not_moving_away` | `NewBodyAt`<br>`bg_2_22`<br>`Ch08.bg_8_6` | See decision 150. The wind and the scents: a simile |
| 15.9 | `bg_15_9` | – | `experiencing_is_not_desiring` | `desire_excludes_release` | See decision 153 |
| 15.10 | `bg_15_10_deluded`<br>`bg_15_10_eye` | – | `bg_15_10`<br>`in_association_with_the_qualities` | `KnowsField`<br>`Ch13.bg_13_35`<br>`bg_13_22_experiences`<br>`Ch14.bg_14_5` | See decision 154 |
| 15.11 | `bg_15_11_yogis`<br>`bg_15_11_unprepared` | – | `striving_is_not_enough`<br>`the_unprepared_striver_arrives` | `Strives`<br>`Disciplined`<br>`bg_6_45` | See decision 154 |
| 15.12 | – | – | `bg_15_12_lights` | – | Data |
| 15.13 | – | – | `bg_15_13` | `bg_9_5_sustain`<br>`Ch10.bg_10_42`<br>`Ch09.bg_9_4` | Proved. Soma: data |
| 15.14 | – | – | `bg_15_13` | `bg_4_13_non_agent` | That digesting is no real agency is proved; the rest is data |
| 15.15 | `bg_15_15`<br>`bg_15_15_vedas` | – | `bg_15_15`<br>`bg_15_15_loss`<br>`coming_from_krishna_is_not_being_assigned` | `bg_13_3`<br>`bg_2_63_memory`<br>`Ch05.bg_5_14`<br>`bg_9_29_impartial` | See decision 155. "To be known through the Vedas" is data |
| 15.16 | `bg_15_16` | – | `Purusha`<br>`no_self_is_mutable_if_mutable_is_perishable`<br>`the_immutable_is_not_that_of_12_3` | `bg_2_25_unmanifest`<br>`Ch12.bg_12_3` | See decision 147 |
| 15.17 | `bg_15_17_krishna`<br>`bg_15_17_other` | – | `bg_15_18`<br>`bg_15_17_many_selves`<br>`bg_15_17_one_self` | `bg_9_5_sustain` | See decisions 147 and 156 |
| 15.18 | `bg_15_18_mutable`<br>`bg_15_18_immutable` | – | `bg_15_18` | `bg_7_7_highest`<br>`Ch02.bg_2_18_self` | "Well known in the world and the Veda" is data |
| 15.19 | `bg_15_19_all`<br>`bg_15_19_adores` | – | `bg_15_19`<br>`knowing_krishna_is_knowledge_if`<br>`knowing_krishna_is_knowing_all_if`<br>`all_knowing_is_not_comprehending` | `bg_7_13`<br>`bg_7_2`<br>`devotee_is_released`<br>`Ch10.bg_10_2_alone` | See decisions 151 and 157 |
| 15.20 | `bg_15_20` | – | `bg_15_20`<br>`understanding_does_not_excuse_arjuna` | `NeedsToDo`<br>`Enlightened`<br>`bg_3_25` | See decision 148 |

## Chapter 16 totals

- 24 textual premises (`Ch16.Textual`)
- 1 interpretive bridge (`Ch16.Interp`)
- 24 theorems in `Ch16.lean`
- Consistency of chapters 2 to 16 together: `Ch16.consistent`, from `Model.finite_model`. Four more models: `demoniac_later_freed_model` and
  `lost_forever_model` (16.19–20 leave the question open), `divine_warrior_model` (all the divine qualities in an Arjuna who fights as scripture enjoins), and
  `scripture_silent_model` (the chapter does not say that scripture enjoins the battle).
- `Core.lean` and chapters 2 to 15 were not changed. `Model.lean` was: who has turned to Krishna (`turned`) is now a choice of its own. Before, whoever was ever an evildoer
  there was never freed, so the model could not show that the demoniac may turn.

No theorem in chapters 16 to 17 uses these 4 premises: `bg_16_4`, `bg_16_5`, `bg_16_5_demoniac`, `bg_16_7_knows`. Chapter 1 put `bg_16_21_ought` to use.

Decision 160 was decided by the project author; the bridge and decisions 161 to 171 are accepted by the project author.

### Bridge

| Bridge | Assumes | Possibly discharged by |
|---|---|---|
| `interp_bg_16_demoniac_is_evildoer` | The demoniac of this chapter are the evildoers of 7.15, who have "resorted to the demoniac disposition" | – |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 16.19 | "cast *forever*"; "in the *worlds*"; "*classes*"; "*evil-doers*" | *ajasram*, "*unceasingly*"; *saṁsāreṣu*, "in the *cycles of birth*"; *yoniṣu*, "*wombs*"; *aśubhān*, "*inauspicious*" | Sanskrit followed (decision 160) |
| 16.20 | "the *souls*, without *ever* reaching Me" | *mūḍhāḥ*, "the *deluded*"; *mām aprāpyaiva*, "not having reached Me at all" | Sanskrit followed (decision 160) |
| 16.5 | "*is* Liberation"; "an *inevitable* bondage" | *vimokṣāya*, "*for* liberation"; *nibandhāya*, "*for* bondage" | Sanskrit followed (decision 162) |
| 16.3–5 | "*destined* to have" | *abhijāta*, "*born* to" | Sanskrit followed (`BornTo`) |
| 16.21 | "destroys the *soul*" | *nāśanam ātmanaḥ*, "*ruinous to oneself*" | Read of the person (decision 165) |
| 16.9 | "*depraved character*"; "*wax strong*" | *naṣṭātman*, "of *lost self*"; *prabhavanti*, "*come forth*", as *enemies* of the world | Sanskrit followed (decision 165) |
| 16.10 | "bad *adjectives*" | *asad-grāhān*, "false *notions*" | Sanskrit followed (`HoldsFalseNotions`) |
| 16.4 | "pride, haughtiness, self-conceit": seven items | *darpa*, *abhimāna*: six items | Six (`DemoniacQuality`) |
| 16.2 | "control of the inner self" | *śānti*, "*peace*" | `Peaceful` |
| 16.18 | "*envious* by nature" | *abhyasūyakāḥ*, "*malicious, fault-finding*", as in 3.32 | `FaultFinder` |
| 16.15 | "lack of discernment in *diverse ways*" | *ajñāna*, "*ignorance*"; "diverse" belongs to 16.16 | `Ignorant` |
| 16.8 | "*unreal*" | *asatya*, "without *truth*" | Data, corrected |
| 16.14 | "*firmly established*" | *siddha*, "*successful, perfect*" | Data, corrected |

In `data/verse.json`, 16.15 also contains the text of 16.16.

## Chapter 16 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–15 | Notes |
|---|---|---|---|---|---|
| 16.1 | `bg_16_3` | – | `DivineQuality`<br>`ShowsDivine` | `Fearful`<br>`SensesControlled`<br>`HasMark` | See decision 163 |
| 16.2 | `bg_16_3` | – | `ShowsDivine`<br>`with_the_divine_qualities_he_fights` | `Angry`<br>`Peaceful`<br>`HasTrait`<br>`refusal_is_desire` | Non-injury does not forbid the battle |
| 16.3 | `bg_16_3` | – | `ShowsDivine` | `HasTrait` | See decision 163 |
| 16.4 | `bg_16_4` | – | `DemoniacQuality`<br>`ShowsDemoniac`<br>`the_demoniac_show_16_4` | `HasMark`<br>`Angry`<br>`Ignorant` | See decision 163 |
| 16.5 | `bg_16_5`<br>`bg_16_5_demoniac`<br>`bg_16_5_arjuna` | – | `bg_16_5_arjuna_need_not_grieve`<br>`bg_16_5_bondage`<br>`if_the_divine_nature_were_liberation` | `arjuna_will_be_released`<br>`desire_excludes_release` | See decisions 162 and 221 |
| 16.6 | – | – | `Nature`<br>`if_birth_settled_the_end` | `bg_9_32` | Data. See decision 161 |
| 16.7 | `bg_16_7_knows`<br>`bg_16_7_lacks` | `interp_bg_16_demoniac_is_evildoer` | `bg_16_7` | `Ch07.bg_7_15` | See decision 164 |
| 16.8 | – | – | `bg_16_8_what_they_deny`<br>`what_the_demoniac_say` | `bg_9_5_sustain`<br>`bg_7_6_origin`<br>`bg_7_7_highest` | What they say is data; that the poem holds the reverse is proved |
| 16.9 | – | – | `bg_16_9` | `bg_3_32`<br>`Ch02.bg_2_18_self` | Proved. See decision 165. The rest is data |
| 16.10 | `bg_16_10_desire`<br>`bg_16_10_notions` | – | `bg_16_5_bondage` | `Desires`<br>`HasMark` | "Impure resolves" not encoded |
| 16.11 | – | – | – | – | Data |
| 16.12 | – | – | – | – | Data. Desire and anger are in 16.10 and 16.18 |
| 16.13 | – | – | `what_the_demoniac_say` | – | Data |
| 16.14 | – | – | `what_the_demoniac_say` | – | Data |
| 16.15 | `bg_16_15` | – | `the_demoniac_show_16_4` | `Ignorant` | The speech is data |
| 16.16 | `bg_16_16_engrossed`<br>`bg_16_16_hell` | – | `bg_16_16`<br>`bg_16_19` | `DelightsInEnjoyment`<br>`bg_2_44` | See decision 166. See decision 215 |
| 16.17 | – | – | – | – | Data. *Avidhi-pūrvakam* is the word of 9.23, but is not identified with `WorshipsWrongly` |
| 16.18 | `bg_16_18_resort`<br>`bg_16_18_hate` | – | `bg_16_18` | `FaultFinder`<br>`bg_13_3`<br>`bg_9_29_impartial` | See decision 167 |
| 16.19 | `bg_16_19` | – | `bg_16_19`<br>`casting_is_not_hating`<br>`if_lost_forever`<br>`if_one_turns` | `NewBodyAt`<br>`bg_4_13_non_agent`<br>`Ch05.bg_5_14` | See decisions 160 and 168 |
| 16.20 | `bg_16_20` | `interp_bg_16_demoniac_is_evildoer` | `bg_16_20`<br>`bg_16_20_not_reaching` | `Deluded`<br>`AttainsKrishna` | See decision 160 |
| 16.21 | `bg_16_21_gate`<br>`bg_16_21_greed`<br>`bg_16_21_ought` | – | `Gate`<br>`GateOpen`<br>`bg_16_21`<br>`an_open_gate_is_not_yet_hell` | `bg_2_62_anger`<br>`anger_ruins`<br>`bg_9_31_devotee` | See decisions 165 and 166 |
| 16.22 | `bg_16_22_good`<br>`bg_16_22_goal` | – | `FreedFromGates`<br>`bg_16_22`<br>`freed_from_the_gates_he_fights` | `AtHighestGoal`<br>`no_desire_no_sin` | See decision 169. Goal = attaining Krishna by decision 145 |
| 16.23 | `bg_16_23` | – | `bg_16_23` | `Perfected`<br>`Ch02.bg_2_70_happy` | See decision 170 |
| 16.24 | `bg_16_24_enjoined`<br>`bg_16_24_forbidden` | – | `bg_16_24`<br>`scripture_does_not_forbid_the_battle` | `Ought`<br>`Occasion`<br>`Ch03.bg_3_8_fight` | See decision 171 |

## Chapter 17 totals

- 12 textual premises (`Ch17.Textual`)
- No interpretive bridge
- 29 theorems in `Ch17.lean`
- Consistency of chapters 2 to 17 together: `Ch17.consistent`, from `Model.finite_model`. Four more models: `scripture_question_is_open` (17.1 can be answered either way),
  `faith_by_birth_is_open` (one's faith can stay the same or change; and someone driven by desire can worship the gods with sattvic faith), `sattvic_deed_is_not_release_model`
  (sattvic deeds, and still death and rebirth), and `lower_kinds_model` (the rajasic and tamasic kinds, the harsh ascetics, and deeds without faith all occur).
- `Core.lean` and chapters 2 to 16 were not changed. `Model.lean` was: the lost no longer seek the result of *every* act, or no deed of an unreleased person could be sattvic there; the stranger
  is now sometimes without faith, or 17.13 and 17.28 would have been about nobody; and who has cast scripture aside is a choice.

`bg_17_27_meant` is not used by any theorem yet.

Decision 172 was decided by the project author; decisions 173 to 183 are accepted by the project author.

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 17.26 | "something *coming into being* and someone *becoming* good" | *sad-bhāve sādhu-bhāve ca*, "in the sense of *being real* and of *being good*". By 2.16 the real never comes into being | Sanskrit followed (`bg_17_26`) |
| 17.10 | "not properly *cooked*"; "left over by others" is missing | *yāta-yāma*, "*past its time*"; *ucchiṣṭa*, "*leftovers*" | Data, corrected (`foods`) |
| 17.1 | "*ignoring* the injunctions"; "distribute wealth, etc. in honour of gods and others" | *utsṛjya*, "having *cast aside*", as in 16.23; the rest is added | Sanskrit followed (`CastsAsideScripture`) |
| 17.5 | "passion, attachment, and strength"; "pride" | *kāma-rāga-bala*, better "the *force of desire* and attachment"; *ahaṁkāra*, "*egoism*" | Sanskrit followed (`HarshAscetic`) |
| 17.6 | "all the *organs*"; "*non-discriminating*"; "*conviction*" | *bhūta-grāma*, "the aggregate of the *elements*"; *acetasaḥ*, "*senseless*"; *niścaya*, "*resolve*" | Sanskrit followed (`TormentsBody`, `DemoniacResolve`) |
| 17.17 | "*self-controlled*" | *yukta*, here "*steadfast, collected*" | `SteadfastIn` (decision 179) |
| 17.19 | "with a *foolish intent*" | *mūḍha-grāheṇa*, "out of a *deluded notion*" | Read as in 16.10 |
| 17.18 | "earning a *name*"; "*belonging to this world*" | *satkāra*, "being *received with respect*"; *iha*, "*here*" | `ForHonor` |
| 17.7 | "Food, which is dear to all, is of three kinds" | "The food *dear to each* is threefold" | Sanskrit followed (`bg_17_7`) |
| 17.28 | "of no avail" | *asat*, "*not sat*", the denial of the word of 17.26–27 | Sanskrit followed (`IsSat`) |
| 17.3 | "composed of faith *as the dominant factor*" | *śraddhā-maya*, "made of faith" | Added words not used |

In `data/verse.json` the Devanagari of 17.23 lacks "Om", and that of 17.25 is cut off.

## Chapter 17 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–16 | Notes |
|---|---|---|---|---|---|
| 17.1 | – | – | `AskedAbout`<br>`bg_17_1`<br>`if_sattvic_faith_were_enough` | `CastsAsideScripture`<br>`Faithful`<br>`Ch16.bg_16_23` | **Open.** See decision 172 |
| 17.2 | `bg_17_2` | – | `if_every_faith_were_faithful`<br>`the_devotee_goes_beyond` | `Faithful`<br>`bg_14_26` | See decisions 173 and 174 |
| 17.3 | `bg_17_2` | – | `if_faith_were_the_quality_of_the_moment` | `Predominates` | "Everyone" is encoded; "he is what his faith is" is how 17.4 is read. That faith accords with the mind is data |
| 17.4 | `bg_17_4` | – | `Recipient`<br>`worship_shows_faith`<br>`kindOf`<br>`driven_by_desire_is_not_sattva`<br>`if_everyone_sacrificed_by_his_faith` | `ResortsToOthers`<br>`bg_7_20`<br>`bg_14_10` | See decisions 175 and 226 |
| 17.5 | – | – | `HarshAscetic` | `ShowsDemoniac`<br>`Proud`<br>`Desires`<br>`AttachedTo` | Conditions of 17.6 |
| 17.6 | `bg_17_6_torments`<br>`bg_17_6_resolve` | – | `bg_17_6`<br>`tormenting_does_not_touch_the_self`<br>`if_the_resolve_were_the_nature` | `bg_2_23`<br>`bg_13_3`<br>`bg_13_32_tainted`<br>`HasNature` | "Senseless" is proved as `Deluded`. See decision 176 |
| 17.7 | `bg_17_7` | – | `bg_17_8` | – | See decision 177 |
| 17.8 | `bg_17_7` | – | `foods` | – | The foods are data |
| 17.9 | `bg_17_7` | – | `foods` | – | The foods are data |
| 17.10 | `bg_17_7` | – | `foods` | – | The foods are data |
| 17.11 | – | – | `SattvicSacrifice`<br>`bg_17_11`<br>`faith_without_scripture_is_in_no_list` | `ScriptureEnjoins`<br>`SeeksResult`<br>`Ch06.bg_6_1` | See decision 178 |
| 17.12 | – | – | `RajasicSacrifice`<br>`sattvic_is_not_rajasic`<br>`seeking_the_result_is_pitiable` | `ShowsDemoniac`<br>`bg_2_49` | See decision 178 |
| 17.13 | – | – | `TamasicSacrifice` | `Faithful` | See decision 178 |
| 17.14 | – | – | `AusterityPart`<br>`Practises`<br>`with_every_austerity_he_fights` | `HasTrait`<br>`HasMark`<br>`refusal_is_desire` | Non-injury does not forbid the battle |
| 17.15 | – | – | `Practises` | `HasQuality` | – |
| 17.16 | – | – | `Practises`<br>`serenity_and_restraint_steady` | `Serene`<br>`SensesControlled`<br>`bg_2_61`<br>`bg_2_65_steady` | See decision 180 |
| 17.17 | – | – | `SattvicAusterity`<br>`if_steadfast_meant_disciplined` | `Disciplined` | See decision 179. "Supreme" dropped, as in 12.2 |
| 17.18 | `bg_17_18` | – | `RajasicAusterity`<br>`bg_17_18` | `ShowsDemoniac` | "Unsteady, impermanent": then or later it is dropped |
| 17.19 | – | – | `TamasicAusterity` | `Deluded`<br>`HoldsFalseNotions` | – |
| 17.20 | – | – | `SattvicGift`<br>`offered_to_krishna_they_free` | `Ch09.bg_9_28` | See decision 178 |
| 17.21 | – | – | `RajasicGift` | `SeeksResult` | See decision 178 |
| 17.22 | – | – | `TamasicGift` | – | See decision 178 |
| 17.23 | – | – | – | – | Data. Om stands for Brahman in 8.13 too |
| 17.24 | `bg_17_24` | – | `bg_17_24` | `UttersOm`<br>`bg_8_13` | Om at a rite is not yet the departure of 8.13 |
| 17.25 | `bg_17_25` | – | `aspiring_is_not_seeking_a_result`<br>`if_aspiring_were_desire` | `SeeksResult`<br>`desire_excludes_release` | See decision 181 |
| 17.26 | – | – | `bg_17_26` | `nothing_comes_to_be`<br>`bg_2_16_real` | Proved: "coming into being" cannot be meant. The rest is data |
| 17.27 | `bg_17_27_steadfast`<br>`bg_17_27_meant` | – | `bg_17_27` | `Faithful` | See decision 182 |
| 17.28 | `bg_17_28_asat`<br>`bg_17_28_avail` | – | `bg_17_28`<br>`if_nothing_without_faith_freed`<br>`bg_17_28_and_4_40` | `Ch06.bg_6_1`<br>`bg_4_40_ruin` | See decision 183 |

## Chapter 1 totals

Done after chapters 2 to 17, so that Arjuna's argument can be tested against them.

- 8 textual premises (`Ch01.Textual`), all of them events: what happened, and what he held or had heard
- No interpretive bridge
- 15 steps of his argument (`Step`), each stated exactly (`Claim`). **They are definitions and not premises**
- 20 theorems in `Ch01.lean`
- Consistency of chapters 1 to 17 together: `Ch01.consistent`. Models: `despondent_then_free_model` (he holds the argument, sorrows, and is later free of it in the same life), `sincere_refusal_model` (1.32 can be sincere
  without being detachment), `greedy_warrior_model` (fighting out of greed can be a sin), `family_chain_is_open` (each step about the family can be true, and each can be false).
- `Core.lean` and chapters 2 to 17 were not changed. `Model.lean` was: there are two objects of desire instead of one, and it is a choice whether Arjuna fights in the phase of sin, who is greedy, and which objects are desired.
  The worlds of the earlier models are otherwise as they were.

`bg_1_44` and `bg_1_47_bow` are not used by any theorem; `bg_1_31` is, in chapter 18. Chapter 1 put `bg_2_34` and `bg_16_21_ought` to use.

Decision 184 was decided by the project author. Decisions 185 to 195 are accepted by the project author.

### What becomes of each step

As chapters 2 to 17 leave it. For the end of the poem see "The end of Arjuna's argument" in chapter 18: only `onlySin` changes.

| Step | Verses | What it says | Answered by | Result | Proved |
|---|---|---|---|---|---|
| `noGood` | 1.31 | The battle is not better for him than anything else | 2.31, 3.35 | Denied | `bg_1_31` |
| `noHankering` | 1.32, 1.35 | He desires no victory, kingdom or pleasures | 2.33, 3.37 | Stands, but it is not detachment | `bg_1_32`, `if_detached_he_would_fight` |
| `onlySin` | 1.36, 1.39 | Whenever he fights this battle, he sins | 2.38, 2.50 | Denied only for one who fights with equanimity | `bg_1_36`, `if_he_sins_in_fighting` |
| `noHappiness` | 1.36–37 | Having fought, he is never happy again | 5.13, 2.66–70 | Denied only for one who is controlled and renounces mentally | `bg_1_37` |
| `ruinsFamily` | 1.38–39 | To fight is to ruin the family | – (11.32: they fall even without him) | Unanswered | `family_chain_is_open`; `refusing_does_not_save_the_family` on a condition |
| `dutiesLost`, `vice` | 1.40 | Then its duties perish, and vice prevails | – | Unanswered | `family_chain_is_open` |
| `womenCorrupted` | 1.41 | Then the women are corrupted | – (9.32 opens the highest Goal to them) | Unanswered | `family_chain_is_open` |
| `intermingling` | 1.41 | Then there is intermingling | – (3.24 has the word in another connection) | Unanswered | `family_chain_is_open` |
| `hellForRuiners` | 1.42 | Hell for the ruiners and the family | – (16.21–22: no hell for one free of the three gates) | Unanswered; but not every link can hold if he fights free of the gates | `the_chain_breaks` |
| `forefathersFall` | 1.42 | Their forefathers fall | – (9.25 is not about this) | Unanswered | `family_chain_is_open` |
| `casteDutiesLost` | 1.43 | The duties of the caste are destroyed | – | Unanswered | `family_chain_is_open` |
| `heardOfHell` | 1.44 | Men whose family duties are destroyed dwell in hell (hearsay) | – (9.32: refuge is open to them) | Unanswered | `bg_1_44_if_without_exception`, `refuge_is_open_to_the_ruined` |
| `sinOfGreed` | 1.45 | To kill one's own out of greed is a sin | 16.21 agrees about greed | Stands | `bg_1_45`; that it can be so, `greedy_warrior_model` |
| `betterKilled` | 1.46, 1.35 | To be killed unresisting is better | 2.31, 2.33–34 | Denied | `bg_1_46`, `yielding_does_not_avoid_sin` |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 1.44 | "living in hell is *inevitable*" | This text has *'niyatam* = *aniyatam*, "for an *indefinite* time". "Inevitable" is the reading *niyatam*. The translators have both | Neither encoded (decision 191) |
| 1.42 | "leads the ruiners of the family verily into hell" | *kulaghnānāṁ kulasya ca*, "the ruiners *and the family*" | Sanskrit followed (`Claim .hellForRuiners`) |
| 1.36 | "*wrongdoers*" | *ātatāyinaḥ*, "*aggressors*" | Noted; not encoded |
| 1.34 | "teachers, uncles …"; fathers, sons and grandfathers missing | *ācāryāḥ pitaraḥ putrās tathaiva ca pitāmahāḥ* | Data, corrected (`forWhoseSake`) |
| 1.33 | "*risking* their lives and wealth" | *tyaktvā*, "having *given up*" | Data, corrected |
| 1.32 | "what use … *livelihood*" | *jīvita*, "*life*" | Noted |
| 1.26 | "*uncles*" | *pitṝn*, "*fathers*" | Data, corrected (`whomHeSees`) |
| 1.22–23 | "*Until* I survey"; "I *find* them to be intent on fighting" | *yāvad … nirīkṣe*, "*so that* I may look at"; *avekṣe*, "I *look at*" | Data, corrected |
| 1.18 | "all of them *together*" | *pṛthak pṛthak*, "*each his own*" | Data, corrected |
| 1.10 | "Bhishma *and others*", "Bhima *and others*" | Only Bhishma and Bhima | Data, corrected (`protector`). For *aparyāpta* see decision 195 |
| 1.8 | "and *Jayadratha*" | *tathaiva ca*, "and likewise" | Data, corrected (`kauravaWarriors`) |
| 1.7 | "*founders*"; "by way of *illustration*" | *nāyakāḥ*, "*leaders*"; *saṁjñārtham*, "for your *information*" | Data, corrected |
| 1.3 | "the intelligent disciple *of Drupada*" | "Drupada's *son*, *your* disciple" | Data, corrected |
| 1.24–25, 1.32–34, 1.38–39 | One English sentence repeated for each verse | Separate verses | Summaries follow the Sanskrit |
| 1.30–31 | The omens stand in 1.30, and "I do not hanker after victory" in 1.31 | They are the first lines of 1.31 and 1.32 | Cited by the Sanskrit |

In `data/verse.json` the headings "Arjuna said" of 1.21 and 1.28 come a line early: those lines are still Sanjaya's. In 1.37 the Sanskrit has *sva-bāndhavān*, "our own relatives", and the
transliteration *sa-bāndhavān*, "with their relatives".

## Chapter 1 verse by verse

"Reused" lists earlier declarations that the row's premises and theorems use directly.

| Verse | Textual premise | Bridge | Theorem or definition | Reused from Ch 2–16 | Notes |
|---|---|---|---|---|---|
| 1.1 | – | – | – | – | Data. *Dharma-kṣetra* is not linked with the *kṣetra* of 13.2 |
| 1.2 | – | – | – | – | Data |
| 1.3 | – | – | – | – | Data. Duryodhana's words begin (`quotedSpeech`) |
| 1.4 | – | – | – | – | Data (`pandavaWarriors`) |
| 1.5 | – | – | – | – | Data (`pandavaWarriors`) |
| 1.6 | – | – | – | – | Data (`pandavaWarriors`) |
| 1.7 | – | – | – | – | Data |
| 1.8 | – | – | – | – | Data (`kauravaWarriors`) |
| 1.9 | – | – | – | – | Data |
| 1.10 | – | – | – | – | Data (`aparyapta_readings`, `protector`). See decision 195 |
| 1.11 | – | – | – | – | Data. Duryodhana's words end |
| 1.12 | – | – | – | – | Data |
| 1.13 | – | – | – | – | Data (`instruments`) |
| 1.14 | – | – | – | – | Data |
| 1.15 | – | – | – | – | Data (`conches`) |
| 1.16 | – | – | – | – | Data (`conches`) |
| 1.17 | – | – | – | – | Data (`othersWhoBlew`) |
| 1.18 | – | – | – | – | Data (`othersWhoBlew`) |
| 1.19 | – | – | – | – | Data |
| 1.20 | – | – | – | – | Data |
| 1.21 | – | – | – | – | Data |
| 1.22 | `bg_1_22` | – | – | `Occasion` | "With whom I must fight". The rest is data |
| 1.23 | – | – | – | – | Data |
| 1.24 | – | – | – | – | Data |
| 1.25 | – | – | – | – | Data. Krishna's only words in the chapter |
| 1.26 | – | – | – | – | Data (`whomHeSees`) |
| 1.27 | `bg_1_27` | – | `OvercomeByPity`<br>`pity_is_not_the_friendliness_of_12_13` | `FriendOfAll`<br>`bg_6_8`<br>`bg_6_23` | See decision 189. In the Sanskrit the pity is in 1.28 |
| 1.28 | `bg_1_28` | – | `OfFamily`<br>`kula` | – | "My own people". The bodily signs are data |
| 1.29 | – | – | – | – | Data (`bodilySigns`) |
| 1.30 | – | – | – | – | Data (`bodilySigns`). Omens not encoded |
| 1.31 | `bg_1_31` | – | `Claim .noGood`<br>`bg_1_31` | `battle_better_than_alms` | The premise covers 1.31–46: he holds these views. See decision 187 |
| 1.32 | `bg_1_31` | – | `Claim .noHankering`<br>`bg_1_32`<br>`if_detached_he_would_fight` | `refusal_is_desire` | See decision 188 |
| 1.33 | – | – | – | – | Data |
| 1.34 | – | – | – | – | Data (`forWhoseSake`) |
| 1.35 | `bg_1_31` | – | `Claim .noHankering`<br>`Claim .betterKilled` | – | Taken with 1.32 and 1.46 |
| 1.36 | `bg_1_31` | – | `Claim .onlySin`<br>`Claim .noHappiness`<br>`if_fighting_were_only_sin`<br>`bg_1_36`<br>`if_he_sins_in_fighting` | `bg_2_33_sin`<br>`arjuna_in_yoga_fights`<br>`bg_2_38_yoga`<br>`bg_3_37_sin` | See decision 185 |
| 1.37 | `bg_1_31` | – | `Claim .noHappiness`<br>`bg_1_37` | `bg_5_13_happy`<br>`bg_2_70_happy` | See decision 194 |
| 1.38 | `bg_1_31` | – | `Claim .ruinsFamily` | – | That the others do not see it, out of greed, is not encoded |
| 1.39 | `bg_1_31` | – | `Claim .ruinsFamily`<br>`Claim .onlySin`<br>`refusing_does_not_save_the_family` | `bg_11_32`<br>`bg_11_34_slain` | See decision 186 |
| 1.40 | `bg_1_31` | – | `LeadsTo`<br>`Claim .dutiesLost`<br>`Claim .vice` | – | See decisions 186 and 193 |
| 1.41 | `bg_1_31` | – | `Claim .womenCorrupted`<br>`Claim .intermingling` | – | Arjuna's words. See decision 192 |
| 1.42 | `bg_1_31` | – | `Claim .hellForRuiners`<br>`Claim .forefathersFall`<br>`the_chain_is_valid`<br>`the_chain_breaks` | `EntersHell`<br>`FreedFromGates`<br>`bg_16_21_gate` | See decision 186. The offerings are not encoded |
| 1.43 | `bg_1_31` | – | `Claim .casteDutiesLost` | – | See decision 186 |
| 1.44 | `bg_1_44` | – | `HasHeard`<br>`Claim .heardOfHell`<br>`bg_1_44_if_without_exception`<br>`refuge_is_open_to_the_ruined` | `bg_16_21_gate`<br>`bg_9_32` | See decision 191 |
| 1.45 | `bg_1_31` | – | `Claim .sinOfGreed`<br>`bg_1_45` | `Greedy`<br>`bg_16_21_greed`<br>`bg_16_21_ought` | See decision 185 |
| 1.46 | `bg_1_31` | – | `Claim .betterKilled`<br>`bg_1_46`<br>`yielding_does_not_avoid_sin` | `Ch02.bg_2_31`<br>`bg_2_33_sin`<br>`bg_2_34` | See decision 187 |
| 1.47 | `bg_1_47_sorrow`<br>`bg_1_47_bow`<br>`bg_1_47_before` | – | `bg_1_47`<br>`his_grief_has_no_object`<br>`if_this_were_already_refusal`<br>`from_sorrow_to_release` | `bg_6_23`<br>`nothing_is_grievable`<br>`anatomy_of_sin`<br>`arjuna_will_be_released` | See decision 190 |

## Chapter 18 totals

The last chapter, and the only one that imports chapter 1.

- 40 textual premises (`Ch18.Textual`)
- 1 interpretive bridge (`Ch18.Interp`)
- 54 theorems in `Ch18.lean`
- Consistency of all eighteen chapters together: `Ch18.consistent`. Four models: `the_whole_way_model` (from grief, the whole argument, refusal and sin to 18.73 and fighting without sin, in one life), `still_one_or_many` (18.20–21 with
  one Self and with many), `threefold_lists_model` (the lists are not empty, and Arjuna is on the way of 18.51–53 while he fights), and `greedy_warrior_model`, extended: he sins, and the battle is not the source of it.
- `Core.lean` and the other chapters were not changed. `Model.lean` was only extended.

Not used by any theorem: `bg_18_5_purify`, `bg_18_10`, `bg_18_12_accrues`, `bg_18_16`, `bg_18_45`, `bg_18_58_crosses`, `bg_18_66`, `bg_18_71`, `bg_18_73_memory`, `bg_18_73_grace` and `bg_18_73_fights`. No later chapter will use them.

Decisions 196 to 200 were decided by the project author. Decisions 201 to 214 are accepted by the project author.

### Bridge

| Bridge | Assumes | Why |
|---|---|---|
| `interp_bg_18_battle_still_before_him` | The battle is still before Arjuna when he answers in 18.73 | No verse of the chapter says so; it is plain from the story, and "I stand" suggests it. Without it he will fight later, but not at the moment his delusion is gone, and 1.36 stays denied only on a condition |

### The end of Arjuna's argument

`Ch18.finalFate` is the summary, `Ch18.the_end_of_the_argument` the proof.

| Step | Verses | Answered by | At the end |
|---|---|---|---|
| `noGood` | 1.31 | 2.31, 3.35, 18.47 | **Denied** |
| `betterKilled` | 1.46 | 2.31 | **Denied** |
| `onlySin` | 1.36, 1.39 | 18.73, with 3.37–40 | **Denied:** he fights at 18.73, undeluded, and does not sin (`bg_1_36_denied`). Needs the bridge above |
| `noHappiness` | 1.36–37 | 5.13 | Denied **on a condition:** that he is controlled and renounces in mind |
| `noHankering` | 1.32, 1.35 | 2.33, 3.37 | **Stands,** but is not detachment |
| `sinOfGreed` | 1.45 | 16.21 agrees; 18.47 | **Stands,** but the sin comes of the greed and never of the battle |
| `ruinsFamily`, `dutiesLost`, `vice`, `womenCorrupted`, `intermingling`, `hellForRuiners`, `forefathersFall`, `casteDutiesLost`, `heardOfHell` | 1.38–44 | – | **Never answered.** Not all of 1.38–42 can hold if he fights free of desire, anger and greed from then on (`Ch01.the_chain_breaks`) |

18.48 grants that there is evil (*doṣa*, the word of 1.38–39) in the battle, as in every undertaking, and denies that this is a reason to stop (`bg_18_48_arjuna`).

### Forward references

| Bridge | What chapter 18 does |
|---|---|
| `interp_bg_3_own_duty_obligatory` | **Proves** it: 18.47 calls one's own duty *niyata* |
| `interp_bg_3_alms_not_kshatriya` | Supports it: 18.43 does not list living on alms. Proved only if the list is complete (`alms_not_kshatriya_if`) |
| `interp_bg_5_sankhya_renounces` | Leaves it an assumption |
| `interp_bg_7_knowing_krishna_is_knowledge` | Supports it: 18.55 has one enter after knowing, which is proved without the bridge (`bg_18_55_enters`). Leaves it an assumption |

### Flaws in the English of the data

| Verse | In the data | Sanskrit | What was done |
|---|---|---|---|
| 18.7, 18.23 | "*daily* obligatory" | *niyata*, "obligatory", as in 3.8 | Sanskrit followed (`Obligatory`) |
| 18.13 | "in the *Vedanta*, in which actions terminate" | *sāṅkhye kṛtānte*, "in the *Sankhya*, in its settled conclusion" (so Sivananda, Adidevananda) | Not encoded; noted |
| 18.16 | "the *absolute* Self" | *ātmānaṁ kevalam*, "the Self *alone*" or "the *pure* Self". Four of the seven translators take it the second way, so this is a reading, not a flaw | "Alone" chosen (`SeesSelfAsSoleAgent`) |
| 18.17 | "these *creatures*" | *imān lokān*, "these *people*" | Noted |
| 18.21 | "[as possessing distinct *selves*]" | Not there; only "many entities, distinct" | Bracket not used: it would touch one Self or many |
| 18.22 | "one *form*" | *kārya*, "one *effect*" | Sanskrit followed (`ClingsToOneEffect`) |
| 18.26, 18.36, 18.42, 18.51 | Brackets | The translator's notes | Not used |
| 18.28 | "naive" | *prākṛta*, "*vulgar*" | Sanskrit followed |
| 18.35 | "*sensuality*" | *mada*, "*conceit*" | Sanskrit followed |
| 18.37 | "the *purity* of one's intellect" | *ātma-buddhi-prasāda*, "the *serenity* of one's understanding", or of the understanding of the Self | Sanskrit followed (`FromSerenity`) |
| 18.40 | "entity" | *sattva*, "*being*" | Read of whoever has a body |
| 18.41 | "born from *Nature*" | *svabhāva*, "one's *own nature*"; 18.40 has the other word, *prakṛti* | Noted (`NaturalTo`) |
| 18.45–46, 18.49–50 | "success" | *siddhi*, "*perfection*", as in 12.10 | Sanskrit followed (`Perfected`) |
| 18.49 | "through *monasticism*"; "the state of one free from *duties*" | *sannyāsena*, "through *renunciation*"; *naiṣkarmya*, "*actionlessness*", as in 3.4 | Sanskrit followed (`bg_18_49`). As it stands the English says that duties end |
| 18.53 | "superfluous possessions" | *parigraha*, "possessions" | Added word not used |
| 18.54 | "has attained the *blissful Self*" | *prasannātmā*, "is *serene*" | Sanskrit followed (`Serene`) |
| 18.57 | "concentration of your intellect" | *buddhi-yoga*, the word of 10.10 | Noted |
| 18.60 | "your own *duty*"; "from *indiscretion*" | *karma*, "*action*"; *moha*, "*delusion*" | Sanskrit followed |
| 18.66 | "all forms of *rites and duties*" | *sarva-dharmān*, "all *dharmas*" | Sanskrit followed (`GivesUpDharmas`) |
| 18.67 | "does not render *service*" | *aśuśrūṣu*, also "does not *wish to hear*" | Both in the summary |

In `data/verse.json` the Sanskrit of 18.36 also contains that of 18.37.

## Chapter 18 verse by verse

| Verse | Textual premise | Bridge | Theorem or definition | Reused | Notes |
|---|---|---|---|---|---|
| 18.1 | – | – | – | – | Data. Arjuna asks |
| 18.2 | – | – | `Sannyasa`, `Tyaga`, `tyaga_includes_sannyasa_if`, `if_the_two_were_one` | `Ch06.bg_6_1` | Two definitions, not said to be one. Decision 198 |
| 18.3–4 | – | – | – | – | Data |
| 18.5 | `bg_18_5_ought`<br>`bg_18_5_purify` | – | `bg_18_6` | `IsPractice`, `Purified` | To be done, and purifying |
| 18.6 | – | – | `bg_18_6` | `Ch06.bg_6_1` | Derived: without seeking results |
| 18.7 | `bg_18_7` | – | `TamasicTyaga`, `leaving_the_battle_is_tamasic` | `bg_2_33_sin`<br>`refusal_is_desire` | Decision 201 |
| 18.8 | `bg_18_8` | – | `RajasicTyaga`, `bg_18_8_arjuna` | `bg_2_33_sin` | The fruit of *tyāga* is read as peace. Decision 202 |
| 18.9 | – | – | `SattvicTyaga`, `true_tyaga_acts` | `HoldsAsDuty` | Definition |
| 18.10 | `bg_18_10` | – | – | `Doubting` | "Wise" not encoded |
| 18.11 | – | – | `bg_18_11`, `Tyaga` | `bg_3_5` | Derived |
| 18.12 | `bg_18_12_accrues`<br>`bg_18_12_never` | – | `bg_18_12`, `if_only_the_formal_renouncer` | `Ch06.bg_6_1` | The *sannyāsin* is the *tyāgin* of 18.11. Decision 198 |
| 18.13–15 | `bg_18_14` | – | `Cause`, `the_agent_is_not_the_self` | `bg_13_32_acts` | Which five is data. Decision 206 |
| 18.16 | `bg_18_16` | – | – | – | Sankhya and untrained understanding not encoded |
| 18.17 | `bg_18_17_kills`<br>`bg_18_17_bound` | – | `bg_18_17`, `no_license` | `sin_binds` | With its two conditions. Decision 205 |
| 18.18–19 | – | – | – | – | Data |
| 18.20–22 | – | – | `KnowledgeOfKind`, `bg_18_20_one_or_many`, `if_sattvic_knowledge_were_Knowledge` | `knowledge_ends_desire` | Definitions. One Self or many stays open. Decision 208 |
| 18.23–25 | – | – | `SattvicAction`, `RajasicAction`, `TamasicAction`, `sattvic_action_is_tyaga`, `the_battle_can_be_sattvic` | `bg_2_31` | Definitions. Decision 207 |
| 18.26–28 | – | – | `SattvicAgent`, `RajasicAgent`, `TamasicAgent`, `the_rajasic_agent_has_no_yoga`, `the_rajasic_agent_is_ruined` | `bg_16_21_greed` | Definitions |
| 18.29 | – | – | – | – | Data |
| 18.30–32 | – | – | `IntellectOfKind`, `sattvic_intellect_is_not_rajasic` | – | Definitions |
| 18.33–35 | – | – | `FirmnessOfKind` | – | Definitions. "Stupid" not encoded |
| 18.36–39 | – | – | `JoyOfKind`, `bg_18_38` | `Ch05.bg_5_22` | Definitions |
| 18.40 | `bg_18_40` | – | `present_is_not_binding`, `bg_18_40_beyond` | `Ch14.release_is_transcending`<br>`bg_14_20_free` | Present, not binding. Decision 203 |
| 18.41–44 | `bg_18_41` | – | `VarnaDuty`, `dutyOf`, `bg_18_43`, `alms_not_kshatriya_if` | `interp_arjuna_kshatriya` | Decision 209 |
| 18.45 | `bg_18_45` | – | – | `Perfected` | – |
| 18.46 | `bg_18_46` | – | `bg_18_46_him`, `from_duty_to_brahman` | `ForGod`<br>`bg_7_6_origin` | – |
| 18.47 | `bg_18_47`<br>`bg_18_47_niyata` | – | `bg_18_47_better`, `the_battle_is_no_source_of_sin`, `if_18_47_excused_everything`, `without_desire_no_sin` | `bg_3_35`<br>`bg_3_37_sin` | Decisions 196 and 204 |
| 18.48 | `bg_18_48` | – | `bg_18_48_ought`, `bg_18_48_arjuna` | `bg_18_7` | *Doṣa* is not sin |
| 18.49 | – | – | `bg_18_49` | `Ch05.bg_5_7` | Derived: unbound while acting |
| 18.50 | `bg_18_50` | – | `from_duty_to_brahman` | `Perfected`, `InBrahman` | – |
| 18.51–53 | `bg_18_53` | – | `WayToBrahman`, `bg_18_53_way` | `FitForBrahman` | Decision 210 |
| 18.54 | `bg_18_54_becomes`<br>`_serene`, `_same`, `_devotion` | – | `bg_18_54`, `devotion_and_brahman` | `bg_2_72_no_relapse`<br>`bg_14_26` | No grief and no desire are derived |
| 18.55 | – | – | `bg_18_55`, `bg_18_55_enters` | `bg_7_20`<br>`bg_11_54_known`<br>`bg_9_32` | Derived. Decision 210 |
| 18.56 | `bg_18_56` | – | `bg_18_56_state`, `grace_is_still_not_partiality` | `bg_9_32`<br>`bg_9_29_impartial` | Decision 211 |
| 18.57 | – | – | `bg_18_57` | `bg_12_7` | Derived. *Buddhi-yoga* not encoded |
| 18.58 | `bg_18_58_crosses`<br>`bg_18_58_ruin` | – | `bg_18_58` | `bg_9_31_devotee`<br>`arjuna_will_be_released` | Ruin, but not the end of him |
| 18.59–60 | `bg_18_59` | – | `what_is_left_to_him` | `bg_3_5_gunas` | Decision 212 |
| 18.61 | `bg_18_61` | – | `bg_18_61_heart` | `bg_13_3`<br>`bg_5_14` | – |
| 18.62 | `bg_18_62` | – | `bg_18_56_state` | `bg_9_32` | – |
| 18.63 | `bg_18_63` | – | `what_is_left_to_him` | `arjuna_in_yoga_fights` | Decision 212 |
| 18.64–65 | `bg_18_64` | – | `bg_18_65` | `bg_7_23_devotees`<br>`bg_9_29_impartial` | 18.65 derived |
| 18.66 | `bg_18_66` | – | `refuge_ends_sin`, `giving_up_dharmas_is_not_refusing`, `if_it_meant_giving_up_results` | `bg_9_32`<br>`bg_2_33_sin` | Decisions 197 and 213. "Do not grieve" not encoded. See decision 223 |
| 18.67 | – | – | – | – | Data |
| 18.68 | – | – | `bg_18_68` | `bg_7_23_devotees` | Derived from the devotion; the teaching not encoded |
| 18.69–70 | – | – | – | – | Data |
| 18.71 | `bg_18_71` | – | – | `InRighteousWorlds` | "Freed" not encoded: from what is not said |
| 18.72 | – | – | – | – | Data |
| 18.73 | `bg_18_73_after`, `_undeluded`, `_memory`, `_no_doubt`, `_grace`, `_fights` | `interp_bg_18_battle_still_before_him` | `bg_18_73`, `if_it_lasted`, `bg_1_36_denied`, `the_end_of_the_argument`, `from_grief_to_battle` | `bg_3_39`<br>`bg_3_40`<br>`refusal_is_desire` | An event. Decisions 199, 200 and 214 |
| 18.74–78 | – | – | – | – | Data |

## Interpretive decisions

1. **Two notions of existence.** `HasBeing` (2.16) and `ManifestAt` (2.14, 2.28) are separate.
   `being_is_not_manifestation` proves that identifying them contradicts the text.
2. **One Self or many.** Not decided. `one_self_model` and `many_selves_model` show that the
   premises allow both.
3. **Rebirth is restricted to the unreleased.** 2.22 and 2.27 state no exception, but 2.51
   promises freedom from birth. `unrestricted_rebirth_contradicts_release` shows the clash. Since
   chapter 8 the rule also looks only to life's end (decision 51).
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

From chapter 5. All are accepted by the project author.

20. **Renunciation of actions is not doing nothing.** Given 3.5, that reading would leave no
    renouncers at all (`renunciation_is_not_inaction`). Three notions are kept apart, because
    the chapter does not say they are one: the path of renunciation (`RenouncesActions`, 5.2),
    constant renunciation (`ConstantRenouncer`, 5.3) and giving up actions mentally
    (`RenouncesMentally`, 5.13).
21. **The Sankhyas of 5.4–5 are the renouncers of 5.2,** through
    `interp_bg_5_sankhya_renounces`. Without this, 5.4 does not answer Arjuna's question and
    `bg_5_4` holds only for yoga.
22. **Working for one's own purification (5.11) is not seeking a result.** Otherwise there could
    be no unattached karma-yogis (`purification_is_not_a_sought_result`).
23. **Ignorance (5.15) is more than not yet having Knowledge.** Otherwise every karma-yogi would
    have Knowledge from the start, and 4.38's "in time" would be idle
    (`ignorance_is_not_lack_of_knowledge`). Note that 4.40's "ignorant" was encoded in chapter 4
    as lacking Knowledge.
24. **The equanimous look (5.18) and the mind established in sameness (5.19) are one state,**
    `SeesSameness`. With 5.20, the learned of 2.11 come to be steady and released
    (`bg_5_18_learned`).
25. **The first clause of 5.19 is not a premise,** because the English in the data looks
    corrupted. The Sanskrit sense, that birth is conquered here itself, is proved in `bg_5_19`.
    `data/` was not changed.
26. **"The Self of the selves of all beings" (5.7) is left out.** Taken literally of anyone, it
    is equivalent to there being only one Self (`bg_5_7_one_self`), which decision 2 leaves open.
    Later verses that bear on it: 6.29–32, 10.20, 13.3, 13.17, 13.31, 13.34, 15.7, 15.16–17 and
    18.20–21. Decided by the project author: settle it at chapter 13.
27. **Release is possible while still living.** 5.20 makes being established in Brahman
    sufficient for release (`in_brahman_is_released`), and 5.26 drops 2.72's condition of life's
    end (`bg_5_26`).

From chapter 6. All are accepted by the project author.

28. **The monk of 6.1–2 is not the renouncer of 5.2.** Of chapter 5's three notions, only
    constant renunciation (5.3) is linked to him, and in one direction, through
    `interp_bg_6_constant_renouncer_is_monk`. If the *path* of renunciation (5.2) were joined too,
    5.2 would rank yoga above itself (`monk_is_not_the_renouncer_of_5_2`). Giving up actions
    mentally (5.13) stays apart, since neither chapter says that it is the same.
29. **6.1–2 are taken literally.** Whoever does his duty without depending on the result *is* a
    monk and a yogi, now, and so by 2.51 is released (`bg_6_1`). 3.19 promised the highest only
    "then or later". The alternative is to hear 6.1 as praise.
30. **The "inaction" of 6.3 is not performing nothing.** Given 3.5, that reading would leave nobody
    who has ascended to yoga (`calm_is_not_performing_nothing`). It can be the "inaction in
    action" of 4.18 (`bg_6_3_calm`). Since decision 224 the word is "calm".
31. **"Expectations" (6.2), "thought" (6.4) and "thoughts" (6.24) are one predicate,** because all
    three translate *saṅkalpa*. Seeking a result counts as having expectations, through
    `interp_bg_6_seeking_is_expecting`.
32. **"Self" in 6.5–6 is the person's body, mind and organs,** as 6.7 says, and not the *atman*.
33. **The supreme Self "becomes manifest" (6.7) to the yogi, not in the world.** Otherwise it
    clashes with 2.25 (`composed_is_not_manifest`). Since decision 228 the word is "composed".
34. **6.29–31 are about how the yogi sees.** Whether there is one Self stays open (decisions 2
    and 26). By 2.24 every Self is in everything in any case (`bg_6_29_either_way`), and
    `bg_6_29_one_self` shows which stronger reading would decide the question.
35. **Control of the mind (6.35–36) is not control of the senses (2.61).** 2.61 gives steady wisdom
    at once, while Arjuna is told that the mind takes long practice. "Can" is read as "then or
    later does", since the logic has no modality.
36. **The "ruin" that 6.40 denies is not the ruin of 2.63.** Otherwise nobody who desires anything
    or is deluded could be a fallen yogi (`deplorable_end_is_not_ruin`).
    `interp_bg_6_yoga_is_good` supplies the step from "no one engaged in good" to him.
37. **Striving succeeds in the end (6.45),** over however many births, for everyone who *keeps* striving (decision 221).
    Through `interp_bg_6_highest_goal_releases` the highest Goal is release. Whoever dies
    fallen from yoga does not have yoga then (`fallen_did_not_have_yoga`).
38. **"Best of yogis" (6.32, 6.47) does not single out one kind of person,** since the two verses
    describe it differently.

From chapter 7. All are accepted by the project author.

39. **Every devotee is released in the end,** whatever the reason for adoring. 7.23 states no
    exception, and the accepted bridge `interp_bg_4_attaining_releases` turns "go to Me" into
    release. As 4.3 calls Arjuna a devotee, his release follows with no "if"
    (`arjuna_will_be_released`). Adoring at one moment is enough, "then or later".
40. **"The Self itself" (7.18) is how Krishna regards the man of Knowledge,** as "this is my opinion"
    suggests. The stronger reading, that his Self *is* Krishna's, would give all such men one Self
    (`bg_7_18_one_self`). Left open until chapter 13 (decisions 2, 26 and 34).
41. **The man of Knowledge (7.16–19) has the Knowledge of 4.34–39, and is not one of "those of
    knowledge" of 6.46,** although the Sanskrit word is the same (*jñānin*). 7.17 calls him constantly
    steadfast, so he is a yogi himself; if 6.46 were about him, he would be higher than himself
    (`those_of_knowledge_are_not_the_knowers`). "Constant steadfastness" is read as a description
    of him and not as an extra condition. Hence he is released already, and the "many births" of
    7.19 lie before his Knowledge (`knower_is_not_reborn`).
42. **"No one knows Me" (7.26) excepts Krishna and those who take refuge in him.** Otherwise it
    contradicts 7.3 (`no_one_knows_needs_an_exception`).
43. **Crossing Maya (7.14) ends delusion; it does not stop the gunas.** The first half is the bridge
    `interp_bg_7_crossing_ends_delusion`. The second is forced by 3.5
    (`crossing_is_not_stopping_the_gunas`).
44. **Knowing Krishna "fully", "in truth" and "knowing Me" are one predicate, and it implies having
    Knowledge,** through `interp_bg_7_knowing_krishna_is_knowledge`. The converse is not assumed.
45. **Krishna's being the origin (7.6), and his not being in things (7.12), are not to be taken
    in three stronger senses.** Things do not begin to have being (`origin_is_not_beginning`), he
    is not the agent (`origin_is_not_agency`), and he still pervades them
    (`being_in_is_not_pervading`).
46. **"Attains Me" (7.19) follows the English,** although the Sanskrit verb is that of "take refuge".
47. **7.20 says what moves those who worship other deities, not what everyone with desires does.**
    "One-pointed devotion" is read as adoring no other deity. Krishna's dispensing of results (7.22)
    is not the creating that 5.14 denies of the Self (`dispensing_is_not_creating`).
48. **The mistake of 7.24 is to take Krishna's Self for something that became manifest.** His forms do
    appear (4.8), his Self never does (2.25). See the theorem `Ch07.bg_7_24`.
49. **"Of virtuous deeds" (7.16, 7.28) is not accruing virtue (2.50)**
    (`virtuous_deeds_are_not_accrued_virtue`). 7.16 is read as listing all who adore, and 7.28 as
    saying that people of virtuous deeds whose sin has ended for good do adore Krishna. So Knowledge
    brings devotion (`knowledge_brings_devotion`).

From chapter 8. All are accepted by the project author. Decisions 50 to 52 are as they stand after
2.22 was corrected.

50. **"No return" is release at life's end, or without a body, but not in the middle of a life**
    (`no_return_is_release`). 8.16 and 8.21 speak of rebirth only. At life's end 2.22 closes the gap;
    for someone without a body it is 8.19, read as: *the unreleased* come to life again. That verse
    states no exception; we except the released, as in 2.22 (decision 3), because some exception is
    forced (`dissolution_needs_an_exception`). In the middle of a life someone may have no further
    birth ahead and still not be free yet, so the bridges of chapters 4 and 6 stay
    (`Model.no_return_alone_is_not_release`).
51. **Rebirth (2.22) is decided at life's end.** The first encoding gave another body to whoever was
    unreleased at *any* moment, so nobody who had ever desired or sinned in this life could be freed in
    it (`Ch02.rebirth_from_any_moment_excludes_freedom_in_this_life`). The text does not say so. The
    project author judged the encoding flawed and had it corrected. Now one can be freed in the same
    life (`Model.freed_in_this_life_model`).
52. **The last thought decides where one goes next, not where one ends.** "Attains" is "then or later", as
    everywhere, so 8.5–6 and 7.23 agree (`last_thought_is_not_the_last_word`). The stronger reading,
    straight to Krishna with no birth in between, was not adopted. The original reason was that, with
    the old 2.22, it would have excluded everyone who had sinned in that life. That reason is gone
    (`bg_8_5_if_straight`), so the stronger reading can be reconsidered.
53. **Attaining the entity one thinks of (8.6) need not be a birth.** Otherwise someone released while
    living could not die thinking of anything but Krishna (`attaining_an_entity_is_not_rebirth`).
54. **The "yogi" of 8.25, 8.27 and 8.28 is one who practices, not one who has yoga.** Whoever has yoga is
    released and could not return (`dark_course_yogi_does_not_have_yoga`), and 8.27 would say nothing
    new of him (`bg_8_27`).
55. **8.24 does not say that everyone needs the bright course.** One established in Brahman is released
    already and is one with Brahman at life's end without it (`the_established_need_no_course`). Hence
    `KnowsBrahman` is not identified with `InBrahman`, although 5.20 calls the latter a knower of
    Brahman.
56. **There are two Unmanifests,** the source of things (8.18) and the supreme Goal (8.20–21). If merging
    into the first were reaching the second, the next night would release everyone
    (`two_unmanifests`). "Destroyed" means no longer manifest (`dissolution_is_not_ceasing_to_be`).
    Which Reality the second one is stays open: its marks fit every Self (`bg_8_20_fits_every_self`).
57. **"The supreme Person" (8.8, 8.10, 8.22) is Krishna.** Arjuna calls him so in 8.1.
58. **The supreme Goal and attaining Krishna are not linked,** although 8.21 calls the Goal "My supreme
    abode". `highest_goal_if_krishnas_abode` shows what the link would give. `TakesRefuge` and
    `AbidesInKrishna` do not occur in this chapter and are not linked either.
59. **`KnowsBrahmanAndAction` is split only as far as 8.24 needs,** through
    `interp_bg_8_knowing_all_three`. `KnowsInAllPlanes` is not split. The definitions of 8.3–4 are data.
60. **"All the worlds are subject to return" (8.16)** is read as: being in one does not secure one against
    return. It does not say that everyone in Brahma's world returns.
61. **The fallen yogi is reborn if he is still fallen at life's end (6.41).** The first encoding gave a new
    birth to whoever fell at *any* moment, so nobody who once fell could recover in the same life
    (`Ch06.rebirth_from_any_fall_excludes_recovery`). The project author had it corrected, like 2.22
    (decision 51). Now one can fall, recover and be freed in one life
    (`Model.freed_in_this_life_model`). The price: `fallen_did_not_have_yoga` and
    `fallen_is_freed_if_he_strives` now speak of life's end only. 6.40, no deplorable end, still holds for
    a fall at any moment.
62. **"There" in 6.43 is the new birth after dying fallen.** The first encoding said only "born into such
    a family", so someone already born into one would have regained wisdom and been striving at the very
    moment of falling. It now asks that he died fallen and has a new body, as "the previous body"
    implies. The project author had it corrected. No theorem lost anything.

From chapter 9. All are accepted by the project author.

63. **"In Me" has two senses (9.4–5).** "All beings exist in Me" and, a verse later, "neither do the beings
    dwell in Me". In one sense this is a contradiction
    (`being_in_krishna_is_not_dwelling_there`), so 9.5 gets its own word, `DwellsInKrishna`. What the
    difference consists in is not said; the schools explain it differently.
64. **Refuge in Krishna leads to the highest Goal, for everyone (9.32–33).** The verse says "even" of women,
    Vaisyas, Sudras and those "born of sin", and 9.33 "what of" the highest orders. It is encoded with no
    condition of birth, and the ranking is kept as data. This is the first verse to say where
    `TakesRefuge` ends. It stays unlinked to `Devoted`.
65. **Worship "by the wrong method" is not devotion (9.23).** If it were `Devoted`, every faithful
    worshipper of other gods would attain Krishna, and 9.24–25 would draw no line
    (`worship_by_the_wrong_method_is_not_devotion`). This is not a contradiction; it empties the contrast.
66. **"None dear" denies partiality, not 7.17's dearness (9.29)** (`none_dear_is_not_7_17`).
67. **Every devotee "exists in" Krishna (9.29) and is never "ruined" (9.31).** The first links `Devoted` to
    `AbidesInKrishna`, which makes the "established in unity" of 6.31 unnecessary there. "I in them" is a
    new word, because 9.4 denies that he is contained in beings
    (`existing_in_devotees_is_not_containment`). The second is the ruin of 6.40, not of 2.63
    (`not_ruined_is_not_2_63`).
68. **The devotee "of very bad conduct" (9.30) is not the evildoer of 7.15.** By 7.16 whoever adores Krishna
    is "of virtuous deeds", so he is both (`bad_conduct_is_not_lack_of_virtuous_deeds`). By 9.31 he comes
    to lasting peace, and from then on neither desires nor sins (`bg_9_31`).
69. **One Self or many stays open in 9.15 and 9.22.** "Non-different from Me" is read as single-minded, as
    the same word is translated in 9.13 and 9.30; `bg_9_22_one_self` shows what the literal English
    would decide. In 9.15 worship as one, as distinct and as manifold all count as devotion.
70. **The cycle of 9.7 is the day and night of 8.17–19.** Projecting the world is an act of Krishna's, done by
    the gunas and with him as no real agent, so 9.8 and 9.10 agree (`bg_9_10`). Whether the Prakrti of
    9.7 is the first Unmanifest of 8.18 is not said.
71. **Those without faith in this Dharma are reborn (9.3), if they still lack it at life's end.** This follows
    the rule of decisions 51 and 61. Lacking faith *in this Dharma* is not lacking `Faithful`, since 9.23's
    people have faith in other gods.
72. **The noble ones of 9.13–14 are not said to have yoga already.** "Ever endowed with devotion" is
    *nitya-yukta*, which 7.17 made `Disciplined`. We follow the English here, since these people are still
    striving.
73. **Accepting a devotee's gift (9.26) is not accepting virtue (5.15)**
    (`accepting_a_gift_is_not_accepting_virtue`).

From chapter 10. All are accepted by the project author.

74. **"Knowing" Krishna has three senses.** "You alone know Yourself" (10.15) contradicts 7.3, where someone
    knows him in truth (`knowing_in_truth_is_not_comprehending`), so knowing him as he knows himself is a
    new word, `Comprehends`. Since decision 225 the premise rests on 10.2 and 7.26, for everyone and not only gods, sages
    and demons. The knowings that 10.3 and 10.7 reward are not that one either, or both promises would
    be empty (`the_promised_knowing_is_not_comprehending`).
75. **Knowing him as birthless (10.3) is not said to be knowing him in truth (7.3).** It has its own word,
    `KnowsBirthless`. It takes away delusion, and so desire and sin, at once, for as long as one knows it.
    That this lasts, and that such a person is released, is not claimed. `bg_10_3_if_in_truth` shows what the
    identification would give.
76. **The "unwavering yoga" of 10.7 is `Disciplined`, but comes "then or later",** and then for good. So
    knowing his majesty does not release at once (`bg_10_7_if_at_once`), but does in the end (`bg_10_7`).
77. **The wisdom and the lamp of knowledge (10.10–11) are not identified with the Knowledge of 4.34–39,** nor
    with each other. If the lamp were that Knowledge, devotion would release by way of Knowledge
    (`bg_10_11_if_knowledge`), which the schools dispute. "Ever devoted" is read as: from now on always.
    Giving them wisdom is not the partiality that 9.29 denies (`grace_is_not_partiality`).
78. **"I am the Self residing in the hearts of all beings" (10.20) is left out,** following decision 26. If
    "the Self" in the heart is each one's own Self, it is the same as there being one Self
    (`bg_10_20_one_self`). That is the plainest reading but not the only one: it can also mean that Krishna
    dwells in each self as its inner Self. One Self would not contradict the premises so far
    (`one_self_model`), so nothing is lost by waiting for chapter 13. What is proved is that his Self
    pervades every being. Also left open: 10.12 calls Krishna *paraṁ dhāma*, the words for the supreme Goal
    in 8.21, which speaks for linking `AtHighestGoal` and `AttainsKrishna` (decision 58).
79. **"The wise" (10.8) describes those who realize that he is the origin; it is not a further condition.**
    So whoever realizes it adores him, with a mind fixed on him, and is released in the end.
80. **Their joy (10.9) is not the happiness of 2.66.** If it were, they would be free of ignorance already,
    and 10.11 would have nothing to destroy (`rejoicing_is_not_2_66`). This is not a contradiction.
81. **The dispositions of 10.4–5 have their own word,** `DispositionFromKrishna`, because `FromKrishna` is about
    entities. That sorrow and infamy spring from him does not mean that his Self assigns them to anyone,
    which 5.14 denies (`springing_from_krishna_is_not_being_assigned`).
82. **"Exist without Me" (10.39) is about appearing,** not about the being of 2.16. It then follows from 7.6,
    7.7 and 10.42.
83. **"A part of Myself" (10.42) is not a piece of his Self,** which by 2.24 pervades everything
    (`a_part_is_not_a_piece_of_the_self`). What it is, is not said. Compare 15.7. 10.41 is read as saying where
    his power shows most, since by 10.42 a part of him sustains everything.
84. **"Of the Pandavas, I am Arjuna" (10.37) is not identity of persons** (`i_am_is_not_identity`), by 4.5.
    The "I am" of the catalog is not analyzed further.
85. **"No end to My manifestations" (10.19, 10.40) is data.** Read as infinitely many things, it would rule out
    the finite model, and nothing would depend on it.

From chapter 11. All are accepted by the project author.

86. **"Killed by Me even earlier" (11.33–34) means that their death is settled, not that they are dead.** Otherwise
    nobody would be left to fall (`already_killed_is_not_yet_dead`). They fall in this battle whether or not Arjuna
    fights. "All the warriors" (11.32) is narrowed to those whom Krishna has "killed", since 11.34 says that Arjuna
    will conquer.
87. **"Will cease to exist" (11.32) is not about the Self,** for 2.12 denies the very same of the rulers on the field
    (`ceasing_to_exist_is_not_of_the_self`). And "killed by Me" is not killing by his Self, which 2.19 denies
    (`killed_by_me_is_not_by_his_self`).
88. **"You will conquer" (11.34) is read as: if he fights, he wins, then or later.** So the bridge
    `interp_battle_two_outcomes` (2.37) now follows from the text (`two_outcomes_from_11_34`). Chapter 2 is not
    changed; it goes on using the bridge.
89. **"Be merely an instrument" (11.33) is 4.20 applied to the battle** (`bg_11_33_instrument`): he fights and wins but
    does not really do anything, if he seeks no result and is content in the Self. The verse states no condition. That
    the deaths are settled does not remove his duty (`settled_death_leaves_the_duty`).
90. **"Known in reality" (11.54) is the knowing "in truth" of 7.3,** so with the accepted bridge
    `interp_bg_7_knowing_krishna_is_knowledge` single-minded devotion brings the Knowledge of 4.34–39
    (`sole_devotion_brings_knowledge`). Decision 77 left open whether the lamp of 10.11 is that Knowledge. That release
    comes *by way of* it is still not said, nor the order of knowing, seeing and entering. "Entered into" is
    `AttainsKrishna`.
91. **"By single-minded devotion" (11.53–54) is read both ways:** it suffices, then or later, and nobody sees the form
    without having had it. So Arjuna had it before the vision.
92. **Seeing the form is not yet the goal.** Arjuna's fear and lack of peace (11.24) are an event of the story, but a
    premise here, because they show this. "This delusion of mine has departed" (11.1) is data: taken as all delusion it
    would leave him without desire already (`bg_11_1_if_all_delusion`).
93. **What Arjuna sees is a form, not Krishna's Self,** which by 2.25 is never manifest. What the form is, is left open.
    No body of 2.28 can be "infinite, primeval" (`no_body_is_always_there`).
94. **The creatures who gaze at the form (11.20–23) are part of what Arjuna saw.** If they all saw it in the sense of
    11.53, everyone would be released at some time (`if_all_creatures_saw_the_form`). "No one other than you" (11.47–48)
    is about the past and about study, gifts and rites, not about ever. (That it cannot mean "ever" was provable only while every devotee was promised the sight; see decision 221.)
95. **Showing the form to Arjuna is not partiality** (`showing_the_form_is_not_partiality`), as with decision 77 and 9.29.
96. **"You pervade everything; thus You are all" (11.40) is left out.** It cannot mean being the same thing as what is
    pervaded (`bg_11_40`), and applied to Selves only it would give one Self (`bg_11_40_one_self`). Open until chapter
    13, like decision 78.
97. **"The supreme Abode" (*paraṁ dhāma*, 11.38) still does not link `AtHighestGoal` and `AttainsKrishna`** (decisions 58
    and 78). It is the third verse that speaks for the link: here Krishna *is* the abode. To be decided at 15.6.
98. **11.55 is proved from devotion alone,** as 9.34 was. Working for Krishna and being free from enmity are not
    encoded. Freedom from enmity cannot mean not fighting, since 11.34 says "Fight!". Compare 12.13.

From chapter 12. All are accepted by the project author.

99. **The Unmanifest of 12.1–5 is the second one of 8.20–21,** since the three words *avyakta*, *akṣara* and *gati* are the same.
    So "the Goal" of 12.5 is `AtHighestGoal`. 12.4 says that its meditators attain Krishna, 12.5 that they reach the Goal.
    It is the fourth verse that speaks for linking the two (decisions 58, 78 and 97), and the strongest so far, because of "Me
    *alone*". The link is still not made: 12.4–5 speak of these people only. Left for 15.6. The marks of 12.3 fit every Self
    (`bg_12_3`), so which Reality it is stays open too (decision 56).
100. **"Without delay, the deliverer" (12.7) says who delivers, not how soon.** New beyond 7.23 is `DeliveredByKrishna`. Being
     delivered "from the sea of the world" is being released, so here no bridge is needed. "Without delay" is "then or
     later", as in 5.6 and 9.31. The stronger reading, no birth in between, would release whoever dies in this state there and then
     (`bg_12_7_if_without_rebirth`); it is the question left open at 8.5 (decision 52). Delivering is not partiality
     (`delivering_is_not_partiality`), nor real agency (`the_deliverer_is_not_an_agent`).
101. **"The most perfect yogis" (12.2) need not have yoga yet.** The word is that of 6.47, which asked for yoga; 12.2 does not. If
     they had it, they would be released already, and 12.7 would leave nothing to deliver them from
     (`bg_12_2_if_already_yogis`). *Nitya-yukta* follows the English, as in decision 72.
102. **"The struggle is greater" (12.5) is not a premise,** because the logic has no degrees of difficulty. What can be shown is a
     difference in what the paths ask. Nobody who still desires can meet the conditions of 12.4 (`desire_bars_the_unmanifest`);
     those of 12.6–7 are open to such a person (`Model.deliverance_model`). The two groups are not closed to each
     other (`the_two_groups_meet`).
103. **"You" in 12.8–10 is anyone,** through `interp_bg_12_you_is_anyone`. Arjuna's release is certain already
     (`arjuna_will_be_released`), so for him alone the ladder would add little. "Unable" is not encoded: each step is shown with what
     it leads to, whether or not one could do more. 12.9 is advice, read as implying that constant practice does lead to
     Krishna. Nobody is excluded, but nothing says that everyone takes a step (`Model.off_the_ladder_model`).
104. **From renouncing results, peace follows at once (12.11–12).** With 2.66 and chapter 6 this means: yoga, no desire and release,
     at once (`bg_12_12`). So the last rung, for those unable to do the rest, is not the lowest. This agrees with decision 29. It
     requires the controlled mind of 12.11. "Resort to the Yoga for Me" is left out: in the Sanskrit it can belong to the advice or to
     what one is unable to do, and 12.12 ascribes the peace to the renunciation alone.
105. **12.12 is a ranking, and it ranks ways of practice, not persons.** Read of persons, with the Knowledge of 4.34–39, the devoted
     man of Knowledge would be above himself (`the_knowledge_of_12_12_is_not_ranked_by_persons`). Which knowledge is meant is not
     said. It does not clash with 4.38, for renouncing results brings Knowledge if keeping up karma-yoga perfects one in it (`renouncing_results_brings_knowledge_if`). The other
     reading, a chain of causes, has one translator for it and is not encoded.
106. **"You will dwell in Me" (12.8) is `AbidesInKrishna`, for good.** 9.29 gives the same to a devotee while he adores. 9.5, "neither do
     the beings dwell in Me", is about bodies (`dwelling_in_me_is_not_9_5`). "Hereafter" is not read as "after death".
107. **"Perfection" (12.10) is not said to be attaining Krishna,** because 18.50 speaks of one who has it and *then* attains Brahman.
     For Arjuna 9.28 adds the attaining (`bg_12_10`); for others it is not claimed.
108. **The marks of 12.13–19 suffice for being dear, and those of 12.13–14, 12.17 and 12.18–19 belong to one already released.** They
     repeat the marks of 2.55–57, 5.3, 5.18–20 and 6.7–9. For 12.15 and 12.16 release does not follow. All the marks of a
     sentence are kept as conditions; 18 that have no earlier word are names only (`Trait`).
109. **The marks are not required for being dear.** The people of 12.20 still seek them and are "very dear"
     (`the_marks_are_not_required`, `Model.seeker_is_very_dear_model`). 12.15 does not mention devotion, so none is required there.
     Neither "dear" nor "very dear" is the partiality that 9.29 denies (`very_dear_is_not_partiality`).
110. **Hating no one does not mean not fighting (12.13; compare 11.55, 12.17–18).** If the battle falls to Arjuna and he has these marks, he
     *does* fight, since refusing would come from desire (`hating_none_he_fights`). `Model.dear_warrior_model` has an Arjuna with all
     the marks who fights and wins.
111. **"Has renounced every undertaking" (12.16) is not doing nothing,** given 3.5 (`renouncing_undertakings_is_not_inaction`), and does
     not keep Arjuna from the battle (`undertakings_renounced_he_fights`). What it does mean is left open until 14.25. It is linked neither
     to `RenouncesActions` (5.2) nor to 4.19.
112. **"Homeless" (12.19) is a name only,** neither taken literally nor explained away. For Arjuna it cannot mean having no realm
     (`homeless_is_not_without_a_kingdom`).
113. **"Very dear" (12.20) does not rank these people above those of 12.13–19.** The verse gives them a stronger word, and says no more.

From chapter 13. Decision 114 was made by the project author. All the others are accepted by the project author.

114. **One Self or many stays open for good, not only until chapter 13.** 13.3 is encoded as it stands: Krishna's Self is the knower in
     every body. By 13.2 a person's Self is the knower of the person's own body. If a body had only one knower, everyone who ever has a body
     would have Krishna's Self (`bg_13_3_one_self`); if someone's Self is not his, that body has two knowers
     (`two_knowers_if_many`). No verse states which. That a body has only one knower is all that is missing, if it has no knowers beyond
     those two verses name (`bg_13_3_exactly_what_is_missing`). Both answers are consistent (`Model.one_knower_model`,
     `Model.two_knowers_model`). 13.17 is about Brahman (`bg_13_17_one_self`), and 13.34 has one sun but also one field. So 5.7, 10.20 and
     11.40 also stay left out. In Gambirananda's English "the Knower" leans toward one Self. 15.7, 15.16–17 and 18.20–21 are still to
     come.
115. **The "immortality" of 13.13 and the "overcoming death" of 13.26 are release,** through `interp_bg_13_immortality_releases`. They
     cannot be the Self's own deathlessness, which by 2.20 everyone has. Both verses are read as speaking of one thing.
116. **Knowing the field and its knower (13.3) is the Knowledge of 4.34–39,** in one direction. Then 13.35 needs no premise, since 5.16
     says that Knowledge reveals the Supreme (`bg_13_35`). Knowing the "distinction" (13.35) is read as the same knowing.
117. **The list of 13.8–12 "is Knowledge" literally: whoever has all the marks has Knowledge now.** With 2.61 this person is even released
     (`bg_13_12_released`), so the list describes the end of the path, as decision 108 found for 12.13–19. "Ignorance is what is other than
     this" is left out: it would make everyone who does not love solitude ignorant (`if_the_rest_were_ignorance`).
118. **"Non-injury" (13.8) does not forbid the battle** (`harming_none_he_fights`), as decision 110 for "hates no one".
119. **The "soul" (*puruṣa*) of 13.21–22 is the person, not the Self (*ātman*).** It experiences the qualities, is attached to them and is
     reborn, while by 13.32 the Self is not tainted (`attachment_is_not_a_taint_of_the_self`). Experiencing is not attachment
     (`experiencing_is_not_attachment`). "Cause" is read both ways, and at life's end (decision 51): those attached are reborn, and only
     they.
120. **Which Reality "that which is to be known" (13.13–18) is, stays open,** like the Unmanifest (decisions 56 and 99). Some of its marks
     fit every Self, others were said of Krishna (`the_marks_of_the_knowable`). "Neither being nor non-being" does not use the words of
     2.16 (`beginningless_is_not_unreal`).
121. **"The supreme Person in this body" (13.23) is proved of Krishna,** as 8.22 calls him so. "In this body" is not containment, which 9.4
     denies (`bg_13_23`). Whether it is also each one's own Self is open.
122. **"However he may live" (13.24) is not a license.** By life's end such a person neither desires nor sins (`bg_13_24`). Release before
     then is not claimed. Knowing the Person and Nature is not said to be the knowing of 13.3.
123. **13.25 names ways that lead to seeing the Self, and 13.26 one that needs no knowing at the start.** "Some realize" is read as: the way
     has led someone there (decision 221). Karma-yoga stands beside the others. The four are not ranked.
124. **"Injuring the Self by the self" (13.29) is a word of its own.** It cannot be destroying the Self, which nobody can do
     (`injuring_is_not_destroying`). It is not identified with being one's own enemy (6.5–6).
125. **"The Self does not act" (13.30, 13.32) holds of every Self and excuses no one.** `SelfDoes` is about the Self, `ReallyDoes` (4.13,
     4.20) about the person. If Arjuna does not fight, his Self still does nothing, and he sins and is bound
     (`the_self_as_non_agent_excuses_no_one`).
126. **Seeing all rooted in the One (13.31) gives being in Brahman, at once,** and so release while living (decision 27). What "the One" is,
     is not said.
127. **"He sees indeed" (13.28, 13.30) is not a premise.** It says that what he sees is so, and that is proved
     (`bg_13_28`, `bg_13_30`).

From chapter 14. All of these are accepted by the project author.

128. **Being bound by a quality (14.5–9) is the attachment to the qualities of 13.22,** through `interp_bg_14_binding_is_attachment`. It
     gives the central result: for anyone with a body, at life's end, being released and being beyond the qualities are the same thing
     (`release_is_transcending`). Without it, chapter 14 does not say what being bound leads to.
129. **Whoever has gone beyond the qualities is released at once (14.20),** while still living, as decision 27 has it for being in Brahman.
     Old age is not encoded, since someone still in the body goes on ageing. This is not neutral between the schools.
130. **14.14, 14.15 and 14.18 speak of life's end,** as decisions 51, 61 and 62. What counts is the quality that predominates at that
     moment. For 14.18, "those who conform to sattva" could also mean people of a sattvic life; that reading is lost. Dying in sattva is no
     way out: such a person is born again (`bg_14_14`). "Going down" is not the deplorable end that 9.31 rules out for devotees
     (`going_down_is_not_the_deplorable_end`).
131. **Unswerving devotion leads beyond the qualities then or later (14.26).** If at once, the devoted sinner of 9.30 could not exist
     (`if_devotion_transcended_at_once`). "Becoming Brahman" is a word of its own (`FitForBrahman`), to be looked at again with 18.53, and
     14.27 is data.
132. **Two exceptions are ours.** While living, what the qualities do is said of those not beyond them (14.5, 14.9, 14.16, 14.17: for
     tamas). At death, it is said of those not released (14.14, 14.15, 14.18). For 14.15 the exception is forced by 2.51 if 14.22 is
     to hold of someone dying (`death_in_rajas_needs_an_exception`); for the others it is caution.
133. **It is the person who is bound, not the Self,** although 14.5 calls the one bound "immutable". By 13.32 the Self is not tainted
     (`bondage_is_not_a_taint_of_the_self`). As decision 119.
134. **The signs of 14.11–13 *appear* in someone; that is not yet what the person is.** Delusion appears in one beyond the qualities (14.22), who
     is not deluded (`delusion_appearing_is_not_being_deluded`). The light of sattva is not the Knowledge of 4.34–39, or one sattvic
     moment would end all desire for good (`the_light_of_sattva_is_not_Knowledge`). And not all delusion is of tamas
     (`not_all_delusion_is_of_tamas`).
135. **Sattva binds without desire (14.6).** Clinging to happiness and to knowledge is not the desire of 3.37, which comes from rajas
     (`clinging_is_not_desire`).
136. **"Identity with Me" (14.2) is read as attaining Krishna.** *Sādharmya* means having the same nature. If it meant having the same Self, every
     devotee would have had Krishna's Self all along (`bg_14_2_one_self`). Who attains is not born again and does not suffer at dissolution.
137. **The womb and the seed (14.3–4) need no premise.** The "great *Brahman*" is read as Nature, as 14.5 suggests, and then 7.6 and 13.27 say it
     already (`bg_14_4`). What the seed is, is not said. Placing it does not make Krishna an agent (4.13).
138. **The marks of 14.22–25 suffice, in one direction, and do not forbid the battle.** Whoever has them all is beyond the qualities, in Brahman,
     steady and free now (`bg_14_25`). It is not said that whoever is beyond the qualities shows them all. "Sitting like one
     indifferent" and "has renounced all undertakings" are not inaction (`sitting_unmoved_is_not_inaction`), and Arjuna fights
     (`beyond_the_qualities_he_fights`, `Model.beyond_the_qualities_model`), as decisions 110 and 111.
139. **Seeing "none other than the qualities as the agent" (14.19) is the knowing of 3.28,** and "My nature" (*mad-bhāva*) is attaining
     Krishna, as in 4.10. What is "superior to the qualities" is not said.
140. **14.20 confirms the bridge of chapter 13 only in part.** It gives immortality and freedom from birth to the same person, but does not say that
     whoever is immortal has gone this way. So chapter 13 keeps its bridge (`bg_14_20`, `Model.immortality_model`).
141. **Going beyond the qualities does not stop them.** They go on acting in such a person, and their signs appear (`bg_14_22`), as 7.14 was read.

Corrections in chapter 3 after chapter 14, from comparing chapters 2 to 4 with the Sanskrit. Decided by the project author.

142. **3.43 is a command, "slay the enemy, desire", not a report that it vanishes.** It is now read as: for one who knows the Self beyond the
     intellect and is steadfast, desire ends *then or later*. The first encoding said at once. So `Ch03.bg_3_43_victory` now speaks
     of a later time, and `Ch06.bg_6_18_knower` needs the mind to stay controlled and at rest in the Self.
143. **3.31 speaks of those who follow the teaching *constantly* (*nityam*).** The English omits the word, and the first encoding asked for a
     single moment. Now it must be followed from then on (`bg_3_31`, `Ch05.bg_5_10_teaching`).
144. **Janaka and others *attained* perfection by action (3.20).** Only the summary changed.

145. **Reaching the highest Goal is the same as attaining Krishna.** Decided by the project author at 15.6, after decisions 58, 78, 97 and 99 had left it open. No verse says it outright, so it is
     a bridge, `interp_bg_15_goal_is_attaining_krishna`, and `Model.goal_link_is_an_assumption` shows that neither direction follows from the other premises. All paths now have one end
     (`all_paths_have_one_end`). It is not neutral: it fits Advaita, and not Ramanuja's reading of 8.21 and 15.6. Chapters 6 to 14 do not use it. It says nothing about one Self or many.
146. **The "state" (15.4), "that undecaying state" (15.5) and "My supreme abode" (15.6) are the highest Goal of 8.21**, which has the same words. So "they do not return"
     needs no new premise, and gives release only at life's end or without a body (`bg_15_6`).
147. **What the immutable of 15.16 is, is not said.** "Maya" in the English is commentary. It cannot be whatever has the marks of 12.3, or Krishna's own Self would belong to it
     (`the_immutable_is_not_that_of_12_3`). That the mutable is "all beings" is read of bodies, as in 7.6 and 9.4.
148. **"Has done what was to be done" (15.20) means nothing left to do for oneself, the *kārya* of 3.17.** The same verse calls such a one wise, and by 3.25 the wise still ought to act.
     So it does not excuse Arjuna (`understanding_does_not_excuse_arjuna`). It is read as then or later.
149. **"A part of Mine" (15.7) is a word of its own, and no fragment.** By 2.24 every Self pervades everything (`a_part_is_not_a_fragment`). That the part *is* the whole Self would give one Self,
     that it is *other* than the whole would give a Self other than Krishna's (`bg_15_7_one_or_many`). Neither is assumed. Krishna is left out, as in 7.5.
150. **15.8 is read of the passage from one body to the next, at life's end.** The senses and mind go along. "The master" is the soul, not God. The released obtain no new body, so no exception
     is needed. It is the person who departs; the Self, being everywhere, does not move (`departing_is_not_moving_away`).
151. **15.19 supports the bridge `interp_bg_7_knowing_krishna_is_knowledge`, and does not discharge it.** Missing are that knowing Krishna in truth is knowing him as the supreme Person, and that
     being all-knowing is having the Knowledge of 4.34–39 (`knowing_krishna_is_knowledge_if`). That the bridge cannot be proved in some other way was not shown.
152. **15.4 tells the detached to seek; it does not report that they do.** The tree is an image, and what cuts it is detachment, so the condition is "attached to nothing". "I take refuge" is read as the seeker's
     own thought. It then follows from 9.32 that whoever seeks so arrives (`bg_15_4`). Krishna is not told to seek.
153. **Experiencing objects (15.9) is not desiring them.** Otherwise nobody released could experience anything (`experiencing_is_not_desiring`). The verse is read as: whoever experiences an object does it through one of the six.
154. **"The eye of knowledge" (15.10) is that of 13.35, and the yogis of 15.11 are those who strive and have yoga.** Of "unprepared self" is not identified with lacking control of the mind (6.36). Such strivers do not see the soul now,
     and still reach the Goal by 6.45. Seeing the soul is not identified with seeing the Self (6.20).
155. **"From Me come memory, knowledge and their loss" (15.15) is read like 10.5.** He does not hand them out, is no real agent and is not partial; the loss comes about through the person's own desire, 2.62–63
     (`bg_15_15_loss`). "Seated in the hearts of all" is proved from 13.3 and 2.24.
156. **"Different" (15.17) means that what belongs to the supreme Person belongs to neither of the other two.** It does not say that a person's Self belongs to one of those two. That would give many Selves
     (`bg_15_17_many_selves`); that "the supreme Self" is everyone's Self would give one (`bg_15_17_one_self`).
157. **"All-knowing" (15.19) is a word of its own, and less than knowing Krishna as he knows himself** (`all_knowing_is_not_comprehending`). "With his whole being" is encoded as adoring him, not as adoring him alone.
158. **"Undeluded" (15.5, 15.10, 15.19) is the `Deluded` of 2.63 and 10.3, denied.** All the marks of 15.5 are kept as conditions.
159. **The mutable and the immutable are not ranked against each other.** 15.18 says only that Krishna is beyond the one and higher "even" than the other.

160. **Whether the demoniac are lost forever (16.19–20) stays open.** Decided by the project author. *Ajasram* is "unceasingly", and *mām aprāpyaiva* "not having reached Me at all";
     neither says "never". Encoded are the demoniac births at every demoniac death, and going lower; that one does not reach Krishna *while one is demoniac* is proved
     (`bg_16_20_not_reaching`). "Never" would shut such a person out from devotion, refuge, Knowledge and 16.22 for good (`if_lost_forever`). Both readings fit
     (`Model.demoniac_later_freed_model`, `Model.lost_forever_model`).

161. **Being born to a nature (16.3–6) does not settle one's end.** `BornTo` is kept apart from having the nature now, and no premise ties birth to the end. If it did, nobody born to the
     demoniac nature could ever turn (`if_birth_settled_the_end`).
162. **The divine nature is *for* liberation (16.5).** An earlier version had release come then or later; see decision 221. The demoniac is for bondage: bound as long as one is so, which is proved (`bg_16_5_bondage`).
163. **The lists of 16.1–4 describe; they are no test.** Each quality comes to one so born, then or later. That one must have them all, or all at once, is not said. "Ignorance" (16.4) is `Ignorant` (5.15).
164. **The demoniac are the evildoers of 7.15.** This is the bridge of the chapter. Through 9.12 it makes those who disregard Krishna demoniac too. What 16.7–18 say is taken to hold of everyone who is demoniac, as long as
     he is so.
165. **"Lost self" and "ruinous to the self" (16.9, 16.21) are of the person,** the ruin of 2.63 and 3.32. The Self is indestructible (`bg_16_9`, `bg_16_21`).
166. **The gates are the only ways into hell, not a sentence.** Whoever falls in does so through desire, anger or greed. If an open gate at death meant hell, and hell the deplorable end, no devotee could
     die desiring anything (`an_open_gate_is_not_yet_hell`). Hell is not identified with `DeplorableEnd`, and a birth follows it (`bg_16_19`).
167. **They hate Krishna "in their own and others' bodies" (16.18).** He is the knower in every body (13.3) and hates none. Whose Self he is there is not said.
168. **"I cast" (16.19) is a word of its own.** It is no real agency (4.13), partiality (9.29) or assigning of results (5.14) (`casting_is_not_hating`).
169. **"Freed from these three gates" (16.22) means from then on.** One moment without desire is not enough, since one may die so and be born again (14.14). "One should forsake" (16.21) is an ought.
170. **16.23 speaks of the time one casts scripture aside and acts from desire.** It does not say that such a person never attains perfection.
171. **16.24 does not say that scripture enjoins the battle** (`Model.scripture_silent_model`). *If* it does, Arjuna ought to fight (`bg_16_24`), and that it does not forbid it is proved
     (`scripture_does_not_forbid_the_battle`). The criticism of 2.42–46 is of rites done for enjoyment, not of scripture as a guide to what ought to be done; one can follow it without being such a
     ritualist (`Model.divine_warrior_model`). Which texts are scripture is not said.

172. **What becomes of those who cast scripture aside but have faith (17.1) stays open.** Decided by the project author. Encoded is only what the verses settle: such people's faith shows in whom they sacrifice to, and if they desire anything they are under rajas and have no perfection
     (`bg_17_1`). Of those who desire nothing the premises say nothing; they can be perfect or not (`Model.scripture_question_is_open`). Either way their sacrifice is in none of the lists of 17.11–13
     (`faith_without_scripture_is_in_no_list`).
173. **The faith of 17.2–3 is not the `Faithful` of chapter 4.** By 17.3 everyone has the first; by 4.40, 17.13 and 17.28 some lack the second (`if_every_faith_were_faithful`).
174. **Whether one's faith is fixed by birth is not said, and it is not the quality of the moment.** "Born of one's own nature" does not say that it cannot change (`Model.faith_by_birth_is_open`; compare decision 161).
     If it were the quality that predominates now, nobody could worship the gods out of desire (`if_faith_were_the_quality_of_the_moment`).
175. **Whom one worships shows what one's faith is (17.4).** Since decision 226 this is proved from the literal reading. The converse would make every devotee of Krishna sacrifice to gods or spirits (`if_everyone_sacrificed_by_his_faith`).
     `SacrificesTo` is not the `ResortsToOthers` of 7.20, which comes of desire and so of rajas. A devotee goes beyond the qualities whatever his faith (`the_devotee_goes_beyond`).
176. **Of demoniac *resolve* (17.6) is not said to be of demoniac *nature*.** What the stronger reading adds is `if_the_resolve_were_the_nature`. "Torment Me in the body" describes the person's deed; nothing touches the Self,
     and whose Self he is there is not said (`tormenting_does_not_touch_the_self`).
177. **People like the food of their kind (17.7–10), but liking a food does not show one's kind.**
178. **The kinds of sacrifice, austerity and gift are definitions, of one deed at one time.** Each list is read whole, so a mixed deed has no name. "Not seeking the result" is of that deed only. So a sattvic deed is not yet
     release (`Model.sattvic_deed_is_not_release_model`); seeking no result of *any* act, in doing one's duty, is (`bg_17_11`).
179. ***Yukta* in 17.17 is "steadfast in it", not the `Disciplined` of chapter 2.** Otherwise only the released could practice sattvic austerity (`if_steadfast_meant_disciplined`).
180. **Serenity and self-restraint (17.16) are those of 2.61–65,** which bring steady wisdom and release, restraint at once and serenity soon (`serenity_and_restraint_steady`). So each part of the austerity is taken by itself.
181. **Aspiring to liberation (17.25) is neither seeking a result nor a desire.** The verse itself denies the first (`aspiring_is_not_seeking_a_result`). The second would put every such person under rajas (`if_aspiring_were_desire`).
182. **What 17.27 calls *sat* is what is done with faith.** 17.27 does not say so, but 17.28 calls everything done without faith *asat*; without the condition the two would imply that nobody is steadfast without faith. *Tad-arthīya* is
     "meant for these", as in the data; some read "meant for That", for God.
183. **"Of no use here or hereafter" (17.28) is said of the deed, not of release.** So 6.1 still holds: whoever does his duty without seeking any result is released (`bg_17_28`). The stronger reading would mean that such a person always has
     faith (`if_nothing_without_faith_freed`). *Asat* of a deed is not the *asat* of 2.16.

184. **Arjuna's argument is a named structure, and none of it is a premise.** *Decided by the project author.* Each step has a name (`Step`) and an exact meaning (`Claim`); only the events are premises, among them that
     he held these views (`bg_1_31`). As truths they would clash with 2.31 and empty 2.38; as data alone, Chapter 18 would have nothing to answer.
185. **Whether the killing is a sin: denied only for one who fights with equanimity (1.36, 1.45).** 2.38 has that condition, and by 3.37 sin comes of desire. No verse of chapters 2 to 17, as encoded, says that the killing is sinless in itself, and
     `Model.greedy_warrior_model` shows that nothing implies it. "Out of greed" (1.45) is left standing. "Only sin" (1.36) is read as: whenever he fights this battle, he sins.
186. **The chain about the family (1.38–43) is never answered in chapters 2 to 17.** Krishna does not come back to the family, the women or the forefathers. Nearest is 11.32: the warriors fall even without him. The chain as a whole fails for one
     who fights free of desire, anger and greed (`the_chain_breaks`), but which link fails is not said (`Model.family_chain_is_open`).
187. **"I see no good" (1.31) and "more beneficial" (1.46) are read with the word "better" of 2.31.** 1.31: the battle is not better for him than anything else. 1.46: being killed is better for him than the battle. *Kṣemataram* is strictly "safer" or
     "more beneficial"; if it were another kind of good than *śreyas*, 2.31 would not answer 1.46 directly, and 2.33–34 still would in part.
188. **His indifference (1.32) is not the detachment of chapter 2.** It may be true that he wants none of the three things he names. But if he does not fight, he desires something else (`bg_1_32`). What it is, is not said.
189. **The pity of 1.27 is not the compassion of 12.13 and 16.2.** The words differ (*kṛpā*; *karuṇa*, *dayā*). Here it comes with sorrow; there with control and being the same in sorrow and happiness. That he lacks compassion is not said.
190. **Laying down the bow (1.47) is not yet refusing the battle.** 2.33 is a warning. If it were, he would be sinning at that moment (`if_this_were_already_refusal`).
191. **1.44 is hearsay,** and kept apart (`HasHeard`). Only that such men dwell in hell is stated: neither "inevitable" nor "for an indefinite time" is encoded. So decision 160 stays open.
192. **1.41, on the women of the family, is Arjuna's claim and not the Gita's teaching.** 9.32 names women among those who reach the highest Goal, without any exception; `refuge_is_open_to_the_ruined` uses that for the whole family. It does not
     refute 1.41.
193. **The links of the chain are read as "leads to, then or later", for any family.** Not as "at once", and not as only likely.
194. **"How can we be happy?" (1.36–37) is read as: once he has fought, he is never happy again.** It is denied for one who controls his senses and renounces mentally (5.13).
195. **Duryodhana's words (1.3–11) are recorded under Sanjaya,** who reports them; `Core.lean` has no such speaker and was not changed. Which army is the stronger (1.10) and any link of *dharma-kṣetra* (1.1) with 13.2 are left open.

196. **One's own duty is never the source of a sin (18.47).** *Decided by the project author.* The verse has no condition, so neither has `bg_18_47`; but it is said of the deed (`SourceOfSin`), and not that the person cannot sin meanwhile. So a
     greedy warrior still sins, through his greed, and 1.45 stands. If it excused everything, 1.45 would be false whenever he fights greedily (`if_18_47_excused_everything`); if it held only without desire, it would add nothing (`without_desire_no_sin`).
197. **What "having given up all *dharmas*" means stays open (18.66).** *Decided by the project author.* It is not refusing the battle: that would be the tamasic giving up of 18.7, and a sin by 2.33 (`giving_up_dharmas_is_not_refusing`). Of the four readings, this is the one where the
     Sanskrit has a real tension: 18.48 forbids giving up (*na tyajet*) what is one's own *karma*, and 18.66 speaks of having given up (*parityajya*) all *dharmas*.
198. ***Sannyāsa* and *tyāga* have two definitions (18.2), not said to be one.** *Decided by the project author.* 18.12's *sannyāsin* is set against the non-*tyāgin*, and is read as the *tyāgin* of 18.11.
199. **18.73 is an event, at one moment.** *Decided by the project author.* Then he has no delusion and no doubt, and he fights. That it lasts is not said (`if_it_lasted`). 11.1 has "*this* delusion", and so stays data (decision 92).
200. **Whose words count.** *Decided by the project author.* Krishna's words can be premises about how things are; Arjuna's tell us only about Arjuna, whether said before the teaching or after. One earlier premise rested on Arjuna's words, `Ch10.Textual.bg_10_15` ("You
     alone know Yourself"). Krishna says nearly as much in 10.2 and 7.26. Since decision 225 the premise rests on those.
201. **"Not proper to give up" (18.7) is read as an ought, for everyone.** 3.8 was said to Arjuna and 3.25 of the enlightened.
202. **"The fruit of *tyāga*" (18.8) is read as the peace of 12.12.** The verse does not say what the fruit is.
203. **18.40: the qualities are *present* in every embodied being.** That nobody is *beyond* them (14.20–26) is not said. Otherwise nobody could die released (`present_is_not_binding`).
204. **One's own duty is *niyata* (18.47), and so obligatory in the sense of 3.8 and 18.7.** *Svabhāva-niyata* is "set by one's own nature"; that the same word means the same thing is our reading. It proves a bridge of chapter 3.
205. **18.17 keeps both its conditions,** no sense of being the agent and an untainted intellect. "He does not kill" is `¬ ReallyDoes`, as in 4.20. Sinlessness is derived, and is no license (`no_license`).
206. **The agent (18.14) is one of five causes, and what it is, is not said.** It is not the Self, by 13.32. 18.16 faults seeing the Self *alone* as the agent; it does not say that the Self has no part.
207. **The threefold lists are definitions, read whole.** Mixed cases have no name, as in chapter 17 (decision 178). They are not linked to the quality that predominates in the person.
208. **18.20–21 say what each knowledge sees, not that it is so.** So one Self or many stays open (`bg_18_20_one_or_many`, `Model.still_one_or_many`). The order of rank leans toward one. Sattvic knowledge is not said to be the Knowledge of 4.34–39.
209. **The duties of 18.41–44 are "natural"; birth is not mentioned there.** 18.41 traces them to the qualities. *Sahaja* in 18.48 can mean "born with one" or "innate". We tie them to one's order (`OfVarna`), and do not say how one comes to belong to it. Nor do these verses say that
     scripture enjoins the battle (decision 171).
210. **18.49–55: perfection, Brahman, supreme devotion, knowing, entering, each "then or later".** The last two are derived. Since devotion to Krishna alone leads to Brahman (14.26) and Brahman to supreme devotion, neither is only a means (`devotion_and_brahman`).
211. **Grace is a word of its own (18.56, 18.58, 18.62, 18.73).** That release comes by grace *alone* is not said. It is not partiality (`grace_is_still_not_partiality`).
212. **18.59–63 can all hold.** If he resolves out of egoism not to fight, he fights later all the same, helplessly; if he is in yoga, he fights without sin. So what is left to him is with what mind. How the Lord's turning (18.61) and the
     choice (18.63) go together is not said.
213. **"I will free you from all sins" (18.66) was read as: from some time on he sins no more.** Replaced by decision 223. It grants that he has sins, and does not say that this battle is one. For anyone, refuge brings at least a time without sin (`refuge_ends_sin`).
214. **The battle is still before him at 18.73** (`interp_bg_18_battle_still_before_him`). This is the only bridge of the chapter.

### After the comparison with the seven translators

See `TRANSLATIONS.md`. The project author decided that these be corrected, and that a reading be judged by how it fits the whole and not by an earlier acceptance. The project author
accepted 215 and 216 after seeing each with its Sanskrit, and 217–224 all together.

215. **Four slips corrected.** 5.14, the Self creates no *actions* (*karmāṇi*), not "objects of desire". 2.44, those who delight in enjoyment *and* are carried away by the flowery speech. 2.65, the serene are *soon* steady.
     6.15, the *peace* abides in Krishna (`HasPeaceInKrishna`), not the yogi. **Accepted by the project author.**
216. **3.9 and 4.23 speak of sacrifice, not of God.** `ForSacrifice` is a word of its own, kept apart from `ForGod` (3.30, 9.27, 18.46). No verse says that whatever is done for sacrifice is done for Krishna, though 9.24 comes near. So "the unbound offer all to
     Krishna" now holds only given that link (`Ch09.unbound_offers_all`). **Accepted by the project author.**
217. **2.51 names the wise; it does not make them.** The premise is split: whoever has this wisdom and gives up results is one of "the wise" (`bg_2_51_wise`), and such people are freed from birth (`bg_2_51`). Together the two say exactly what the
     old premise said, so no result changes. What changed is that giving up results is no longer *described* as what makes one wise. **Accepted by the project author.**
218. **Attachment to action is not the same as seeking a result (3.29, 14.7).** It has its own word, `ClingsToAct`. The new bridge `interp_bg_3_clinging_binds` says that whoever is attached to an act is bound by action. No verse says so in these words; 3.9, 3.29 with 3.31,
     9.9 and 14.7 lean on it. The proofs that delusion, desire and sin exclude release now rest on it. "Unattached" (decision 14) now means attached to no act either, and 9.9 needs a premise that Krishna is not. Lost: that whoever thinks "I am the doer", or
     is under rajas, is *pitiable* (2.49). Now: he is bound.
     **The bridge is accepted by the project author.** It is a real assumption: `Model.clinging_bridge_is_independent` has a world where every other premise and bridge of chapters 2 to 18 holds and it fails. The narrower claim, that the *deluded* are bound, fails there too, for someone
     deluded in a moment of sattva who desires nothing and does everything for sacrifice. Without the bridge, 5.12 with 6.1 still bind whoever desires or sins while doing an obligatory duty (`Ch06.desire_binds_in_duty`, `sin_binds_in_duty`). Whether *everyone* who desires is bound without it is not settled. **Accepted by the project author.**
219. **Sins one still carries have a word, `BearsSin`; so does merit, `BearsVirtue`.** `FreeOfSin` means: carries none and incurs none. It is used in 2.50, 3.13, 4.36, 5.25, 6.27–28, 6.45, 7.28, 10.3 and 18.66. That Knowledge and the knowing of 10.3 take
     away past sins are premises, since the verses say so. How merit and sin are carried is not said. No model yet shows someone who carries a sin without incurring one at that moment. **Accepted by the project author.**
220. **4.38 speaks of one *perfected* in yoga.** Read as: whoever practices karma-yoga from then on without a break finds Knowledge in time. **Accepted by the project author.** Replaced by decision 231.
221. **"Can", "some", "many", "seek" and "is for" are no longer guarantees.** 4.10, 13.25 (three ways) and 11.54 ("can be seen"): it has happened to someone. 6.36 and 6.45: for one who keeps striving. 12.9 is advice; 8.8 says what practice leads to
     (`Ch12.bg_12_9`). 16.5: a nature is `MeantFor` its outcome. That devotees (7.23) and those who take refuge (9.32) are freed is untouched. Lost: `no_one_but_you_is_not_forever`, and release for whoever once strove. **Accepted by the project author.**
222. **"Alone" at 7.14, and 8.12 with 8.13.** *Mām eva*: refuge without resorting to other deities. 8.12–13 are one sentence, so its disciplines are conditions (`DepartsInYoga`). **Accepted by the project author.**
223. **18.66: Krishna frees him from all sins.** Refuge in him *alone*; then or later Arjuna is `FreedByKrishna` and `FreeOfSin`, past sins included. That he never sins again is no longer claimed, since the verse does not say it. "All *dharmas*" stays open (decision 197). **Accepted by the project author.**
224. **6.3: calm (*śama*) is the means for one who has ascended.** "Alone" is dropped, and with it the proof that the two stages exclude each other (`bg_6_3_stages`). **Accepted by the project author.**

### The six readings left open by the comparison

**Decisions 225–230 are accepted by the project author,** after each was explained to them.

225. **Nobody but Krishna comprehends him: now from Krishna's own words (10.2 with 7.26), not from Arjuna's (10.15).** This follows decision 200. `bg_10_2_alone` replaces `bg_10_15`. That Krishna comprehends himself is no longer a premise; nothing used it.
     10.2 names only gods and sages; that it holds of everyone is taken from "no one knows Me" (7.26).
226. **17.4 in its own direction: the sattvic sacrifice to the gods.** Read as: if one sacrifices to any of the beings named, it is to those of his own kind. That worship shows one's faith is now proved, for embodied beings (`worship_shows_faith`, with 17.2). It is
     stronger in one way: one person cannot sacrifice at one time to beings of two kinds. That everyone sacrifices to them is still not claimed.
227. **3.15 keeps the word *brahma*.** Only Gambirananda and Ramsukhdas have "the Vedas". It is not the supreme Brahman of 8.3, since it arises from the Immutable.
228. **6.7: the supreme Self is *composed* (*samāhitaḥ*), not "becomes manifest".** `SelfComposed` replaces `SelfRevealed`. No theorem changed in strength.
229. **4.35 stays: never deluded again.** "In this way" (*evam*) is left out. Delusion comes of ignorance (5.15), Knowledge destroys ignorance (5.16), and 2.72 has no such phrase.
230. **11.32 stays: those whom Krishna has "killed" fall in this battle.** *Pratyanīkeṣu* is most naturally the enemy's ranks. That *all* of them fall in this battle is not claimed, so this says less than the verse.

### After the second check of the wording

Three fresh readers compared the corrected premises with the Sanskrit and the translators again; see the end of `TRANSLATIONS.md`. The project author asked for all their findings
to be acted on, and accepted decisions 231–235.

231. **4.38: perfected in yoga, and no longer unbroken practice.** It has its own word, `PerfectedInYoga`. "In time" goes with *finds*. No verse up to there says that keeping up karma-yoga perfects one, so three results are now conditional on it:
     `Ch04.bg_4_33`, `Ch04.bg_4_42_rise` and `Ch12.renouncing_results_brings_knowledge_if`. 18.45 says that devotion to one's own duty brings perfection (*saṁsiddhi*); whether that is the perfection of 4.38 is not decided.
232. **13.25: someone *meditated* and came to see the Self.** That he practiced at every later time is dropped.
233. **9.9: Krishna is unattached to *those* acts, the projecting.** That he clings to no act at all is now proved, from 4.14 (nothing binds him) and `interp_bg_3_clinging_binds`. So one more theorem rests on that bridge, 30 in all, and the premise itself is used by none.
234. **6.27: rajas is *stilled* (*śānta*), not merely not predominant.** `RajasStilled` is a word of its own.
235. **Comments that claimed too much or left something out were corrected,** with no change in Lean: 2.50, 2.51, 3.13, 3.29, 4.10, 4.35, 5.14, 5.25, 6.7, 6.28, 6.36, 6.45, 7.28, 10.2, 11.32, 11.54, 12.9, 17.4 and the bridge `interp_bg_3_clinging_binds`.

## Where the schools differ

Notes only: nothing here is a premise, and no theorem depends on it. A row is added only when one
of our choices touches a real dispute between the schools. Their positions are simplified and
come from general background knowledge, not from `data/`, which has translations but no
commentaries. Check them against the commentaries before relying on them.

| Question | Verses | Advaita (Shankara) | Vishishtadvaita (Ramanuja) | Dvaita (Madhva) | Our encoding |
|---|---|---|---|---|---|
| Is there one Self or many? | 2.12, 4.35, 5.7, 6.29–32, 7.5, 7.18–19, 8.20–22, 9.15, 9.22, 10.20, 11.40, 12.3, 13.3, 13.17, 13.23, 13.31, 13.34, 14.2, 14.27, 15.7, 15.16–17; 18.20–21 | One; plurality is only apparent | Many and real, alike in nature, belonging to God | Many and real, distinct from God and from one another | Open, by decision of the project author (decision 114; before it 2, 26, 34, 40, 69, 78 and 96). What 13.3 lacks for one Self is that a body has only one knower: Advaita supplies it; the other two have two knowers in the body, God and the self. `one_knower_model` and `two_knowers_model` show that the premises fit either answer, and `still_one_or_many` that they do to the end. For 15.7 and 15.17 see decisions 149 and 156; for 18.20–21, decision 208 |
| Is release possible while still living? | 2.51, 2.72, 5.19–20, 5.26, 6.1, 7.17, 12.12–19, 13.12, 13.31, 14.20, 14.22–25 | Yes | Generally no; only after death | God may be seen directly while living; full release comes after death | Yes (decisions 27 and 41; by 7.17 the man of Knowledge is released at once; so are most of those described in 12.13–19, decision 108; and by 14.20 whoever has gone beyond the qualities, decision 129). **This is not neutral:** it leans toward Advaita |
| Is one who does his duty without depending on the result literally a renouncer? | 6.1–2, 12.11–12; 18.2–12; compare 5.2–3 | No; he is called one in praise. 18.12's *sannyāsins* are the monks. Formal renunciation goes with the path of knowledge | Yes; knowledge is contained in his action. (Adidevananda's 6.2 in `data/translation.json` adds "Jnana Yoga" and "Karma Yoga") | Yes, broadly: renunciation is giving up desire | Yes (decision 29), and by 12.12 whoever renounces results with a controlled mind is at peace, and so released, at once (decision 104). *Sannyāsa* and *tyāga* have two definitions (18.2), and 18.12's *sannyāsin* is the *tyāgin* (decision 198). **This is not neutral:** it leans away from Advaita, which reads 12.12 as praise |
| What is the "inaction" of 6.3? | 6.3; compare 3.5, 4.18 and 18.11 | Withdrawal from all works | Tranquility; works continue until the vision of the self is won | Not looked into | Not performing nothing, given 3.5 (decision 30). **This is not neutral:** it does not fit the Advaita reading if withdrawal is taken literally |
| In what sense is the man of Knowledge "the Self itself"? | 7.18; compare 7.17 and 7.19 | Literally: he is not different from God | God holds him to be as his own self, his support | As dear as his own self; the difference stays real | Krishna *regards* him so (decision 40). It says less than Advaita would, and excludes no reading. The translation, "the Self itself", leans toward Advaita |
| Does adoring God suffice for release, or is Knowledge needed in between? | 7.16–19, 7.23, 9.30–34, 10.10–11, 11.54, 12.6–8, 13.19, 13.25–26, 18.49–56, 18.62–66 | Devotion leads to release by way of Knowledge | Devotion, or taking refuge, is itself the means | Devotion, by God's grace | Every devotee is released, then or later (decision 39), and so is whoever takes refuge (decision 64). For the ever devoted, 10.10–11 add that wisdom given by Krishna leads them to him; whether it is the Knowledge of 4.34–39 is left open (decision 77). By 11.54 single-minded devotion also brings Knowledge, then or later, but release is not said to come by way of it (decision 90). 12.7 adds that Krishna himself delivers, and does not mention Knowledge (decision 100). So it fits all three; the wording of 12.7 suits the second and third best. 18.54–55 put devotion after Brahman and entering after knowing, and 18.56 names grace; no order of rank is said (decisions 210 and 211) |
| What mistake does 7.24 describe? | 7.24–25; compare 4.6–9, 9.11, 11.47 | Taking the formless supreme for one who has just become manifest | Taking the Lord, who descended by his own will, for an ordinary man born of karma | Not looked into | His forms appear, his Self never does (decision 48). **This is not fully neutral:** by 2.28, as encoded, those forms come and go like bodies, which does not suit schools that hold his form to be eternal |
| Which Reality is the second Unmanifest, "My supreme abode"? | 8.20–21, 12.1–5, 13.13–18; compare 10.12, 11.38, 15.6, 15.16–18 | Brahman, which is Krishna's own true nature | The individual self freed from matter; God is spoken of separately in 8.22 | Not looked into | Which Reality it is stays open (decision 56), but to reach it is to attain Krishna, by decision of the project author (decision 145). **This is not neutral:** it leans toward Advaita, and does not fit the Vishishtadvaita reading of 8.21 and 15.6 |
| Does everyone who is released go by the bright course? | 8.24, 8.26; compare 2.72, 5.19–20, 5.26 | No. It is for worshippers of the qualified Brahman, who are freed by stages; one with full Knowledge goes nowhere | Yes, it is the path of the released | Broadly yes | Not required (decision 55). **This is not neutral:** by 2.72 and 5.20 as encoded the established are released without it, which leans toward Advaita |
| How can all beings be in Krishna and yet not dwell in him? | 9.4–6; compare 7.12 | He has no real contact with them; in the highest truth there is nothing to be contained | They depend on him, but he does not need them, and he supports them by his will alone, not as a pot holds water | Not looked into | Two words, with the difference left open (decision 63), so it fits these readings |
| What is the "unwavering yoga" of 10.7? | 10.7 | Steadiness in full realization | The yoga of devotion. (Adidevananda's 10.7 in `data/translation.json` has "Yoga of Bhakti") | Not looked into | The *yukta* state of 2.66 and 6.2, then or later (decision 76). **This is not fully neutral:** it does not call that yoga devotion. Either way the end is release |
| In what sense does a "part" of Krishna sustain the world? | 10.41–42; compare 2.24, 15.7 | He has no real parts; it is said for our understanding | A fraction of his *power*. (Adidevananda has "a fragment of My power" where the others have "Myself") | Not looked into | Open, except that it is not a piece of his Self (decision 83) |
| In what sense is the soul "a part of Mine"? | 15.7; compare 2.24, 7.5, 10.42 | Only as if a part, like the space in a jar; in truth it is the whole | A real and eternal part, as an attribute is part of what has it; never the whole | A part in the sense of being like him and dependent on him; different from him. Check | Not a fragment that leaves something out, given 2.24; otherwise open (decision 149). **This is not fully neutral:** schools that hold the soul to be minute read 2.24 in another way |
| Who are the mutable and the immutable? | 15.16–18; compare 8.20–21, 12.3, 14.27 | Mutable: all created things. Immutable: Krishna's Maya, the seed from which they arise. (The data's "the one existing as Maya") | Mutable: the bound souls, joined to matter. Immutable: the released souls | Mutable: all beings with perishable bodies. Immutable: reported to be Lakshmi, his consort. Check | Bodies are mutable; the immutable is not identified, except that it is not everything with the marks of 12.3 (decision 147). It excludes none of these |
| Can anyone but Krishna know him fully? | 10.2, 10.14–15; compare 7.3, 7.26, 11.54, 18.55 | Not as a limited knower; in realization knower and known are one | No; he can be known truly, but not exhausted | No; only God knows himself fully | No other *person* can (decision 74). **This is not fully neutral:** it fits Vishishtadvaita and Dvaita more easily. It says nothing about Selves |
| What is it to "enter into" Krishna? | 11.54, 12.8; compare 8.11, 18.55 | Release: becoming one with him | Reaching him and living in communion with him | Entering his presence; the difference remains | `AttainsKrishna`, with nothing said about becoming one (decision 90). "Dwell in Me" (12.8) is `AbidesInKrishna`, again with nothing said about what it is (decision 106). It excludes no reading |
| Is Krishna's cosmic form real and lasting? | 11.4, 11.47; compare 2.28, 7.24 | A form taken through Maya; in the highest truth he is formless | Real, his own divine form | Real and eternal | Open (decision 93) |
| Which is better, meditating on Krishna or on the Unmanifest? | 12.1–7; compare 6.47, 7.17–18 | Those who meditate on the Unmanifest are the knowers, one with God already; devotion to the Lord is called best because it is easier, for those not yet fit | Devotion to God is higher; the Unmanifest is the individual self, a harder and lesser aim | Devotion; the Unmanifest is not the supreme Lord. (Which it is, not looked into) | The first are "the most perfect yogis"; both attain Krishna; the groups can overlap (decisions 99, 101 and 102). That the second path is lesser is not said. Fits either way |
| Do the marks of 12.13–19 and 14.22–25 describe a formal renouncer? | 12.16, 12.19, 14.25 | Yes: "homeless" and "renounced every undertaking" fit the monk established in Knowledge | No: such a person does his duty without attachment, to a home or to results | Not looked into | Not necessarily: a fighting Arjuna can have them all (decisions 110 to 112 and 138). **This is not neutral:** it leans away from Advaita |
| Who really acts, and who enjoys? | 13.21–22, 13.30–33, 18.13–17; compare 3.27, 4.13 | Neither belongs to the Self; both only appear to, through ignorance | The self is truly an agent and enjoyer; that it "does not act" means that action driven by the gunas is not its own nature | The self truly acts, dependent on God | The Self does not act and is not tainted; the person experiences and is attached (decisions 119 and 125). **This is not fully neutral:** taken without qualification, 13.32 fits Advaita more easily. In 18.14 the agent is one of five causes; which it is, is not said (decision 206) |
| Are the marks of 13.8–12 Knowledge itself? | 13.8–12 | Means to Knowledge, called Knowledge | Means to knowledge of the self | Not looked into | Whoever has them all has Knowledge (decision 117). It follows the wording, more strictly than either school |
| What do those of 14.2 attain (*sādharmya*)? | 14.2; compare 4.10, 14.19 | Identity: they become Krishna's own nature | Likeness: they come to share his attributes, and remain distinct | Likeness; the difference remains | `AttainsKrishna`, neither identity nor mere likeness (decision 136). It says less than each school does. The translation, "identity with Me", leans toward Advaita |
| What is the "great *Brahman*" of 14.3–4? | 14.3–4 | His Maya, or Nature, made of the three gunas | Unconscious Nature; the seed is the mass of souls | Reported to be Lakshmi, his consort. Check | Nature (decision 137). What the seed is, is left open. **This is not neutral** if the Dvaita reading is as reported |
| How is Krishna the basis of Brahman, and what is becoming Brahman? | 14.26–27; compare 5.24, 18.53–54 | One reality: the inner Self is the basis of Brahman, or Brahman without qualities of Brahman with qualities. Becoming Brahman is release | Brahman here is the released self, and Krishna is what it rests on | Brahman here is reported not to be the supreme Lord himself. Check | 14.27 is data. Becoming Brahman is a word of its own, not linked to `AttainsKrishna` or `OneWithBrahman` (decision 131). By 18.53–54 it comes to `InBrahman`, and supreme devotion follows (decision 210). Placing devotion after it suits the second and third more easily |
| What is the *brahma* from which action comes? | 3.15 | The Vedas | The body, or Nature. (Adidevananda's 3.15 in `data/translation.json` has "Brahman, i.e., the physical body") | Not looked into | Open: the word *brahma* is kept (`bg_3_15_brahma`, decision 227). Only that it is not the supreme Brahman is excluded, since it arises from the Immutable |
| Are some souls lost forever? | 16.19–20; compare 4.36, 7.15, 9.30–32, 16.22 | No; ignorance can end for anyone | Generally no; the Lord's casting them down is just, and can be read as correction. Check | Yes; some souls are bound for lasting darkness | Open, by decision of the project author (decision 160). It excludes no reading |
| Does one's nature at birth settle one's end? | 16.3–6; compare 9.32 | No | No | Broadly yes: souls differ in kind by nature. Check | Not said (decision 161). **This is not fully neutral:** the bridge of chapter 16 lets one who was demoniac become otherwise |
| What of those who cast scripture aside but have faith? | 17.1–6; compare 16.23–24, 17.13, 17.28 | They do not know the injunction and follow the custom of their elders with faith; their faith sorts them. Whoever knows it and rejects it falls under 16.23. Check | Acts outside scripture bear no good fruit; the three kinds are of faith within it, and 17.5–6 describe those outside. Check | Not looked into | Open, by decision of the project author (decision 172). It excludes no reading |
| Is one's faith fixed by one's nature? | 17.2–3; compare 16.3–6 | No; it comes from the impressions of past lives | No; it follows the mind, which can change | Broadly yes: it follows the soul's own inborn nature. Check | Not said (decision 174). It excludes no reading |
| Is killing in a righteous war a sin in itself? | 1.36, 1.45, 2.31–38; compare 3.37 and 18.17, 18.47–48 | Not for a kshatriya, since it is his duty; and the knower does not really act at all. Check | No; what scripture enjoins is not injury, like the killing in a sacrifice. Check | Not looked into | One's own duty is never the *source* of a sin, on no condition; whoever does it out of greed can still sin through the greed (decision 196). It fits the first two, and says nothing of the harm itself, which 18.48 calls *doṣa* |
| What does "having given up all *dharmas*" mean? | 18.66; compare 18.7, 18.48, 12.16, 16.23–24 | Give up all works, dharma and adharma alike, for the knowledge of the one Self. Check | Give up seeing oneself as the doer, and the results; or, for one in despair, the long expiations, and take refuge instead. Check | Give up attachment to the results. Check | Open, by decision of the project author (decision 197), except that it is not refusing the battle. **This is not fully neutral:** it does not fit giving up all works literally, for Arjuna |

The translation is itself not neutral: Swami Gambirananda follows Shankara, and his wording leans
that way, for example in 5.7 and 7.18. `one_self_model` and `many_selves_model` vary only the number of Selves; they do not represent
any school's whole philosophy.
