# Our premises against seven translations

A check of all the premises there were at the time, 479 (448 from verses, 31 bridges; now 451 and 32), against the seven translators in
`data/translation.json` and the Sanskrit in `data/`.

**Since then corrected in Lean:** all 13 premises of section 1, all nine guarantees of section 2, and from section 3 the verses 2.51, 3.9, 4.23, 3.15, 6.7, 10.15 and 17.4 (4.35 and 11.32 were kept). After the second check also 4.38, 13.25, 9.9 and 6.27.
What each verse says now is in `COVERAGE.md`, decisions 215–235. The tables below describe the state *before* those corrections, so "we say" is what we used to say.
The new wording was then compared a second time by separate readers: see "The second check" at the end.

## The result

| Group | Premises | Meaning |
|---|---|---|
| Agreed | 236 | No translator contradicts the premise. It may still say less than the verse. |
| Stands | 124 | Some translator differs, but the Sanskrit or another verse supports ours. |
| Open wording | 40 | Translators differ and the Sanskrit allows more than one reading. Nothing is wrong, but ours is one choice. |
| Supplied | 47 | No translator says it. We added it: the bridges, and links or exceptions needed to fit other verses. |
| Your choice | 10 | We follow one translator nearly alone, or the reading matters for much else. For you to decide. |
| Too strong | 9 | The verse says "can", "some", "many" or "is for". We made it a guarantee for everyone. |
| Correct | 13 | The Sanskrit and nearly all translators are against our wording. I recommend correcting these. |

## What this can and cannot show

- **It shows how well we read the text.** Where seven translators and the Sanskrit agree with a premise, we are very likely reading the verse correctly.
- **What the comparison is for.** It shows how well our premises match what Krishna *says*. What Lean then proves is that these premises do not contradict each other, and what follows from them.
- **There are no commentaries in the data**, only translations. Shankara, Ramanuja and the others are present only where a translator follows them.
- **Seven translators are not seven independent witnesses.** Adidevananda's Chapter 8 is about 96% identical to Gambirananda's, and some other verses are near-copies. Purohit is the most independent and also the freest.
- Sankaranarayan's text runs one verse ahead at 5.19–5.26 and in parts of Chapter 1.

**How it was done.** Separate readers judged every premise from the translations and the Sanskrit, without seeing our reasons. I then went through the translations and Sanskrit for the 243 cases they flagged, and regrouped them. The 236 "agreed" verdicts are the readers' and were not checked a second time. The Sanskrit was read from the transliteration in the data, not from a critical edition.

## 1. Thirteen premises to correct

"Results" is how many theorems rest on the premise. It is not how many would fail. They were tested afterwards: with all corrections in place, the premises of the 18 chapters are again proved consistent.

| Verse | We say | The text says | Results |
|---|---|---|---|
| 5.14 `bg_5_14` | The Self creates no agency, *objects of desire* or results | *karmāṇi* means **actions**. Only Gambirananda has "objects of desire". Four also read "the Lord" for "the Self"; the Sanskrit *prabhu* allows both. | 7 |
| 3.29 `bg_3_29` | The deluded *seek a result* | They are attached to **the activity** (*sajjante guṇa-karmasu*). One can cling to acting without wanting its fruit. | 31 |
| 14.7 `bg_14_7` | Rajas binds by making one *seek a result* | It binds by **attachment to action** (*karma-saṅga*). The same slip as 3.29, so correct both together. | 1 |
| 4.38 `bg_4_38` | Whoever practices karma-yoga, even once, comes to knowledge | One **perfected** in yoga (*yoga-saṁsiddhaḥ*) finds it in time. All seven have this. The same kind of slip as 3.31, corrected earlier. | 3 |
| 8.13 `bg_8_13` | Uttering Om and thinking of Krishna at death is enough | 8.12 and 8.13 are one Sanskrit sentence: the senses closed and the mind held in the heart belong to the condition. Our English put a full stop between them. | 2 |
| 7.14 `bg_7_14` | Whoever takes refuge in Krishna crosses Maya | Refuge in Me **alone** (*mām eva*). Six of seven have it. | 2 |
| 2.65 `bg_2_65_steady` | The serene are *at once* steady | They **soon** become steady (*āśu*). | 3 |
| 2.44 `bg_2_44` | Those who delight in enjoyment have no one-pointed conviction | Those who delight in it **and** whose minds are carried away by the flowery speech (*tayāpahṛta-cetasām*). | 3 |
| 6.15 `bg_6_15` | The *yogi* abides in Krishna | The **peace** he reaches abides in Krishna (*mat-saṁsthām* describes *śāntim*). | 1 |
| 6.3 `bg_6_3_ascended` | For the ascended, inaction *alone* is the means | **Calm** (*śama*) is the means. "Alone" is only in Gambirananda; *eva* goes with "that same person". You accepted our wording earlier. | 4 |
| 18.66 `bg_18_66` | From some time on, Arjuna sins no more | Krishna **frees him from all sins**, and it is Krishna who does it. You accepted our wording earlier. | 0 |
| 3.13 `bg_3_13_remnants` | Those who eat the remnants do not sin | They are **freed from** all sins (*mucyante*). | 1 |
| 2.50 `bg_2_50` | One with yoga gathers no virtue or sin | He **casts off** good and evil (*jahāti*). | 37 |

**The last three have one cause.** Our vocabulary can say "he sins at this time" but not "he carries sins from before". So wherever the Gita promises release from sins already committed, we could only say that he sins no more. One new word, for sins one still bears, would let all three be stated properly. This matters most at 18.66, Krishna's last great promise to Arjuna.

## 2. Nine guarantees the text does not give

| Verse | The text | We say | Note |
|---|---|---|---|
| 4.10 `bg_4_10` | "**Many** have attained My state" | Everyone with these marks will | Not judged at the time; since corrected and accepted (decision 221). |
| 6.36 `bg_6_36` | Yoga "**can** be attained" (*śakyaḥ*) | He will attain it | Accepted. |
| 6.45 `bg_6_45` | The striving yogi, purified and perfected over many births, reaches the Goal | Whoever strives, even once, reaches it | Accepted. 6.40–44 lean our way: such effort is never lost. |
| 11.54 `bg_11_54_seen` | By devotion "I **can** be seen in this form" | Every sole devotee will see the cosmic form | Accepted. |
| 12.9 `bg_12_9` | "**Seek** to attain Me by practice" | Constant practice will attain him | Accepted. 8.8 promises it only for a mind that does not stray. |
| 13.25 `bg_13_25_meditation` | "**Some** see the Self by meditation" | Everyone who constantly practices will | Accepted. |
| 13.25 `bg_13_25_sankhya` | "Others by Sankhya" | Everyone who follows Sankhya will | Accepted. |
| 13.25 `bg_13_25_karma` | "Others by karma-yoga" | Everyone who practices it, even once, will | Accepted. |
| 16.5 `bg_16_5` | The divine nature is "**for** liberation" | Whoever has it will be released | Accepted. No theorem uses it. |

These all lean the same way: together they make the formal Gita more certain of everyone's liberation than the text is. A softer version is possible: "some people do".

A related habit appears among the "agreed" premises too: one act or one moment is often enough where the verse speaks of steady practice (3.19, 4.31, 6.1, 18.45, 18.46).

## 3. Ten readings for you to decide

| Verse | Our reading | The other reading | Results |
|---|---|---|---|
| 2.51 `bg_2_51` | Giving up results *makes* one enlightened, and freed from birth | The wise, giving up results, are freed from birth. Being wise comes first. Only Gambirananda has ours. The part about birth is agreed. | 54 |
| 4.35 `bg_4_35_undeluded` | With this knowledge one is never deluded again | Not deluded again **in this way** (*evam*). Five of seven keep the phrase. 2.72 leans towards ours. | 19 |
| 3.9 `bg_3_9` | Action not done *for God* binds | Action not done **for sacrifice** (*yajña*) binds. Only Gambirananda has "God". | 5 |
| 4.23 `bg_4_23` | The same word, read as "for God" | For sacrifice. Here even Gambirananda says so. | 0 |
| 3.15 `bg_3_15_veda` | Action arises from *the Veda* | From **Brahma** or **Brahman**. The word is *brahma*. Only Gambirananda and Ramsukhdas have the Veda. | 1 |
| 3.15 `bg_3_15_immutable` | *The Veda* arises from the Immutable | The same question. | 1 |
| 6.7 `bg_6_7_revealed` | The supreme Self *becomes manifest* to the tranquil | He stays **balanced** in cold and heat, honor and dishonor. Four of seven; the Sanskrit is hard here. | 2 |
| 10.15 `bg_10_15` | Krishna *alone* comprehends himself | Krishna **himself** knows himself. Also, Arjuna says this, and by your rule his words tell us only about Arjuna. | 6 |
| 11.32 `bg_11_32` | Those slain by Krishna fall in this battle | **All** the warriors in the *hostile* armies fall (Sivananda, Adidevananda and the Hindi two). This would spare Arjuna without our narrowing, but in the epic a few on that side survive. | 4 |
| 17.4 `bg_17_4` | Whoever sacrifices to the gods has sattvic faith | The sattvic **sacrifice to the gods**. All seven go this way round. You accepted ours as "a sign". | 3 |

## 4. Differences that should stay

- **Exceptions for the released** (2.22, 8.19) and for those who take refuge (7.26). No translator has them in these verses. But 8.16 says there is no rebirth after reaching Krishna, and 7.3 says someone does know him. Without the exceptions the verses would contradict each other.
- **9.29, "none is dear to Me".** We read it as "favored by partiality", because 7.17 says the man of knowledge *is* dear.
- **7.16**, whoever adores Krishna is of virtuous deeds. The verse can be read our way, and 9.30 (a devotee of bad conduct) is handled in Chapter 9.
- **What you left open stays open.** One Self or many: both Hindi translators read 13.3 as Krishna *alone* being the knower in every field, but the Sanskrit has "also Me". The demoniac lost forever (16.19–20): the translators are divided, which supports leaving it open.

## 5. Verdicts I changed

- **18.16.** I listed "the absolute Self" as a mistake in the English. That was too strong. *Kevalam* can mean "alone" or "pure, absolute", and four of the seven take it the second way.
- **12.5, 6.35, 11.54 (known) and 16.18.** The readers questioned these. Other verses or the Sanskrit support them, so I moved them to "Stands".

## 6. Chapter by chapter

Every premise that is not simply "agreed". "Who differs" names translators who give another reading. It is empty when nobody states ours or states another. The other readings and most notes are in the readers' words; "Lean" there means our encoding. G. = Gambirananda, Si. = Sivananda, A. = Adidevananda, Sa. = Sankaranarayan, P. = Purohit, R. = Ramsukhdas, T. = Tejomayananda.

### Chapter 1

8 premises: 6 agreed, 1 stands, 1 supplied.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 1.27 | `bg_1_27` | Stands | R. | Arjuna is overcome by faint-heartedness (kāyaratā), not by pity. | Ramsukhdas renders kṛpā as cowardice, his own reading; others have pity or compassion. Sankaranarayan and Adidevananda are displaced by a verse. |
| 1.47 | `bg_1_47_before` | Supplied |  | – | No translator says it in 1.47. It follows only from the order of the narrative (1.47, then 2.10). Harmless. |

Agreed: `bg_1_22`, `bg_1_28`, `bg_1_31`, `bg_1_44`, `bg_1_47_sorrow`, `bg_1_47_bow`.

### Chapter 2

73 premises: 37 agreed, 15 stands, 5 open wording, 12 supplied, 1 your choice, 3 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 2.14 | `bg_2_14_produce` | Stands | R. | Sense-objects themselves, by way of cold (favourable) and heat (unfavourable), give pleasure and pain. | Ramsukhdas: objects, not contacts, are the givers, and cold/heat are the means. Lean says each feeling has some contact, not that every contact produces feelings. |
| 2.14 | `bg_2_14_transient` | Stands | R. | Sense-objects come and go and are impermanent. | Only the subject differs: Ramsukhdas says objects, the others contacts. Sanskrit mātrā-sparśāḥ favours contacts. |
| 2.15 | `bg_2_15` | Stands | Sa. R. | Such a person becomes immortal, not merely fit for immortality. | Sankaranarayan: 'becomes immortal'; Ramsukhdas glosses likewise. Sanskrit kalpate means 'is fit for'. |
| 2.16 | `bg_2_16_unreal` | Stands | Sa. A. P. | What does not exist never comes into being (a claim about change, not about unreality). | Sankaranarayan: 'birth does not happen to what is non-existent'. Mild difference; the Sanskrit has simple 'no being'. |
| 2.16 | `bg_2_16_real` | Stands | Sa. A. P. | What exists never ceases to be (forward in time only). | The dissenters deny only ceasing; Lean gives the real being at every time, past included. Sanskrit 'no non-being' allows Lean's reading. |
| 2.22 | `bg_2_22` | Supplied | G. Si. A. Sa. P. R. T. | Everyone who dies takes a new body, without exception. | No translator has the exception for the released; 2.27 says rebirth of the dead is certain. The premise is narrower than the verses. |
| 2.27 | `bg_2_27_death` | Supplied |  | Whoever is born will die. | All say 'the born'; none says the body. Lean restricts the subject to bodies and reads death as becoming unmanifest. Mild. |
| 2.28 | `bg_2_28` | Supplied | A. P. | Beings have an unknown beginning, a known middle and an unknown end. | No translator limits 'beings' to bodies. Separately, Adidevananda and Purohit read avyakta as 'unknown', a claim about knowledge. |
| 2.44 | `bg_2_44` | Correct | Sa. | The determinate knowledge of such people is not prescribed for concentration. | Lean also drops a second condition all translators give: minds carried away by the flowery speech. This makes the premise stronger than the verse. |
| 2.47 | `bg_2_47_action` | Stands | Sa. | Arjuna should let his claim rest on action alone (a command). | Sankaranarayan reads an injunction, the others a statement of right. 'Only' is carried by the companion premise. |
| 2.47 | `bg_2_47_result` | Open wording | Sa. | Arjuna should never claim the fruits (a command, not a fact about rights). | Sanskrit mā ... kadācana is prohibitive ('let it never be'), which favours Sankaranarayan; the rest state an absent right. |
| 2.49 | `bg_2_49` | Stands | Sa. R. | Those who make themselves the cause of the fruits of action are wretched. | Phala-hetavaḥ: 'whose motive is the fruit' (most) or 'causes of the fruit' (Sankaranarayan, Ramsukhdas). |
| 2.50 | `bg_2_50` | Correct | G. Sa. P. | One possessed of wisdom casts off the good and evil already held (Purohit: their results). | All say such a person "casts off" good and evil. We say only that none accrues now. |
| 2.51 | `bg_2_51` | Your choice | Si. A. Sa. P. R. T. | The wise, endowed with buddhi, giving up fruits, are freed from birth and reach the state beyond ill. | Only Gambirananda makes enlightenment a result; for six the wise (manīṣiṇaḥ) are the subject. The goal reached is omitted. |
| 2.53 | `bg_2_53` | Open wording | G. Si. A. Sa. | When the intellect is steady in concentration, he attains Self-realization or the vision of the Self. | Lean's Yoga is evenness in all pairs, which none says here. Sivananda: Self-realization; Adidevananda: vision of Self; Sankaranarayan: steady 'in concentration', not Self. |
| 2.58 | `bg_2_58` | Stands | A. P. | One who is able to withdraw the senses at will is of steady wisdom. | Adidevananda 'is able to', Purohit 'can': ability, not actual withdrawal. Sanskrit saṁharate is actual withdrawal. |
| 2.64 | `bg_2_64` | Stands | P. R. | Such a person wins eternal peace (Purohit), or purity of the inner organ (Ramsukhdas). | Soft difference over prasāda. Lean also omits moving among objects and the self-controlled mind. |
| 2.65 | `bg_2_65_steady` | Correct | G. Si. A. Sa. P. R. T. | The wisdom of the serene soon becomes steady, then or later. | Lean makes the serene steady at the same moment. Six say soon or quickly (āśu), Purohit 'follows'. 'Then or later' would fit. |
| 2.66 | `bg_2_66_wisdom` | Stands | Si. Sa. P. R. T. | The undisciplined have no Self-knowledge, or no power of discrimination or decision, at all. | Lean denies only steady wisdom; the verse denies buddhi itself. The premise is weaker, and follows from the verse. |
| 2.66 | `bg_2_66_meditation` | Stands | R. | Without resolute understanding there is no sense of devotion to duty. | Ramsukhdas changes both condition and result; Sanskrit repeats ayuktasya as the condition, against him. |
| 2.66 | `bg_2_66_peace` | Stands | R. | Without the sense of devotion to duty there is no peace. | Depends on how bhāvanā is read: duty (Ramsukhdas) or meditation (the others). |
| 2.67 | `bg_2_67` | Stands | R. T. | If the mind follows even one wandering sense, that alone carries wisdom away. | The Hindi translators need only one sense, a weaker condition. In Tejomayananda the sense, not the mind, carries wisdom away. |
| 2.70 | `bg_2_70` | Open wording | Si. P. | One who is full of desires, or carried away by them, does not attain peace. | Lean lets one desire at a moment exclude peace. Kāma-kāmī suggests a disposition; four English versions have desires enter the peaceful person. |
| 2.72 | `bg_2_72_state` | Supplied |  | – | All say only 'this'. None ties it to 2.71's relinquishment; it could be the whole steady-wisdom state of 2.55-71. |
| 2.72 | `bg_2_72_undeluded` | Stands | P. | Once attained, this state is never taken away. | Purohit departs from Sanskrit na vimuhyati, 'is not deluded'. |
| 2.72 | `bg_2_72_end` | Stands | Sa. A. | Whoever has remained in this state even for a while attains Brahman at death. | Sankaranarayan does not require being in it at life's end; Adidevananda's result is 'the Self'. Gambirananda alone has 'closing years'. |
| bridge | `interp_grief_needs_loss` | Supplied |  | – | Supplied general rule. Nearest: Gambirananda 2.30, 'can never be killed; therefore, you ought not to grieve'. |
| bridge | `interp_learned_grieve_rightly` | Supplied |  | – | Supplied. Purohit comes nearest: 'no grief is due ... the wise grieve neither'. |
| bridge | `interp_battle_two_outcomes` | Supplied |  | – | Nearest: Gambirananda 'Either by being killed ... or by winning'. None says no other outcome, such as surviving defeat, is possible. |
| bridge | `interp_ought` | Supplied |  | – | Supplied is-to-ought rule. All say 'therefore arise and fight', but none states the general principle. |
| bridge | `interp_2_47_universal` | Supplied |  | – | All say 'your' (te); none extends it to everyone. |
| bridge | `interp_action_bondage_is_rebirth` | Supplied |  | – | No translator equates the bonds. Nearest: Gambirananda 2.42-43, birth as a result of rites, and 2.51. |
| bridge | `interp_2_55_marks` | Supplied |  | – | Translators say 'when ... then he is called', none 'only when'. Nearest: Purohit and Ramsukhdas 2.54, who ask for identifying marks. |
| bridge | `interp_taste_is_desire` | Open wording | A. | The rasa that remains is pleasure in objects, not a desire for them. | Sivananda ('longing') and Tejomayananda (rāga) come nearest; Adidevananda has 'pleasure'. No translator equates rasa with kāma outright. |
| bridge | `interp_disciplined_is_yoga` | Open wording | P. R. T. | The yukta is one who can concentrate, or whose mind and senses are restrained. | Sankaranarayan is nearest: ayukta is 'not a master of Yoga'. Evenness in all pairs is not mentioned in 2.66. |
| bridge | `interp_nirvana_releases` | Supplied |  | – | No translator mentions freedom from birth in 2.72. Nearest: Tejomayananda's brahma-nirvāṇa as oneness with Brahman. |

Agreed: `bg_2_12`, `bg_2_17`, `bg_2_19_not_killer`, `bg_2_23`, `bg_2_24_omnipresent`, `bg_2_25_unmanifest`, `bg_2_27_grief`, `bg_2_31_duty`, `bg_2_31_best`, `bg_2_33_righteous`, `bg_2_33_sin`, `bg_2_34`, `bg_2_37_slain`, `bg_2_37_wins`, `bg_2_38`, `bg_2_43_enjoyment`, `bg_2_43_desire`, `bg_2_51_unborn`, `bg_2_52`, `bg_2_55`, `bg_2_56`, `bg_2_57`, `bg_2_59_taste`, `bg_2_59_vision`, `bg_2_61`, `bg_2_62_attachment`, `bg_2_62_desire`, `bg_2_62_anger`, `bg_2_63_delusion`, `bg_2_63_memory`, `bg_2_63_understanding`, `bg_2_63_ruin`, `bg_2_65_sorrow`, `bg_2_66_happiness`, `bg_2_71`, `interp_2_12_generalizes`, `interp_arjuna_kshatriya`.

### Chapter 3

41 premises: 21 agreed, 7 stands, 3 open wording, 5 supplied, 3 your choice, 2 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 3.7 | `bg_3_7` | Stands | P. | Whoever controls the senses by the mind is thereby beginning karma-yoga, and is to be honored. | Purohit stands alone and is loose; the Sanskrit lists control, karma-yoga and non-attachment as in the premise. |
| 3.9 | `bg_3_9` | Your choice | Si. A. Sa. P. R. T. | Actions not done for the sake of sacrifice (Ramsukhdas: of duty) bind. | Sanskrit yajna means sacrifice; only Gambirananda has 'God'. ForGod is also used for dedication to Krishna in 3.30, so the difference matters. Ramsukhdas: yajna is doing one's duty. |
| 3.13 | `bg_3_13_remnants` | Correct |  | – | All say 'freed from all sins'; none says they incur no sin at that time. All but Gambirananda also restrict it to the righteous (santah), which is dropped. |
| 3.14 | `bg_3_14_action` | Stands | P. | Sacrifice is the noblest form of action, not a product of it. | Purohit mistranslates: karma-samudbhavah means 'arising from action'. |
| 3.15 | `bg_3_15_veda` | Your choice | Si. A. Sa. P. T. | Action arises from Brahma the creator (Sivananda, Tejomayananda), Brahman (Sankaranarayan), the body (Adidevananda), or the Supreme Spirit (Purohit). | The Sanskrit word is brahma, which can mean Veda. Only Gambirananda and Ramsukhdas say Veda. |
| 3.15 | `bg_3_15_immutable` | Your choice | Si. A. Sa. P. T. | Brahma, Brahman or the body, not the Veda, arises from the Imperishable; for Purohit the source of action itself is the Imperishable. | Same dispute over brahma; 'from the Imperishable' itself is common, except that Purohit merges the two. |
| 3.16 | `bg_3_16` | Supplied |  | – | Verse 3.16 is unconditional in all seven. The exemption is inferred from 'But' in 3.17, which says only that such a person has no duty. |
| 3.29 | `bg_3_29` | Correct |  | – | All say attached to the *activity* (*sajjante guṇa-karmasu*). None says they seek a result. |
| 3.31 | `bg_3_31` | Stands | G. A. | Following the teaching, with no 'constantly', frees (Gambirananda); those who merely receive it without cavil are also freed (Adidevananda). | Gambirananda drops nityam. Sanskrit supports 'constantly', but its conditions of faith and not cavilling are missing from the premise. |
| 3.32 | `bg_3_32` | Stands | A. | Those who slander the teaching, and separately those who merely do not practice it, are lost. | Sanskrit has one group, fault-finding and not following, as encoded. |
| 3.37 | `bg_3_37_sin` | Stands | Si. P. | Sin is driven by desire or by anger (Purohit: aversion), so desire need not be present. | The other English versions also name both; Ramsukhdas and Tejomayananda say desire itself is anger. The singular 'this enemy' favors desire alone. |
| 3.37 | `bg_3_37_rajas` | Supplied |  | – | All say desire is born of rajas. That rajas predominates in the person at that moment is supplied. |
| 3.42 | `bg_3_42_organs` | Open wording | Sa. A. P. | The senses are different from their objects (Sankaranarayan); the senses are simply high or powerful, with no mention of the body (Adidevananda, Purohit). | The Sanskrit says only that the senses are para; 'than the body' is supplied by Gambirananda, Sivananda, Ramsukhdas and Tejomayananda. |
| 3.42 | `bg_3_42_mind` | Stands | Sa. | The mind is different from the senses, with no ranking. | Sankaranarayan alone reads para as 'different'. |
| 3.42 | `bg_3_42_intellect` | Stands | Sa. | The intellect is different from the mind, with no ranking. | Sankaranarayan alone reads para as 'different'. |
| 3.42 | `bg_3_42_self` | Open wording | A. R. Sa. | What is higher than the intellect is desire (Adidevananda, Ramsukhdas); the Self is only different from the intellect (Sankaranarayan). | Sanskrit has only 'he' (sah). 3.43 does not name the Self as the higher thing outright; desire is the topic from 3.37 on. |
| 3.43 | `bg_3_43` | Open wording | Si. A. Sa. P. R. T. | Arjuna should slay desire, with no promise that it ends; for Adidevananda and Ramsukhdas what is known as beyond the intellect is desire, not the Self. | Six have a command, 'slay'. Only Gambirananda states a result ('vanishes'). The guarantee that desire ends is not in jahi. |
| bridge | `interp_bg_3_own_duty_obligatory` | Supplied |  | – | Nearest is Tejomayananda on 3.8, 'your (own) obligatory duty'. None says every own duty is obligatory. |
| bridge | `interp_bg_3_alms_not_kshatriya` | Supplied |  | – | No translator mentions alms or kshatriyas in 3.35. |
| bridge | `interp_bg_3_sattva_excludes_rajas` | Supplied |  | – | No translator mentions sattva in 3.37. |

Agreed: `bg_3_4`, `bg_3_5`, `bg_3_5_gunas`, `bg_3_6`, `bg_3_8`, `bg_3_13_selfish`, `bg_3_14_food`, `bg_3_14_rain`, `bg_3_14_sacrifice`, `bg_3_17`, `bg_3_18`, `bg_3_19`, `bg_3_21`, `bg_3_22_no_duty`, `bg_3_22_nothing_sought`, `bg_3_25`, `bg_3_27`, `bg_3_28`, `bg_3_35`, `bg_3_39`, `bg_3_40`.

### Chapter 4

31 premises: 19 agreed, 5 stands, 1 open wording, 2 supplied, 2 your choice, 1 too strong, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 4.5 | `bg_4_5_knows` | Stands | P. | Krishna knows his own past births (nothing said of Arjuna's). | Purohit departs from the Sanskrit tani sarvani, 'them all'. |
| 4.7 | `bg_4_7` | Stands | Sa. | Whenever virtue declines, Krishna sends forth something in which the Self is unimportant, not himself. | Sankaranarayan's line is obscure and stands alone. The premise does not require a new form, so an existing form would satisfy it. |
| 4.10 | `bg_4_10` | Too strong |  | – | All seven say that many such people have attained; none says everyone with these marks will. Taking refuge is folded into 'devoted'. |
| 4.18 | `bg_4_18` | Stands | A. | One who sees inaction in action and action in inaction is wise and fit for release. | Yukta most plainly means engaged in yoga. Sankaranarayan omits it, Purohit has 'saint'. 'Performer of all actions' is left out. |
| 4.23 | `bg_4_23` | Your choice | G. A. Sa. P. R. T. | For the liberated and unattached, action done for sacrifice, not specifically for God, is dissolved. | Sanskrit yajna. Only Sivananda glosses it 'for the sake of God'; even Gambirananda has sacrifice here. Otherwise the content matches. |
| 4.35 | `bg_4_35_undeluded` | Your choice | G. Si. A. R. T. | One who has this knowledge will not again be deluded in this way (Arjuna's present confusion), rather than never deluded at all. | Sanskrit has evam, 'in this way'. Sankaranarayan and Purohit omit it and support the absolute reading. |
| 4.38 | `bg_4_38` | Correct |  | – | All require being perfected in yoga (samsiddha). The premise lets karma-yoga at a single moment suffice. Only Adidevananda and Ramsukhdas specify karma-yoga. |
| 4.39 | `bg_4_39_knowledge` | Stands | P. | Faith alone brings wisdom; sense control belongs to the next step, peace. | Purohit splits the verse against the Sanskrit, which puts all three marks on one person. |
| 4.39 | `bg_4_39_peace` | Stands | P. | One who has wisdom and can also control the senses soon attains peace. | Purohit stands alone. 'Soon' or 'at once' is weakened to 'then or later'. |
| 4.40 | `bg_4_40_ruin` | Open wording | Si. A. P. T. | The ignorant, the faithless and the doubter each perish; any one mark is enough. | The Sanskrit ca ... ca with a singular verb allows both. The encoding requires all three marks, so it is the weaker claim. |
| bridge | `interp_bg_4_attaining_releases` | Supplied |  | – | All list 'not reborn' and 'attains Me' side by side in 4.9; none says the second brings the first. Purohit ('becomes one with Me') is nearest. |
| bridge | `interp_bg_4_burned_does_not_bind` | Supplied |  | – | No one equates burned with not binding. Nearest is 4.41 in all: actions do not bind one whose doubts knowledge has cut. |

Agreed: `bg_4_3`, `bg_4_5_krishna`, `bg_4_5_arjuna`, `bg_4_5_not_knows`, `bg_4_8`, `bg_4_9_no_rebirth`, `bg_4_9_attains`, `bg_4_13_agent`, `bg_4_13_non_agent`, `bg_4_14_untainted`, `bg_4_14_knower`, `bg_4_19`, `bg_4_20`, `bg_4_24`, `bg_4_31`, `bg_4_35_sees`, `bg_4_37`, `bg_4_40_unhappy`, `bg_4_42`.

### Chapter 5

30 premises: 12 agreed, 14 stands, 3 open wording, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 5.4 | `bg_5_4_fools` | Stands | R. | Only those who say the two paths have different fruits are unlearned; the paths themselves may differ. | Only Ramsukhdas adds "of different fruit" in 5.4; Adidevananda and Tejomayananda say so at 5.5. Matters because 5.2 itself ranks the paths. |
| 5.6 | `bg_5_6` | Stands | P. A. | Purohit: the sage always meditating on the Divine attains the Absolute. Adidevananda: the karma-yogi reaches the individual self. | Purohit has concentration, not karma-yoga, against the context; Adidevananda glosses Brahman as the self. The rest agree. |
| 5.10 | `bg_5_10` | Stands | A. | One who rests all actions on Prakṛti, unattached, is untouched by evil. | Adidevananda glosses Brahman as Prakṛti, a different condition from "done for God". Ramsukhdas (Bhagavān) supports the encoding best. |
| 5.11 | `bg_5_11` | Stands | Sa. | The yogis act, unattached, to attain the Self. | Sankaranarayan alone reads ātma-śuddhi as attaining the Self. "Only with body, mind, intellect, senses" is left out. |
| 5.13 | `bg_5_13_happy` | Stands | A. | One who mentally assigns all actions to the body, being self-controlled, dwells happily. | Adidevananda: actions are resigned "as belonging to" the nine-gated city, not simply given up. The rest agree. |
| 5.13 | `bg_5_13_not_causing` | Open wording | Si. A. | He does not cause his own body and senses to act. | The premise denies causing other persons to act. Sivananda and Adidevananda say body and senses. Sanskrit na kārayan names no object. |
| 5.14 | `bg_5_14` | Correct | Si. A. Sa. P. R. T. | The Lord (Īśvara) creates neither agency, nor actions, nor the link with fruits for the world. | Sivananda, Purohit, Ramsukhdas, Tejomayananda: the Lord, not the Self. All six: "actions", not "objects of desire"; karmāṇi means actions. Prabhu itself is ambiguous. |
| 5.15 | `bg_5_15_sin` | Stands | Si. A. P. R. T. | The Lord accepts no one's sin; or (Adidevananda) the all-pervasive one takes away no one's sin. | Four speak of the Lord or Paramātman, not of every omnipresent Self. Adidevananda has "takes away", another relation. Vibhu fits "omnipresent". |
| 5.15 | `bg_5_15_virtue` | Stands | Si. A. P. R. T. | The Lord accepts no one's merit; or (Adidevananda) the all-pervasive one takes away no one's merit. | As for bg_5_15_sin. |
| 5.16 | `bg_5_16` | Stands | A. Sa. | Adidevananda: that knowledge is itself supreme and shines like the sun. Sankaranarayan: it illuminates itself. | In both, nothing further is revealed. Tat param can grammatically qualify "knowledge", but five translators have the Supreme revealed. |
| 5.18 | `bg_5_18` | Stands | R. T. | The wise see the same Supreme (or same reality) in Brahmin, cow, elephant, dog and outcaste. | The Hindi two make it a vision of one reality, not an equal attitude. "From some time on" is supplied; translators just say the learned do so. |
| 5.19 | `bg_5_19` | Stands | Si. | Those whose minds rest in reality are established in Brahman. | Sivananda mistranslates sāmya as reality. Sankaranarayan's text for 5.19 is missing (his runs one verse ahead to 5.26). Adidevananda: Brahman = individual self. |
| 5.20 | `bg_5_20` | Stands | R. | One who neither rejoices at the pleasant nor is agitated by the unpleasant is established in Brahman (the converse). | Gambirananda has "should"; four describe. Ramsukhdas reverses condition and result. Sankaranarayan has "friend" and "foe" for the pleasant and unpleasant. |
| 5.21 | `bg_5_21_self` | Stands | A. Sa. | One who is unattached and also finds happiness in the Self is engaged in Brahman; happiness in the Self is a condition, not the result. | Sankaranarayan's rendering stands under 5.20. Gambirananda, Sivananda and Tejomayananda make it the result, as encoded. |
| 5.21 | `bg_5_21_undying` | Open wording | P. R. Sa. | One whose self is united with Brahman (not one who meditates on it) enjoys eternal bliss. | brahma-yoga-yuktātmā: meditation on Brahman (4 translators) or union with it. Sankaranarayan's result is "pervades the Brahman", not bliss. |
| 5.24 | `bg_5_24_absorbed` | Stands | A. | The yogin attains the bliss of Brahman (not identity with Brahman). | Adidevananda reads brahma-nirvāṇa as bliss, without identity. Purohit says outright "becomes one with the spirit". |
| 5.25 | `bg_5_25` | Open wording | Si. A. P. Sa. | Seers beyond the dualities (or the sense of separateness), not merely free of doubt, attain Brahman. | chinna-dvaidha: doubt (Gambirananda, Ramsukhdas, Tejomayananda) or duality. Sankaranarayan has both. Sins are "destroyed", encoded as "none incurred now". Adidevananda: bliss of Brahman. |
| 5.26 | `bg_5_26` | Stands | A. | For such ascetics the beatitude of Brahman is close at hand (not already attained). | Others: on all sides, everywhere, at all times, or in life and after death (Ramsukhdas, nearest). Sanskrit vartate, "exists", supports "already". |

Agreed: `bg_5_2_renunciation`, `bg_5_2_excels`, `bg_5_12_peace`, `bg_5_12_bound`, `bg_5_15_covered`, `bg_5_17`, `bg_5_22_sorrow`, `bg_5_22_wise`, `bg_5_23`, `bg_5_24_become`, `bg_5_29`, `interp_bg_5_sankhya_renounces`.

### Chapter 6

36 premises: 13 agreed, 9 stands, 6 open wording, 3 supplied, 1 your choice, 2 too strong, 2 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 6.2 | `bg_6_2_same` | Open wording | A. P. | Renunciation is the same as karma-yoga (right action), not the same as the attained state of the yukta. | Verse equates two paths; the encoding equates monk with the disciplined (yukta), a strong state. Adidevananda and Purohit name karma-yoga. |
| 6.2 | `bg_6_2_expectations` | Stands | A. P. Si. | No one becomes a karma-yogin who has not given up identifying body with self (Adidevananda), all desires (Purohit), or thoughts (Sivananda). | saṅkalpa is rendered five ways. Adidevananda's is a different condition altogether; "expectations" is close to Sankaranarayan's "intention for fruit". |
| 6.3 | `bg_6_3_wishes` | Stands | P. | For the sage who seeks the heights of meditation, practice is the only method. | Purohit renders karma as practice, against the Sanskrit. The rest agree. |
| 6.3 | `bg_6_3_ascended` | Correct | Si. A. Sa. P. R. T. | For one who has ascended, tranquility (śama) is said to be the means; it is not said to be the only one. | "Alone" is only in Gambirananda; eva goes with tasya, "that same person". Śama is tranquility, stillness or self-control in five; only Sivananda also says inaction. |
| 6.6 | `bg_6_6_friend` | Open wording | A. | One whose mind (not senses) is conquered has the mind as friend. | The project keeps MindControlled apart from SensesControlled, so this matters. Tejomayananda ("senses etc.") supports the encoding; others say self or lower nature. |
| 6.6 | `bg_6_6_enemy` | Open wording | A. | One whose mind is not conquered has the mind as enemy. | As for bg_6_6_friend; Tejomayananda has "one whose senses are unconquered". |
| 6.7 | `bg_6_7_revealed` | Your choice | Si. A. Sa. P. | The self of one who is self-controlled and peaceful stays balanced in cold and heat, pleasure and pain; nothing is revealed. | samāhita is "composed". Only Gambirananda has "becomes manifest"; Ramsukhdas and Tejomayananda have the Supreme Self present to him. |
| 6.7 | `bg_6_7_poised` | Open wording | R. T. | For the self-conquered who is even amid cold, heat, joy, sorrow and honor, the supreme Self is present; evenness is a condition. | Gambirananda has "should be". Honor and dishonor are left out; "poised" becomes "not tormented". |
| 6.15 | `bg_6_15` | Correct |  | – | AbidesInKrishna is said of the person. In the translators and the Sanskrit (mat-saṁsthām qualifies śāntim) it is the peace that abides in Krishna. The rest is agreed. |
| 6.18 | `bg_6_18` | Stands | A. | Such a person is said to be fit for Yoga, not yet to have it. | Adidevananda weakens yukta to "fit for Yoga". The other six agree. |
| 6.27 | `bg_6_27` | Stands | R. | The highest sattvic happiness, not yet the absolute bliss, comes to this yogi. | Ramsukhdas glosses uttama as sāttvika, so distinct from the absolute bliss of 6.28; the encoding uses one predicate for both. Others agree. |
| 6.28 | `bg_6_28` | Stands | Sa. Si. | Sankaranarayan: the yogi of subdued mind attains union, that is, Brahman. Sivananda: by constant practice he is also freed from sins. | Sankaranarayan has another condition and result (perhaps a variant text). In Sivananda taintlessness reads as a fruit of practice. |
| 6.29 | `bg_6_29` | Open wording | Si. A. P. | One whose mind is fixed in yoga sees the Self in all, all in the Self, and the same everywhere; sameness is a result. | The encoding makes the vision of sameness a second condition, as in Gambirananda, Ramsukhdas and Tejomayananda. |
| 6.31 | `bg_6_31` | Stands | Sa. | That man of Yoga is never stained, whatever stage he is in. | Sankaranarayan's result is "never stained", against mayi vartate here (perhaps a variant). "As existing in all" is not encoded. |
| 6.32 | `bg_6_32` | Open wording | Si. A. P. R. | The highest yogi sees the same Self (or reality) everywhere, or sees pleasure and pain as alike. | The empathy reading is only in Gambirananda and Sankaranarayan. Others have sameness of vision or indifference to pleasure and pain; Tejomayananda is ambiguous. |
| 6.35 | `bg_6_35` | Stands | G. Si. A. Sa. P. T. | By practice and dispassion the mind can be brought under control (it is possible, not assured). | Stands. Six translators say "can", but the Sanskrit is a plain statement: *gṛhyate*, "it is held". |
| 6.36 | `bg_6_36` | Too strong |  | – | All seven and the Sanskrit (śakyaḥ) say it is possible to attain; the encoding says he will. "By the proper means" and the uncontrolled half are left out. |
| 6.45 | `bg_6_45` | Too strong | R. P. | The yogi who strives, whose sins are destroyed and who is perfected over many births reaches the highest goal. | Encoded: striving at one moment assures the goal. Translators add purification and perfection through many births; Ramsukhdas lists them as conditions, Purohit needs many lives of striving. |
| 6.46 | `bg_6_46` | Stands | Si. P. T. | A yogi is higher than those with merely scriptural or scholarly knowledge. | Sivananda and Tejomayananda limit "knowledge" to study of scripture, Purohit to the scholar. Without this it seems to rank yogis above knowers of the Self. |
| bridge | `interp_bg_6_constant_renouncer_is_monk` | Supplied |  | – | No translator links 5.3 with 6.1. Nearest are Sivananda, Ramsukhdas and Tejomayananda, who use "sannyāsī" in both verses. |
| bridge | `interp_bg_6_seeking_is_expecting` | Stands | A. | What must be given up in 6.2 is identifying body with self, not seeking results. | Sankaranarayan states it: "without renouncing intention for fruit". Adidevananda takes saṅkalpa differently. |
| bridge | `interp_bg_6_yoga_is_good` | Supplied |  | – | All imply it by the "for" (hi) of 6.40, but none says it. Nearest is Purohit: "him who treads the path of righteousness". |
| bridge | `interp_bg_6_highest_goal_releases` | Supplied |  | – | Not said in 6.45. Nearest is Ramsukhdas, who equates non-return with paramagati, but at 5.17. |

Agreed: `bg_6_1`, `bg_6_9`, `bg_6_16`, `bg_6_21_happy`, `bg_6_21_unswerving`, `bg_6_22`, `bg_6_23`, `bg_6_24`, `bg_6_30`, `bg_6_40`, `bg_6_41`, `bg_6_43`, `bg_6_47`.

### Chapter 7

35 premises: 15 agreed, 11 stands, 4 open wording, 4 supplied, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 7.2 | `bg_7_2` | Stands | P. | Whoever has accomplished this knowledge has nothing else worth having in this life. | Purohit departs from jñātavyam ('to be known'). Equating 'this knowledge' with knowing Krishna is supplied; Adidevananda ('knowledge of God') is nearest. |
| 7.5 | `bg_7_5` | Stands | Si. A. P. | The higher Nature is the life-principle that sustains the universe, not the individual Selves. | Gambirananda, Sankaranarayan and the Hindi say individual soul (jīva-bhūtām). Excepting Krishna is supplied; 'upholds the world' left out. |
| 7.6 | `bg_7_6_source` | Stands | P. Sa. | One womb, the higher Nature just named, is the source of all beings. | Purohit and Sankaranarayan have a singular womb; the rest have both Natures. 'Beings' cut down to bodies, though Gambirananda says sentient and insentient. |
| 7.7 | `bg_7_7_highest` | Stands | R. | There is no other cause of the world beyond Krishna. | Minor. Ramsukhdas adds 'cause' (kāraṇa); the Sanskrit has only 'nothing else higher'. |
| 7.14 | `bg_7_14` | Correct | G. Si. A. Sa. P. R. | Those who take refuge in Krishna ALONE cross Maya (Purohit: only they do). | Premise drops 'alone' (mām eva), so it asks less than six translators do. Only Tejomayananda omits it. |
| 7.15 | `bg_7_15_deprived` | Stands | Si. A. P. T. | Those robbed of knowledge by Maya are a further group or clause, not a property of every evildoer. | Gambirananda, Sankaranarayan, Ramsukhdas describe one group, as the premise does. The Sanskrit adjectives allow both. |
| 7.15 | `bg_7_15_no_refuge` | Stands | P. T. | Evildoers do not find (Purohit) or do not worship (Tejomayananda) Krishna. | Prapadyante means 'take refuge'; the two dissenters render it loosely. |
| 7.16 | `bg_7_16` | Supplied | Sa. P. | Those virtuous people who worship Krishna fall into four classes. | Turned round: text says four kinds of virtuous people adore; premise says every adorer is virtuous. 9.30 has an adorer of very bad conduct. Purohit: 'thirst after truth', not wealth. |
| 7.17 | `bg_7_17_steadfast` | Stands | A. Sa. P. R. T. | The man of Knowledge is constantly joined to Krishna himself (for Purohit, a condition of being best). | Premise gives permanent general discipline; dissenters give constant union with or attachment to Krishna. Gambirananda and Sivananda fit. |
| 7.19 | `bg_7_19` | Open wording | A. R. P. | At the end of many births the man of Knowledge takes refuge in Krishna (Purohit: realizes him as he is). | Prapadyate is encoded as refuge in 7.14 and 7.15, but as attaining here. All seven say 'after many births'; the premise drops it. |
| 7.20 | `bg_7_20` | Open wording | Si. P. R. T. | Those whose wisdom is taken away by desires resort to other deities. | Dissenters go from desire-robbed wisdom to other gods; the premise goes from other gods to desire. Gambirananda, Adidevananda, Sankaranarayan are neutral. |
| 7.22 | `bg_7_22` | Stands | P. | Whoever worships one form alone with real faith has his desires fulfilled through that form. | Purohit strays from the Sanskrit. Premise grants every object desired at the time, not only what was sought from the deity. |
| 7.24 | `bg_7_24` | Stands | Si. Sa. P. R. T. | Those who take Krishna, the Unmanifest, to be manifest or embodied like a man do not know him. | The error differs: 'has become manifest' (Gambirananda, Adidevananda; vyaktim āpannam) versus 'is manifest/human'. The conclusion is agreed. |
| 7.26 | `bg_7_26_unknown` | Supplied | G. Si. A. Sa. P. R. T. | No one at all knows Krishna (Ramsukhdas: no deluded person does). | The exception for those who take refuge is in no translation. Ramsukhdas, who also restricts it, is nearest. 7.3 does force some exception. |
| 7.27 | `bg_7_27` | Open wording | Sa. P. R. | Beings are deluded at the time of creation (Sankaranarayan), or simply while living in the world (Purohit, Ramsukhdas). | Sarge can be birth or creation. Premise has no exception for Krishna, who is a Person here and says he has had births. |
| 7.28 | `bg_7_28` | Open wording | P. R. T. | Those of virtuous deeds whose accumulated sin has been destroyed are free of delusion and worship Krishna. | Premise requires that no sin be incurred ever after; none states that. Dissenters say past sin is destroyed; the others say it has ended. |
| 7.29 | `bg_7_29` | Stands | Sa. P. | They realize that all is Brahman (Sankaranarayan), or the Supreme Spirit that is their own Self (Purohit). | The aim, freedom from old age and death, is replaced by general striving for perfection in yoga. |
| 7.30 | `bg_7_30` | Stands | P. | Those who see Krishna so live in him even at the hour of death. | Purohit is loose; viduḥ is 'know'. The other six match. |
| bridge | `interp_bg_7_crossing_ends_delusion` | Supplied |  | – | Bridge. Nearest: Sivananda, Sankaranarayan and Purohit, who render Maya as 'illusion', so crossing it all but means the end of delusion. |
| bridge | `interp_bg_7_knowing_krishna_is_knowledge` | Supplied |  | – | Bridge. Nearest: Adidevananda 7.2, 'this knowledge of God'. None equates knowing Krishna with being the jñānin of 7.16-19. |

Agreed: `bg_7_1`, `bg_7_3`, `bg_7_6_origin`, `bg_7_7_strung`, `bg_7_12`, `bg_7_13`, `bg_7_17_excels`, `bg_7_17_dear`, `bg_7_18_self`, `bg_7_18_set`, `bg_7_23_limited`, `bg_7_23_gods`, `bg_7_23_devotees`, `bg_7_25`, `bg_7_26_knows`.

### Chapter 8

19 premises: 12 agreed, 2 stands, 1 open wording, 3 supplied, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 8.6 | `bg_8_6` | Stands | Sa. P. R. | One attains the being remembered at death if one has constantly thought of it (Sankaranarayan); Ramsukhdas dates the absorption from the last thought. | Premise infers lifelong absorption from the last thought. Purohit omits absorption. Ramsukhdas makes the attaining a birth. |
| 8.8 | `bg_8_8` | Supplied |  | – | Object swapped: all say meditating on and reaching 'the supreme (divine) Person/Spirit'. None names Krishna here; the docstring does not say this is a choice. |
| 8.13 | `bg_8_13` | Correct | P. R. T. | He must also have closed the senses, held the mind in the heart and fixed the breath in the head. | 8.12 has only participles and runs into 8.13. The premise drops these conditions because of the English full stop. Sankaranarayan: 'attain My State'. |
| 8.16 | `bg_8_16_worlds` | Open wording | Sa. P. | People return from every world (Sankaranarayan); the worlds themselves come and go (Purohit). | 'Being there does not secure one against return' is weaker than any translation; the others call the worlds themselves subject to return. |
| 8.17 | `bg_8_17` | Supplied |  | – | Endless alternation is stated by none. 8.17 gives lengths only; nearest is 'born again and again' in 8.19, said of beings. |
| 8.19 | `bg_8_19` | Supplied | G. Si. A. Sa. P. R. T. | The very same multitude, all of it, dissolves at night and is born again at day, helplessly. | The exception for the released is in no translation of 8.19. 'Helplessly' and the dissolving are also left out. 8.16 does call for an exception. |
| 8.25 | `bg_8_25` | Stands | R. | The desire-driven man who departs by the dark path reaches the lunar light and returns. | Ramsukhdas glosses yogi as sakāma. Reading 'yogi' as one who practices but may lack yoga is supplied; the rest just say yogi. |

Agreed: `bg_8_14`, `bg_8_16`, `bg_8_18_emerge`, `bg_8_18_dissolve`, `bg_8_20`, `bg_8_21`, `bg_8_24`, `bg_8_26_bright`, `bg_8_26_dark`, `bg_8_27`, `bg_8_28`, `interp_bg_8_knowing_all_three`.

### Chapter 9

22 premises: 11 agreed, 4 stands, 4 open wording, 3 supplied.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 9.5 | `bg_9_5_dwell` | Stands | P. | Beings do not consciously abide in Krishna. | Purohit adds 'consciously'. Sanskrit uses the same mat-sthāni in 9.4 and 9.5, so two separate senses of 'in' are supplied. |
| 9.7 | `bg_9_7_return` | Supplied | Sa. | All beings enter Krishna's Nature at the end of an age of the universe. | The return is agreed. Equating the end of a kalpa with each Night of Brahma is in no translation here. |
| 9.7 | `bg_9_7_project` | Supplied | Sa. | Krishna sends beings forth again at the beginning of the next age of the universe. | The projecting is agreed. Same supplied link of kalpa with Brahma's Day and Night as in bg_9_7_return. |
| 9.12 | `bg_9_12` | Stands |  | – | All say demonic nature, none "evildoer". But 7.15 ties the two with the same words (*mūḍhāḥ*, *āsuram*), so the link has a basis. |
| 9.15 | `bg_9_15` | Open wording | G. A. Sa. R. | Knowledge-sacrifice belongs to the worshippers of oneness only; others worship in other ways (Adidevananda: one mode, the One in many forms). | That all of them worship Krishna is agreed. Three ways, all by knowledge-sacrifice, fits Sivananda best. |
| 9.22 | `bg_9_22` | Stands | G. | Those who have become non-different from Krishna and meditate on him are cared for by him. | Here the project's own base translator dissents; the other six read ananya as 'no one else'. |
| 9.25 | `bg_9_25` | Open wording | Si. P. | Worshippers of the deities who preside over the elements (Sivananda), or of powers of darkness (Purohit), go to them. | Bhūta is ambiguous. The manes are agreed, except Purohit's vaguer 'spirits'. |
| 9.26 | `bg_9_26` | Open wording | Si. A. Sa. P. | Krishna accepts the offering when it is made with devotion by one of pure or controlled mind. | Prayatātmanaḥ can be a condition; the premise drops it. Being a devotee also replaces offering this gift with devotion. |
| 9.28 | `bg_9_28` | Stands | P. | Through renunciation Arjuna will come to Krishna and be free. | Purohit reverses the order. Yoga of renunciation dropped. The condition is one moment, and is met vacuously if Arjuna is then doing nothing. |
| 9.29 | `bg_9_29_impartial` | Open wording | G. Si. A. Sa. R. T. | No one at all is dear to Krishna (Ramsukhdas: and no one is his hater). | 'Dear' is narrowed to 'favored by partiality'; only Purohit says that. Same word priya as 7.17, where the knower is dear. |
| 9.31 | `bg_9_31_devotee` | Supplied | Si. A. Sa. P. R. T. | Krishna's devotee never perishes, is never lost (Ramsukhdas: never falls). | Narrowed to 6.40's 'deplorable end'. The verb praṇaśyati is that of 2.63, whose ruin is excluded, and of 6.30, 'lost to Me'. |

Agreed: `bg_9_3`, `bg_9_4`, `bg_9_5_sustain`, `bg_9_13`, `bg_9_14`, `bg_9_21`, `bg_9_23`, `bg_9_29_mutual`, `bg_9_30`, `bg_9_31_peace`, `bg_9_32`.

### Chapter 10

12 premises: 8 agreed, 3 stands, 1 your choice.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 10.7 | `bg_10_7` | Stands | A. P. R. T. | Whoever truly knows this majesty comes to unwavering bhakti (Adidevananda, Ramsukhdas), meditation (Tejomayananda) or perfect peace (Purohit). | Verse says only 'yoga'; encoded as Disciplined (yukta of 2.66). Permanence comes from 'unwavering'. |
| 10.15 | `bg_10_15` | Your choice | Si. R. T. | Krishna himself knows himself by himself, with no claim that nobody else does. | svayam eva can mean 'you alone' or 'you yourself'. 10.14 denies it only of gods and demons (or sages), not of all others. |
| 10.8 | `bg_10_8` | Stands | P. | The wise worship Krishna; Purohit makes no realization the condition. | iti matva refutes Purohit. But all seven say 'the wise'; dropping that makes the premise stronger: everyone who realizes this adores. |
| 10.42 | `bg_10_42` | Stands | Sa. R. | Krishna pervades the whole universe with a part of himself. | vishtabhya is 'propping, supporting', so 'sustaining' is the better sense; 'pervading' is a different relation. |

Agreed: `bg_10_3`, `bg_10_5`, `bg_10_9`, `bg_10_10_given`, `bg_10_10_leads`, `bg_10_11_lamp`, `bg_10_11_darkness`, `bg_10_41`.

### Chapter 11

8 premises: 4 agreed, 1 stands, 1 open wording, 1 your choice, 1 too strong.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 11.32 | `bg_11_32` | Your choice | G. Si. A. Sa. P. R. T. | All the warriors arrayed there (enemy side only, per Ramsukhdas and Tejomayananda) will die even without Arjuna. | All say "all the warriors". Narrowing to those slain by Krishna is ours. Sivananda, Adidevananda and the Hindi two say the *hostile* armies, which would spare Arjuna without our narrowing. |
| 11.53 | `bg_11_53` | Open wording | R. | Whoever sees the four-armed form (not the cosmic form) has had single-minded devotion. | Gentle form was resumed in 11.50-51, so evam-vidha is ambiguous. 'Only by devotion' is explicit in Purohit and Ramsukhdas. |
| 11.54 | `bg_11_54_known` | Stands |  | By single-minded devotion Krishna can be known; that every such devotee will know him is not said. | All say "can be known". But 18.55 says outright "by devotion he knows Me", so the premise has support elsewhere. |
| 11.54 | `bg_11_54_seen` | Too strong | R. | By single-minded devotion Krishna can be seen; per Ramsukhdas, in the four-armed form. | All seven say 'can'. The premise guarantees every sole devotee a vision of the cosmic form; no translator promises that. |

Agreed: `bg_11_8`, `bg_11_24`, `bg_11_34_slain`, `bg_11_34_conquers`.

### Chapter 12

18 premises: 7 agreed, 9 stands, 1 supplied, 1 too strong.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 12.5 | `bg_12_5` | Stands | A. P. | The way of the unmanifest is hard for the embodied (Adidevananda); realizing Krishna as bodiless is hard (Purohit). | The verse stresses difficulty, which we do not encode. The attaining itself is promised in 12.4 ("they too reach Me"), so the premise is sound. |
| 12.9 | `bg_12_9` | Too strong | P. | Through constant practice one comes to fix the mind on Krishna (Purohit). | All give advice ("seek to attain Me"), none a promise. 8.8 does promise attainment by the yoga of practice, but for a mind that does not stray, which 12.9 supposes one lacks. |
| 12.12 | `bg_12_12_knowledge` | Stands | P. | Knowledge is superior to blind action. | abhyasa is 'practice'; Purohit's 'blind action' looks like a mistranslation. |
| 12.12 | `bg_12_12_meditation` | Stands | Sa. | Because of knowledge, meditation becomes pre-eminent; it is not ranked above knowledge. | Sankaranarayan takes the ablative as cause; after shreyah abhyasat the comparison is more natural. |
| 12.12 | `bg_12_12_renunciation` | Stands | Sa. | From meditation arises the renunciation of the fruits of action. | Sankaranarayan gives a causal chain, not a ranking; the parallel ablatives favour the ranking. |
| 12.14 | `bg_12_14` | Stands | A. | Whoever has these marks is dear, without devotion as a further condition. | Sanskrit has mad-bhaktah; Adidevananda omits it. 'Ever content' narrowed to content in the Self is supplied. |
| 12.15 | `bg_12_15` | Stands | T. | The devotee with these marks is dear; devotion is required. | Sanskrit has no word for devotee here; Tejomayananda adds it. Purohit has 'harm' for 'disturb'. |
| 12.16 | `bg_12_16` | Stands | A. P. | Whoever has these marks is dear, without devotion as a condition. | Sanskrit has mad-bhaktah; both omit it. 'No desires' is 'expects nothing' in Sankaranarayan and Purohit. |
| 12.17 | `bg_12_17` | Stands | P. | Whoever has these marks is dear, without devotion as a condition. | Sanskrit has bhaktiman. 'Gives up good and bad' as evenness is nearest to Purohit; the others say 'renounces both'. |
| 12.19 | `bg_12_19` | Stands | Sa. R. | Not 'homeless' but without fixed worldly thoughts (Sankaranarayan) or without attachment to dwelling and body (Ramsukhdas). | aniketa is literally 'homeless'. Ramsukhdas also has 'reflective' for 'silent' (mauni). |
| bridge | `interp_bg_12_you_is_anyone` | Supplied |  | – | All seven address 'you', Arjuna. No translator states the generalization, so none comes nearest. |

Agreed: `bg_12_2`, `bg_12_4`, `bg_12_7`, `bg_12_8`, `bg_12_10`, `bg_12_12_peace`, `bg_12_20`.

### Chapter 13

23 premises: 9 agreed, 8 stands, 2 open wording, 1 supplied, 3 too strong.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 13.2 | `bg_13_2_knower` | Open wording | Sa. | The knower is he who sensitizes the body. | Verse names whoever knows the body; that the wearer's Self does so is supplied, nearest to Purohit ('sages call the Self'). |
| 13.3 | `bg_13_3` | Stands | R. T. | Krishna alone is the knower in all fields, so no other Self is one. | Hindi 'mujhe hi' is exclusive; the Sanskrit has chapi, 'also Me'. Sankaranarayan again has 'sensitizes'. |
| 13.3 | `bg_13_3_knowledge` | Stands | Sa. | Whoever knows the field and its knower understands Krishna. | matam mama is 'in My view', not 'understanding of Me'. |
| 13.7 | `bg_13_7` | Stands | A. | The aggregate is the basis of consciousness; sentience and fortitude are not separate parts of the field. | Adidevananda follows another word division (chetana-adhriti); the printed Sanskrit lists sentience and fortitude. |
| 13.12 | `bg_13_12` | Stands | Sa. | These marks are conducive to Knowledge, so whoever has them need not have it yet. | Ramsukhdas also calls them means (sadhana) but still says they are knowledge. The Sanskrit says 'this is knowledge'. |
| 13.22 | `bg_13_22_experiences` | Stands | P. | God, dwelling in Nature, experiences the qualities. | Purohit renders purusha as God, unlikely here. 'Seated in Nature' as 'has a body' is supplied by the encoding. |
| 13.22 | `bg_13_22_cause` | Stands | G. P. | Contact with the qualities, not attachment, causes births (Gambirananda); or God's affinity causes his embodiment (Purohit). | The docstring says 'attachment' where Gambirananda has 'Contact'; sanga allows both. 'Exactly those' and 'at life's end' are supplied. |
| 13.25 | `bg_13_25_meditation` | Too strong | P. R. | Some people realize the Self (the Supreme, per Purohit and Ramsukhdas) through meditation. | All seven say 'some realize'. That everyone who practices constantly will realize is supplied. |
| 13.25 | `bg_13_25_sankhya` | Too strong | P. R. | Some others realize the Self (the Supreme) through Sankhya. | 'Others through Sankhya' became: everyone who follows Sankhya will see the Self. |
| 13.25 | `bg_13_25_karma` | Too strong | P. R. | Still others realize the Self (the Supreme) through Karma-Yoga. | 'Still others through Karma-Yoga' became a guarantee from a single moment of karma-yoga. |
| 13.31 | `bg_13_31` | Open wording | G. Si. Sa. | One becomes, or is identified with, Brahman, which would be OneWithBrahman, not InBrahman. | InBrahman is 'established in Brahman' (2.72); no translator says that. The other four say 'attains'. Ramsukhdas takes 'the One' as Nature. |
| 13.34 | `bg_13_34` | Stands | Si. P. T. | One single Lord or knower illuminates the whole field (the universe, per Purohit), not each knower its own body. | kshetri is 'owner of the field'. 'One' grammatically belongs to the sun; Tejomayananda transfers it to the knower. |
| 13.35 | `bg_13_35_distinct` | Stands | Sa. | They know the inner Soul of the field, with no distinction stated. | antaram with the genitive dual is 'difference'. That those who know it reach the Supreme is not in this premise. |
| bridge | `interp_bg_13_immortality_releases` | Supplied |  | – | No translator equates them in these verses. Nearest: Sankaranarayan, 'freedom from death'. |

Agreed: `bg_13_2_field`, `bg_13_13`, `bg_13_20_born`, `bg_13_24`, `bg_13_26`, `bg_13_29_injury`, `bg_13_29_goal`, `bg_13_32_acts`, `bg_13_32_tainted`.

### Chapter 14

24 premises: 12 agreed, 7 stands, 1 open wording, 3 supplied, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 14.2 | `bg_14_2_pain` | Stands | R. | Those who share Krishna's nature are not pained at the great dissolution (mahapralaya), not said of Brahma's nightly one. | Encoded with Brahma's night (8.18); Ramsukhdas says the great dissolution. The others say only 'dissolution'. Pain and its absence are agreed. |
| 14.5 | `bg_14_5` | Open wording | G. A. P. T. | All three qualities bind the immutable Self (dehin) to the body. | Encoded bound party is the person; these name Self or spirit. 'At least one' and the exception for those beyond are supplied. Gambirananda's 'embodiments' drops binding (mistranslation). |
| 14.7 | `bg_14_7` | Correct | G. Si. A. Sa. P. R. T. | Whoever rajas binds is attached to action itself. | SeeksResult means thirsting for an act's result. All seven, and karma-sanga, say attachment to action (Purohit: fondness for activities); nobody mentions results. |
| 14.9 | `bg_14_9` | Supplied |  | Sattva attaches one to happiness, rajas to action, tamas to negligence, with no condition about predominance. | 'Whichever predominates binds' and the exception for those beyond are in no translation of 14.9. Nearest: Sankaranarayan ('dominates the Embodied') and Ramsukhdas ('conquers'). |
| 14.10 | `bg_14_10` | Stands | P. | Tamas prevails when it is itself overcome by sattva and rajas. | Purohit's last clause is reversed against the Sanskrit, a slip. The other six agree. 'No other predominates' is a fair inference. |
| 14.16 | `bg_14_16` | Stands | R. | The fruit of rajasic action is sorrow: whoever does a rajasic act sorrows later. | Ramsukhdas: fruit of rajasic karma, not of rajas predominating; the verse's first word is karmanah. Exception for those beyond is supplied. |
| 14.14 | `bg_14_14` | Stands | T. | Who dies in sattva attains the pure heavenly worlds of those who do the best deeds. | Tejomayananda: heavens of doers of best deeds, against 'vidam' (knowers). Exception for the released is supplied. |
| 14.15 | `bg_14_15_rajas` | Stands | R. | Who dies in rajas is born in a human womb. | Ramsukhdas says simply 'human birth'; Tejomayananda joins both readings. Exception for the released is supplied. |
| 14.18 | `bg_14_18` | Supplied | G. Si. A. Sa. P. R. T. | Those established in sattva as their way of living rise, the rajasic stay in the middle, the tamasic sink. | No one ties it to which quality predominates at the dying moment; they describe settled character. Purohit reads evolution or decline without any death. |
| 14.25 | `bg_14_25` | Stands | G. Si. Sa. | Whoever has these marks has gone beyond the dualities (Gambirananda, Sivananda) or the bonds, having given up the fruits of actions (Sankaranarayan). | Sanskrit gunatita and sarvarambha support the encoding; the dissenting renderings look mistaken. 'Wise' (dhira) is left out. |
| 14.26 | `bg_14_26` | Stands | Si. Sa. P. | The devotee actually becomes Brahman (Sankaranarayan, Purohit), or crosses beyond the dualities (Sivananda). | Kalpate means 'is fit for', and gunan means qualities, so the Sanskrit backs the encoding. |
| bridge | `interp_bg_14_binding_is_attachment` | Supplied |  | – | Joins 14.5-9 to 13.22. Nearest is Adidevananda 14.9 ('generates attachment'), but to pleasure, action and negligence, not to the qualities themselves. |

Agreed: `bg_14_6`, `bg_14_8`, `bg_14_11`, `bg_14_12`, `bg_14_13`, `bg_14_17_sattva`, `bg_14_17_tamas`, `bg_14_15_tamas`, `bg_14_19`, `bg_14_20_free`, `bg_14_20_sorrow`, `bg_14_20_immortal`.

### Chapter 15

22 premises: 10 agreed, 8 stands, 2 open wording, 2 supplied.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 15.4 | `bg_15_4_refuge` | Stands | A. Sa. P. | One should take refuge in the primal Person (Adidevananda); the yogi attains only him (Sankaranarayan). | Prapadye is 'I take refuge'. Attributing it to every seeker is supplied, as is that the primal Person is Krishna; Purohit has no refuge. |
| 15.8 | `bg_15_8` | Stands | Sa. P. | The Supreme Lord himself, entering and leaving bodies, takes the senses along. | Ishvara is God for Purohit and apparently Sankaranarayan. Others read the soul; the context of 15.7 supports them. |
| 15.9 | `bg_15_9` | Stands | P. R. | Whoever experiences objects does so by resting on the mind, through the five senses (Ramsukhdas). | 'At least one' is weaker than all six; Ramsukhdas makes the mind always necessary. Purohit makes God the experiencer. |
| 15.10 | `bg_15_10_deluded` | Stands | Sa. P. | The deluded do not see that it is the Lord who dwells in, leaves and enjoys the body. | The object seen is the individual soul in the encoding; for Purohit, and apparently Sankaranarayan, it is the Lord of 15.8. |
| 15.10 | `bg_15_10_eye` | Supplied | Sa. P. | Those with the eye of wisdom see that it is the Lord who is present. | Condition is knowing field and knower; nobody says that here, only 'eye of knowledge'. The link is from 13.35's same phrase. Nearest: all, by that phrase. |
| 15.11 | `bg_15_11_yogis` | Stands | Sa. P. R. | The striving yogis realize the Supreme Reality within themselves. | Ramsukhdas: paramatma-tattva; Purohit and Sankaranarayan: Him, the Lord. Encoding has the individual soul, which enam naturally continues. |
| 15.11 | `bg_15_11_unprepared` | Stands | G. Sa. P. R. | Those who lack self-control and discernment do not see it, though striving. | Gambirananda and Sankaranarayan: uncontrolled, which the vocabulary expressly refuses to equate. Purohit: cannot control their minds. Ramsukhdas: object is God. 'Unintelligent' dropped. |
| 15.15 | `bg_15_15` | Open wording | Sa. P. R. | From Krishna come memory, knowledge and discernment (or removal of doubt), not their loss. | Apohana is loss for four translators; discernment for Sankaranarayan and Purohit, removal of doubts for Ramsukhdas. |
| 15.15 | `bg_15_15_vedas` | Stands | Sa. | Krishna is the author of the Vedas. | Sankaranarayan has author, against veda-vid (knower). Others agree. |
| 15.16 | `bg_15_16` | Open wording | G. Si. A. Sa. P. T. | All beings themselves (or all things, all elements), not just their bodies, are mutable. | Only Ramsukhdas says 'bodies of all beings'. Others say beings, life, things or elements; the encoding leaves whether souls belong unsaid. |
| 15.20 | `bg_15_20` | Stands | G. A. | Whoever understands this becomes wise and fulfills their duty. | Fulfilling one's duty is not having nothing left to do. Krita-kritya (done what was to be done) and the other translators support the encoding. |
| bridge | `interp_bg_15_goal_is_attaining_krishna` | Supplied | A. P. | The abode belongs to Krishna, his light or celestial home, and is not said to be Krishna himself. | 15.6 says only 'My abode'. Nearest: Ramsukhdas 15.4-5, glossing the supreme state as Paramatman, so attaining it is attaining him. |

Agreed: `bg_15_1`, `bg_15_4`, `bg_15_5`, `bg_15_7`, `bg_15_17_krishna`, `bg_15_17_other`, `bg_15_18_mutable`, `bg_15_18_immutable`, `bg_15_19_all`, `bg_15_19_adores`.

### Chapter 16

24 premises: 11 agreed, 7 stands, 4 open wording, 1 supplied, 1 too strong.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 16.3 | `bg_16_3` | Stands | P. R. T. | Whoever has attained the divine endowment bears these qualities as marks. | Abhijata (born to) supports the condition. 'Each at some time' is much weaker than every translator's 'belong to' or 'are the qualities of'. |
| 16.4 | `bg_16_4` | Stands | R. T. | Whoever has attained the demoniac endowment bears these vices as marks. | Same as 16.3: 'at some time' is weaker than 'belong to'. Tejomayananda names no person, only the endowment. |
| 16.5 | `bg_16_5` | Too strong | G. Si. Sa. R. T. | The divine nature is conducive to, or meant for, liberation, without a guarantee for everyone who has it. | Dative vimokshaya expresses purpose. Adidevananda and Purohit ('leads to') come nearest a guarantee; Gambirananda says it is Liberation. |
| 16.5 | `bg_16_5_arjuna` | Stands | P. R. T. | Arjuna has the divine nature now. | The vocabulary separates being born to a nature from having it. These three say he has or has attained it; abhijata supports 'born to'. |
| 16.7 | `bg_16_7_knows` | Open wording | A. Sa. P. | The demoniac know neither action nor renunciation (Sankaranarayan: neither origin nor dissolution). | Pravritti and nivritti allow several senses; Gambirananda and Sivananda give the encoded one. |
| 16.10 | `bg_16_10_notions` | Stands | G. A. Sa. R. | Out of delusion they seize ill-gotten wealth (Adidevananda), or hold evil intentions or obstinate insistences. | Asad-graha as false notions is backed by Sivananda, Purohit, Tejomayananda. Gambirananda's 'bad adjectives' looks like a corruption of 'objectives'. |
| 16.18 | `bg_16_18_hate` | Stands | G. Si. A. Sa. P. T. | They hate Krishna in all bodies and are envious or malicious, or slander others. | Translators say envious or malicious. But the Sanskrit word (*abhyasūyakāḥ*) is that of 3.32 (*abhyasūyantaḥ*), where our "fault-finder" comes from. Stands. |
| 16.19 | `bg_16_19` | Open wording | G. A. P. | Krishna casts them forever, so every later birth is demoniac. | Ajasram is 'forever' or 'continuous' for these, 'incessantly' or 'again and again' for others. Encoding casts only while one is demoniac at death. |
| 16.20 | `bg_16_20` | Open wording | G. A. Sa. P. | Birth after birth in demoniac wombs, they never reach Krishna and sink to the lowest state. | 'Never' (Gambirananda, Purohit) and 'lowest' (Adidevananda, Sankaranarayan) differ. 'Birth after birth' is reduced to the end of one life. |
| 16.21 | `bg_16_21_gate` | Stands | T. | Desire, anger and greed are the three doors to self-destruction. | Tejomayananda omits hell, against narakasya. 'Whoever enters does so through one' is a fair inference; that the gates lead to hell is not encoded. |
| 16.22 | `bg_16_22_good` | Stands | R. | Being free of the gates and also practicing one's good, one reaches the highest Goal. | Ramsukhdas makes practice a further condition, not a consequence. 'Freed' is read as free from now on forever, which no translator states. |
| 16.23 | `bg_16_23` | Open wording | Sa. R. | Whoever drops scripture and acts just as they please does not attain success (or purity). | Kama-karatah can mean at one's own will. Encoding asks only for some desire, not acting from it. Siddhi: success (Sankaranarayan), purity (Ramsukhdas). |
| bridge | `interp_bg_16_demoniac_is_evildoer` | Supplied |  | – | Nearest: Gambirananda and Sivananda 16.19 call them 'evil-doers', 'vilest'. No one refers to 7.15 or states an equivalence. |

Agreed: `bg_16_7_lacks`, `bg_16_10_desire`, `bg_16_15`, `bg_16_16_engrossed`, `bg_16_16_hell`, `bg_16_18_resort`, `bg_16_21_greed`, `bg_16_21_ought`, `bg_16_22_goal`, `bg_16_24_enjoined`, `bg_16_24_forbidden`.

### Chapter 17

12 premises: 6 agreed, 4 stands, 1 open wording, 1 your choice.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 17.4 | `bg_17_4` | Your choice |  | – | All seven say the sattvic worship gods (kind to recipient). The premise says only the converse: worship of gods shows sattvic faith. Purohit even has 'the true God'. |
| 17.18 | `bg_17_18` | Stands | P. R. | The result of rajasic austerity is uncertain and does not last. | Two make the fruit impermanent, not the practice. Premise also has the practice itself (e.g. truthfulness) lapse, whatever the later motive. |
| 17.24 | `bg_17_24` | Stands | Si. A. P. R. | Those who study or know Brahman, or follow the Vedas (Adidevananda: the first three stations), utter Om before these acts. | brahma-vādin is taken as expounder, student, knower, or follower of the Vedas. Om comes before the act; premise puts both at one time. |
| 17.25 | `bg_17_25` | Stands | R. | Seekers of liberation do these acts holding that all is for God ('Tat'), without desire for fruit; no utterance is claimed. | Six have 'uttering Tat'. The Sanskrit has only 'tad iti'; the uttering is carried over from 17.24. |
| 17.27 | `bg_17_27_steadfast` | Stands | Sa. | Performing sacrifice, austerity and gift is itself called sat. | Sankaranarayan drops steadfastness as a condition, against sthitiḥ. The faith condition is in no translation of 17.27; it is drawn from 17.28. |
| 17.27 | `bg_17_27_meant` | Open wording | Si. P. R. T. | Action done for the sake of God, the Supreme, is called sat. | Only Gambirananda and Adidevananda have 'for these'; Sivananda gives both; Sankaranarayan omits it. Faith condition comes from 17.28. |

Agreed: `bg_17_2`, `bg_17_6_torments`, `bg_17_6_resolve`, `bg_17_7`, `bg_17_28_asat`, `bg_17_28_avail`.

### Chapter 18

41 premises: 23 agreed, 9 stands, 2 open wording, 6 supplied, 1 correct.

| Verse | Premise | Group | Who differs | The other reading | Note |
|---|---|---|---|---|---|
| 18.5 | `bg_18_5_purify` | Stands | P. T. | These acts purify the seeker or aspiring soul. | Two read manīṣin as an aspirant; the premise says the already enlightened. Others say 'the wise'. |
| 18.8 | `bg_18_8` | Supplied |  | – | All say only 'does not gain the fruit (merit, benefit) of renunciation'. None says the fruit is peace; that is imported from 12.12. |
| 18.10 | `bg_18_10` | Open wording | G. Sa. R. T. | The tyāgin does not hate unbecoming (inauspicious, unskilled) action nor cling to becoming (auspicious, skilled) action. | Agreeable/disagreeable is Sivananda, Adidevananda and Purohit only, not base translator Gambirananda. Ramsukhdas and Tejomayananda also reverse the direction: whoever does not hate or cling is a tyāgin. |
| 18.14 | `bg_18_14` | Stands | Sa. P. R. | The fifth cause is destiny (Ramsukhdas: saṁskāra), not the divine. | All agree on five causes; only the fifth (daiva) differs, encoded as 'divine'. |
| 18.16 | `bg_18_16` | Open wording | G. Si. R. T. | Whoever sees the pure (absolute, isolated) Self as agent at all does not see rightly. | Both are possible: *kevalam* is "alone" or "pure, absolute". I called the English a flaw in Chapter 18; that was too strong. |
| 18.17 | `bg_18_17_kills` | Supplied | P. | One without pride and attachment does not kill even when he kills. | All speak of killing only; premise extends it to every act. Sankaranarayan ('[really]') and Tejomayananda ('in reality') come nearest. Purohit's condition is 'no pride'. |
| 18.17 | `bg_18_17_bound` | Stands | P. | One without pride, with intellect free of attachment, is not bound. | Adidevananda states 'I am the doer'; others say egoism or sense of I. Purohit's 'pride' is weak for ahaṅkṛto bhāvaḥ. |
| 18.47 | `bg_18_47_niyata` | Supplied |  | – | Verse says 'set by one's nature' in passing. None says own duty is obligatory; Sivananda and Adidevananda ('ordained by his own nature') come nearest. |
| 18.48 | `bg_18_48` | Stands | A. P. | All undertakings have some imperfection or defect. | doṣa: 'evil' in Gambirananda and Sivananda, 'harm' in Sankaranarayan, doṣa kept in Hindi. Adidevananda and Purohit mean flaws, not moral evil. |
| 18.54 | `bg_18_54_becomes` | Supplied |  | – | All say 'fit for' and then describe one who has become Brahman. None says everyone fit does become so; Purohit ('When he unites') comes nearest. |
| 18.54 | `bg_18_54_serene` | Stands | G. P. | Whoever has become Brahman has attained, or knows, the bliss of the Self. | prasannātmā means 'serene-minded', so the premise is better than its base translator Gambirananda here. |
| 18.58 | `bg_18_58_ruin` | Stands | Sa. | If Arjuna does not give up his sense of ego, he will perish. | Sankaranarayan departs from na śroṣyasi, 'will not listen'. Six agree with the premise. |
| 18.62 | `bg_18_62` | Stands | Sa. | Whoever takes refuge attains success and the eternal abode. | Sankaranarayan lacks 'peace', against śāntim. Others say refuge in 'Him', the Lord; premise takes that as refuge in Krishna. 'Supreme' and the eternal abode are dropped. |
| 18.66 | `bg_18_66` | Correct |  | – | All say Krishna will free (absolve, rescue) him from all sins. None says he sins no more; release from sins already incurred, and Krishna as releaser, are lost. |
| 18.71 | `bg_18_71` | Stands | P. | Whoever hears it with faith and without doubt reaches the worlds of the virtuous. | anasūya means not caviling, so Purohit is loose. 'Freed' is dropped, though all have it and four say from sins or evil. |
| 18.73 | `bg_18_73_memory` | Stands | Si. A. P. T. | Arjuna has gained knowledge. | smṛti is literally memory. Sivananda and Tejomayananda give both senses ('knowledge (memory)'). |
| 18.73 | `bg_18_73_fights` | Supplied |  | – | All say only 'I will do your word'. None mentions fighting, and a promise is turned into the fact that he fights. |
| bridge | `interp_bg_18_battle_still_before_him` | Supplied |  | – | Supplied from the story. 'I stand' (Gambirananda, Sankaranarayan, Adidevananda) comes nearest, but means standing firm. |

Agreed: `bg_18_5_ought`, `bg_18_7`, `bg_18_12_accrues`, `bg_18_12_never`, `bg_18_40`, `bg_18_41`, `bg_18_45`, `bg_18_46`, `bg_18_47`, `bg_18_50`, `bg_18_53`, `bg_18_54_same`, `bg_18_54_devotion`, `bg_18_56`, `bg_18_58_crosses`, `bg_18_59`, `bg_18_61`, `bg_18_63`, `bg_18_64`, `bg_18_73_after`, `bg_18_73_undeluded`, `bg_18_73_no_doubt`, `bg_18_73_grace`.

## The second check: the corrected wording

Three fresh readers compared 40 premises (every one that decisions 215–230 changed, and 4.35 and 11.32, which were kept) and two theorems (11.54, 12.9)
with the Sanskrit and the seven translators. They were not shown the reasons for the changes. Their main findings were then checked against the
Sanskrit. **No premise was found to contradict its verse.** The points below were then acted on: see decisions 231–235 in `COVERAGE.md`. The tables describe the state before that.

**Wording worth correcting**

| Verse | What is off | Proposal | Theorems that use it |
|---|---|---|---|
| 4.38 | The verse says "one *perfected* in yoga" (*yoga-saṁsiddhaḥ*). Ours asks for unbroken practice for ever after instead. And *kālena*, "in time", goes with *finds* for five translators; only Gambirananda joins it to "perfected". | A word for "perfected in yoga"; such a one finds Knowledge, then or later | 3 |
| 13.25, meditation | Ours says someone practices *at every later time*. The verse has only *dhyānena*, "through meditation". | Ask for practice at that time only, as the other two ways do | 1 |
| 9.9 | *Teṣu karmasu* is "to *those* acts", the creating of 9.7–8. Ours says every act. | Say it of the act of projecting only; the theorem `Ch09.bg_9_9` then has to be narrowed | 1 |
| 6.27 | *Śānta-rajasam*, "whose rajas is stilled". Ours only asks that rajas not predominate, so the promise reaches further. | A word for stilled rajas | 1 |

**Stronger than the verse, but supported by others: keep, and say so in the comment**

- 4.35: "in this way" (*evam*) is left out. Decided already (229).
- 3.29: the verse has "deluded *by the gunas*"; ours has all who are deluded. By 7.13 the gunas delude the whole world. 32 theorems use it.
- 7.28: the verse has the delusion *of the pairs of opposites*; ours has all delusion. 7.27 makes the one the cause of the other.
- 6.36: "can be attained" is read as "is attained" by one who strives for good. "By the proper means" (*upāyataḥ*) is not encoded.
- 17.4: "to no other kind" comes from the contrast of the three groups, not from a word of the verse. Accepted already (226).

**A choice of reading the comment should name**

- 10.2: "nobody" is 7.26; "comprehends", as against "knows", and the exception for Krishna himself are ours.
- 3.13: *santaḥ*, "the good", is read as describing those who eat the remnants, not as a further condition.
- 5.25: "doubt" or "duality" for *dvaidha*, three translators each. One sinless moment is enough for ours, while the comment says "any more".
- 5.14: "the Self" (three) or "the Lord" (four). 6.7: "composed" (four) or "present, manifest" (three).
- 2.50, 2.51: one moment of evenness is enough for ours; the verses do not say how long. 2.51 also leaves out the "state beyond evils".
- 4.10: "took refuge in Me" is left out.

**Comments that are inaccurate**

- 6.27: "'alone' is not encoded" suggests that the Sanskrit has "alone". It does not; only Gambirananda does.
- 11.32: "Arjuna is not among them *in any case*" holds only if *pratyanīkeṣu* means the enemy's ranks.
- 12.9: "practice leads to him by way of the steadiness" is not proved: that practice brings the steadiness is a hypothesis. Release comes from a bridge, not from 8.8.
- 11.54: Arjuna's devotion is credited to 11.53; the text gives it only in 11.53–54 together.
- `interp_bg_3_clinging_binds`: "four lean on it" names five verses, and the contrast it finds in 3.29 and 3.31 appears only by joining the two.
- 6.28 and 6.45: "easily" and "with effort" are not encoded, and the comments do not say so.
