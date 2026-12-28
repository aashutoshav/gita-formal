import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05

/-!
# Chapter 6: Dhyāna Yoga

Built on `Core.lean` and chapters 2 to 5, none of which is changed. The layout is the same as
before:

* `MeditationVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_6_<verse>`.
* `Interp` holds four bridge premises, named `interp_bg_6_…`.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "When A, then B" places
both sides at the same time. "Attains", "comes to" and "achieves" are read as "then or later".

**"Yogi" has two uses here.** One who *has* yoga is *yukta*, `Disciplined`, as in 2.66, 4.18 and
5.23. One who is still working at it `Practices` (6.10–15) or `Strives` (6.36, 6.43, 6.45). They
must differ: whoever has yoga is released (`yogi_is_released`), while the one who falls from yoga
is born again if he dies so (6.41).

**Flaws in the source.**

* 6.30: the data has "I do not lose sight of him, and he also is not lost to My vision", which
  says one thing twice. The Sanskrit in `data/verse.json` is mutual: *I* am not lost to him, and
  he is not lost to Me. The other translations agree with the Sanskrit. Only the second clause is
  a premise.
* 6.35: the data calls the mind "untamable" and then says that it can be controlled. The Sanskrit
  *durnigraha* is "hard to restrain". Nothing here says that it cannot be tamed.
* 6.1: "does not keep afire" should be "does not keep a fire" (*niragni*).
-/

namespace Gita.Ch06

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- What is "said to be the means" in 6.3. -/
inductive Means | action | calm
  deriving DecidableEq, Repr

/-- The immoderate habits of 6.16. -/
inductive Excess | overeating | notEating | oversleeping | stayingAwake
  deriving DecidableEq, Repr

/-- The families of 6.41–42. -/
inductive Family | piousAndProsperous | wiseYogis
  deriving DecidableEq, Repr

/-- Those a yogi is higher than (6.46). -/
inductive Aspirant | austerity | knowledge | action
  deriving DecidableEq, Repr

class MeditationVocab [World] where
  /-- Is a monk (*sannyāsin*, 6.1–2). Not the same as `RenouncesActions`, the *path* of 5.2; see
  `monk_is_not_the_renouncer_of_5_2`.

  **Accepted by the project author.** -/
  Monk : Person → Time → Prop
  /-- Has *saṅkalpa*. One Sanskrit word stands behind three English ones: "expectations" (6.2),
  "thought" (6.4) and the "thoughts" from which desires arise (6.24). They are one predicate.

  **Accepted by the project author.** -/
  HasExpectations : Person → Time → Prop
  /-- Wishes to ascend to (Dhyana-) yoga (6.3). -/
  WishesToAscend : Person → Time → Prop
  /-- `IsMeansFor p m t`: `m` is the means for `p` (6.3). -/
  IsMeansFor : Person → Means → Time → Prop
  /-- One's self is one's friend (6.5–6). Here "self" is the person's body, mind and organs, as
  6.7 says, and not the *atman*.

  **Accepted by the project author.** -/
  OwnFriend : Person → Time → Prop
  /-- One's self acts like an enemy (6.5–6). -/
  OwnEnemy : Person → Time → Prop
  /-- The supreme Self of the person is *samāhita*, composed (6.7). The English of the data has "becomes manifest".
  Distinct from `ManifestAt`, which 2.25 denies of the Self; see `composed_is_not_manifest`.

  **Accepted by the project author.** -/
  SelfComposed : Person → Time → Prop
  /-- Concentrates the mind in the manner of 6.10–14 (*yuñjan*, 6.15, 6.28; *abhyāsa*, 6.35). -/
  Practices : Person → Time → Prop
  /-- The mind is under control (6.15, 6.18, 6.36). Distinct from `SensesControlled`: 3.42 ranks
  the mind above the organs, and here its control is won by long practice (6.35).

  **Accepted by the project author.** -/
  MindControlled : Person → Time → Prop
  /-- Abides in Krishna (6.31). -/
  AbidesInKrishna : Person → Time → Prop
  /-- Has the peace that abides in Krishna (6.15, *mat-saṁsthā śāntiḥ*). What abides in him is the peace, so this is not
  `AbidesInKrishna`. -/
  HasPeaceInKrishna : Person → Time → Prop
  /-- Is given to the immoderate habit (6.16). -/
  GivenTo : Person → Excess → Time → Prop
  /-- Sees the Self by the self (6.20). -/
  SeesSelf : Person → Time → Prop
  /-- The person's rajas is stilled (*śānta-rajas*, 6.27). More than that it does not predominate.

  **Accepted by the project author.** -/
  RajasStilled : Person → Time → Prop
  /-- The absolute, supreme Bliss (6.21, 6.27–28). -/
  AbsoluteBliss : Person → Time → Prop
  /-- Sees the Self in everything and everything in the Self (6.29). It describes how the yogi
  *sees*. Whether there is one Self is left open; see `bg_6_29_one_self`.

  **Accepted by the project author.** -/
  SeesSelfInAll : Person → Time → Prop
  /-- Sees Krishna in everything and all things in Krishna (6.30). -/
  SeesKrishnaInAll : Person → Time → Prop
  /-- Is lost to Krishna's vision (6.30). -/
  LostToKrishna : Person → Time → Prop
  /-- Is established in unity (*ekatva*, 6.31). What is one with what is not analyzed. -/
  EstablishedInUnity : Person → Time → Prop
  /-- Judges happiness and sorrow in all beings by the standard one applies to oneself (6.32). -/
  FeelsAsOwn : Person → Time → Prop
  /-- Is considered best among yogis (6.32, 6.47). Not assumed to single out one person or one
  kind of person, since the two verses describe it differently.

  **Accepted by the project author.** -/
  BestYogi : Person → Time → Prop
  /-- The mind is fixed on Krishna (6.14, 6.47). -/
  MindOnKrishna : Person → Time → Prop
  /-- Strives for perfection in yoga (6.36, 6.43, 6.45). -/
  Strives : Person → Time → Prop
  /-- The mind has become deflected from yoga (6.37). -/
  Deflected : Person → Time → Prop
  /-- Engaged in good (6.40). -/
  EngagedInGood : Person → Time → Prop
  /-- Meets with a deplorable end (6.40). Distinct from `Ruined`, the loss of understanding in
  2.63; see `deplorable_end_is_not_ruin`.

  **Accepted by the project author.** -/
  DeplorableEnd : Person → Time → Prop
  /-- Resides in the worlds of the righteous (6.41). -/
  InRighteousWorlds : Person → Time → Prop
  /-- Has been born into a family of that kind (6.41–42). -/
  BornInto : Person → Family → Time → Prop
  /-- Is endowed with the wisdom acquired in the previous body (6.43). -/
  RegainsWisdom : Person → Time → Prop
  /-- Has achieved the highest Goal (*parā gati*, 6.45). -/
  AtHighestGoal : Person → Time → Prop
  /-- A yogi is higher than those (6.46). -/
  YogiHigherThan : Aspirant → Prop

export MeditationVocab (Monk HasExpectations WishesToAscend IsMeansFor OwnFriend OwnEnemy
  SelfComposed Practices MindControlled AbidesInKrishna HasPeaceInKrishna GivenTo SeesSelf RajasStilled AbsoluteBliss
  SeesSelfInAll SeesKrishnaInAll LostToKrishna EstablishedInUnity FeelsAsOwn BestYogi
  MindOnKrishna Strives Deflected EngagedInGood DeplorableEnd InRighteousWorlds BornInto
  RegainsWisdom AtHighestGoal YogiHigherThan)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab]

/-- 6.4: who "is said to be established in Yoga" (*yogārūḍha*, the "ascended" of 6.3): one not
attached to sense-objects or actions, who has given up thought about everything. The verse is
definitional. That one is not attached to actions is part of `Unattached`. -/
structure Ascended (p : Person) (t : Time) : Prop where
  unattached : Unattached p t
  no_thought : ¬ HasExpectations p t

/-- 6.17: moderate in food, movement, sleep and waking. Read as: given to none of the excesses of
6.16. Moderate effort in works is not encoded. -/
def Moderate (p : Person) (t : Time) : Prop := ∀ e, ¬ GivenTo p e t

/-- 6.20–21: the state in which the restrained mind is withdrawn, one sees the Self by the self,
is contented in the Self alone, and experiences the absolute Bliss. -/
structure Absorption (p : Person) (t : Time) : Prop where
  restrained : MindControlled p t
  sees : SeesSelf p t
  content : ContentInSelf p t
  bliss : AbsoluteBliss p t

/-- 6.37: the one Arjuna asks about, who has faith, lacks diligence, and whose mind becomes
deflected from yoga. -/
structure FallenFromYoga (p : Person) (t : Time) : Prop where
  faithful : Faithful p t
  not_diligent : ¬ Diligent p t
  deflected : Deflected p t

/-- `NewBodyAt p t t'`: at `t'` the person has a body that they did not have at `t`. -/
def NewBodyAt (p : Person) (t t' : Time) : Prop := ∃ b, Wears p b t' ∧ ¬ Wears p b t

/-! ## Textual premises -/

class Textual : Prop where
  -- Monk and yogi
  /-- 6.1: one who performs an action that is his duty, without depending on the result, is a
  monk. "Not depending on the result" is seeking no result.

  **Accepted by the project author.** -/
  bg_6_1 : ∀ p a t, Obligatory p a → Performs p a t → (∀ a', ¬ SeeksResult p a' t) → Monk p t
  /-- 6.2: "That which they call monasticism, know that to be Yoga." Read of persons: to be a monk
  is to have yoga. So the one of 6.1 is "a monk *and a yogi*".

  **Accepted by the project author.** -/
  bg_6_2_same : ∀ p t, Monk p t ↔ Disciplined p t
  /-- 6.2: nobody who has not given up expectations can be a yogi. -/
  bg_6_2_expectations : ∀ p t, Disciplined p t → ¬ HasExpectations p t
  -- The means
  /-- 6.3: for one who wishes to ascend to yoga, action is the means. -/
  bg_6_3_wishes : ∀ p t, WishesToAscend p t → IsMeansFor p .action t
  /-- 6.3: for one who has ascended, calm (*śama*) is the means. It cannot mean performing nothing; see
  `calm_is_not_performing_nothing`.

  The English of the data has "inaction alone", and an earlier version said that nothing else is a means. The Sanskrit has
  no "alone": its *eva* goes with "for that same person". Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_6_3_ascended : ∀ p t, Ascended p t → IsMeansFor p .calm t
  -- Self-mastery
  /-- 6.6: one who has conquered his own self is his own friend. "Conquered" (*jita*) is the word
  of 6.7, "control over the aggregate of his body and organs", so `SensesControlled` is reused. -/
  bg_6_6_friend : ∀ p t, SensesControlled p t → OwnFriend p t
  /-- 6.6: for one who has not, his self acts like an enemy. -/
  bg_6_6_enemy : ∀ p t, ¬ SensesControlled p t → OwnEnemy p t
  /-- 6.7: the supreme Self of one who has this control and is tranquil is composed (*samāhitaḥ*). The English of the
  data has "becomes manifest", and an earlier version followed it. The two Hindi translators have the supreme Self
  "present" or "attained"; the other four have "steady" or "balanced".

  **Accepted by the project author.** -/
  bg_6_7_composed : ∀ p t, SensesControlled p t → Peaceful p t → SelfComposed p t
  /-- 6.7: he should be poised amid cold and heat, happiness and sorrow. Read as a description, as
  5.20 was: the contacts that produce these (2.14) do not torment him. -/
  bg_6_7_poised : ∀ p t, SensesControlled p t → Peaceful p t → ∀ c, ¬ Tormented p c t
  /-- 6.9: he excels who has sameness of view toward friend, enemy and all the others listed. This
  is the equanimity toward all beings of 5.18. "Excels" is the word of 3.7. -/
  bg_6_9 : ∀ p t, SeesSameness p t → Excels p t
  -- Practice
  /-- 6.15: concentrating thus forever, the yogi of controlled mind achieves the peace that abides
  in Krishna and culminates in liberation. It is the *peace* that abides in him.

  An earlier version said that the yogi does. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_6_15 : ∀ p t, MindControlled p t → (∀ t', t ≼ t' → Practices p t') →
    ∃ t', t ≼ t' ∧ Peaceful p t' ∧ HasPeaceInKrishna p t' ∧ ∃ u, t' ≼ u ∧ Released p u
  /-- 6.16: yoga is not for one who eats or sleeps too much or too little. -/
  bg_6_16 : ∀ p e t, GivenTo p e t → ¬ Disciplined p t
  /-- 6.18: free from hankering for all objects, the controlled mind resting solely in the Self,
  one is said to be Self-absorbed (*yukta*). "Resting in the Self" is 2.53's steadfastness. -/
  bg_6_18 : ∀ p t, (∀ o, ¬ Desires p o t) → MindControlled p t → SteadfastInSelf p t →
    Disciplined p t
  -- The state of yoga
  /-- 6.21: bliss is happiness. Both are *sukha*, the word of 2.66. -/
  bg_6_21_happy : ∀ p t, AbsoluteBliss p t → Happy p t
  /-- 6.21: established in this state, one does not swerve from Reality. Read as: goes on seeing
  the Self. -/
  bg_6_21_unswerving : ∀ p t, Absorption p t → ∀ t', t ≼ t' → SeesSelf p t'
  /-- 6.22: and is not perturbed even by great sorrow. -/
  bg_6_22 : ∀ p t, Absorption p t → ¬ Perturbed p t
  /-- 6.23: yoga is severance of contact with sorrow. Read in one direction: whoever has yoga has
  no sorrow. The converse would make a yogi of anyone who happens to be free of sorrow. -/
  bg_6_23 : ∀ p t, Disciplined p t → ¬ Sorrowful p t
  /-- 6.24: desires arise from thoughts (*saṅkalpa*). Read as: where there is desire, there is
  *saṅkalpa*. -/
  bg_6_24 : ∀ p o t, Desires p o t → HasExpectations p t
  /-- 6.27: supreme Bliss comes to the yogi whose mind is tranquil, whose rajas is stilled (*śānta-rajasam*), who
  is identified with Brahman and untainted. "Identified with Brahman" is *brahma-bhūta*, as in
  5.24, so `InBrahman` is reused. The English has "to this yogi *alone*"; the Sanskrit does not.

  **Accepted by the project author.** -/
  bg_6_27 : ∀ p t, Peaceful p t → RajasStilled p t → InBrahman p t →
    FreeOfSin p t → ∃ t', t ≼ t' ∧ AbsoluteBliss p t'
  /-- 6.28: constantly concentrating thus, the taintless yogi attains the absolute bliss of
  contact with Brahman. "Easily" (*sukhena*) is not encoded.

  **Accepted by the project author.** -/
  bg_6_28 : ∀ p t, (∀ t', t ≼ t' → Practices p t') → FreeOfSin p t →
    ∃ t', t ≼ t' ∧ AbsoluteBliss p t'
  -- The vision of sameness
  /-- 6.29: one Self-absorbed through yoga, with the vision of sameness, sees the Self in
  everything and everything in the Self. -/
  bg_6_29 : ∀ p t, Disciplined p t → SeesSameness p t → SeesSelfInAll p t
  /-- 6.30: one who sees Krishna in everything and everything in him is not lost to his vision.
  The first clause is left out because the data garbles it; see the top of this file. -/
  bg_6_30 : ∀ p t, SeesKrishnaInAll p t → ¬ LostToKrishna p t
  /-- 6.31: established in unity and adoring Krishna as existing in all, one exists in him,
  whatever one's condition. -/
  bg_6_31 : ∀ p t, EstablishedInUnity p t → DevotionVocab.Devoted p t → AbidesInKrishna p t
  /-- 6.32: that yogi is considered best who judges others' happiness and sorrow as his own. -/
  bg_6_32 : ∀ p t, Disciplined p t → FeelsAsOwn p t → BestYogi p t
  -- Arjuna's two questions
  /-- 6.35: the mind is brought under control through practice and detachment. "Detachment"
  (*vairāgya*) is the dispassion of 2.52. "Can be" is read as: then or later, it is.

  **Accepted by the project author.** -/
  bg_6_35 : ∀ p t, (∀ t', t ≼ t' → Practices p t') → Dispassionate p t →
    ∃ t', t ≼ t' ∧ MindControlled p t'
  /-- 6.36: one who strives and has a controlled mind *can* attain yoga (*śakyaḥ*), "by the proper means" (*upāyataḥ*). The means are not
  encoded, nor is the first half, that yoga is hard to attain without such control. The logic has no abilities. Read as: whoever goes on striving, with the mind under control, does attain it, then or later. That is more than "can".

  An earlier version promised it to anyone who strives for a moment. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_6_36 : ∀ p t, (∀ t', t ≼ t' → Strives p t' ∧ MindControlled p t') → ∃ t', t ≼ t' ∧ Disciplined p t'
  /-- 6.40: "no one engaged in good meets with a deplorable end", here or hereafter. -/
  bg_6_40 : ∀ p t, EngagedInGood p t → ∀ t', t ≼ t' → ¬ DeplorableEnd p t'
  /-- 6.41–42: the one fallen from yoga is born in the house of the pious and prosperous, after
  residing in the worlds of the righteous, or else in a family of wise yogis. Birth is in a new
  body (6.43, "the previous body"). "Eternal years" cannot be endless, since a birth follows.

  **When it applies.** To one who is fallen at life's end (`AtLifesEnd`), like 2.22: 6.37 asks about
  the one who has *failed* to achieve perfection, and the answer describes what follows death. An
  earlier version applied to a fall at *any* moment, and so ruled out recovering within the same
  life; see `rebirth_from_any_fall_excludes_recovery`. Corrected at the project author's decision. -/
  bg_6_41 : ∀ p t, AtLifesEnd p t → FallenFromYoga p t →
    (∃ u t', t ≼ u ∧ u ≼ t' ∧ InRighteousWorlds p u ∧ BornInto p .piousAndProsperous t' ∧
      NewBodyAt p t t') ∨
    ∃ t', t ≼ t' ∧ BornInto p .wiseYogis t' ∧ NewBodyAt p t t'
  /-- 6.43: there he regains the wisdom acquired in the previous body, and strives for
  perfection. "There" is the birth of 6.41–42: `t` is the end of the life in which he fell, and at
  `t'` he has a new body. An earlier version left both out, so that someone already born into such a
  family would have been striving at the very moment of falling. Corrected at the project author's
  decision. -/
  bg_6_43 : ∀ p t f t', AtLifesEnd p t → FallenFromYoga p t → t ≼ t' → BornInto p f t' →
    NewBodyAt p t t' → RegainsWisdom p t' ∧ Strives p t'
  /-- 6.45: the yogi who strives *with effort* (*prayatnād yatamānaḥ*), purified from sin and perfected through many
  births, achieves the highest Goal. Read as: whoever keeps striving comes to it in the end, purified, however many
  births it takes. "With effort", and "perfected" apart from "purified", are not encoded.

  An earlier version promised it to whoever strives at one moment. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_6_45 : ∀ p t, (∀ t', t ≼ t' → Strives p t') → ∃ t', t ≼ t' ∧ FreeOfSin p t' ∧ AtHighestGoal p t'
  -- The best of yogis
  /-- 6.46: a yogi is higher than those of austerity, of knowledge and of action. -/
  bg_6_46 : ∀ x, YogiHigherThan x
  /-- 6.47: among all yogis, the best is the one who adores Krishna with faith, the mind fixed on
  him. -/
  bg_6_47 : ∀ p t, Disciplined p t → MindOnKrishna p t → Faithful p t →
    DevotionVocab.Devoted p t → BestYogi p t

/-! ## Interpretive bridges -/

class Interp : Prop where
  /-- 5.3 calls one who neither hates nor craves a man of *constant renunciation*
  (*nitya-sannyāsin*), and 6.1 says who is a monk (*sannyāsin*). The words are the same, but
  neither verse mentions the other. This joins them in one direction: whoever is a renouncer
  constantly is a renouncer.

  **Accepted by the project author.** -/
  interp_bg_6_constant_renouncer_is_monk : ∀ p t, ConstantRenouncer p t → Monk p t
  /-- 6.1 speaks of not depending on the result, 6.2 of giving up expectations as if it were the
  same matter ("for"). This makes the step: whoever seeks the result of an act has
  expectations.

  **Accepted by the project author.** -/
  interp_bg_6_seeking_is_expecting : ∀ p a t, SeeksResult p a t → HasExpectations p t
  /-- 6.40 argues that there is no ruin for the one fallen from yoga, "*for* no one engaged in good
  meets with a deplorable end". The unstated step: he was engaged in good.

  **Accepted by the project author.** -/
  interp_bg_6_yoga_is_good : ∀ p t, FallenFromYoga p t → EngagedInGood p t
  /-- 6.45 ends in "the highest Goal" without saying that there is no return from it. For the
  chapter to answer what finally becomes of the fallen yogi, that goal must be release.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 8 (8.21, the supreme Goal, from which none return)
  interp_bg_6_highest_goal_releases : ∀ p t, AtHighestGoal p t → Released p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Textual Interp

/-! ## Block 1: monk and yogi (6.1–6.4) -/

/-- 6.2 with 2.51: whoever has yoga desires nothing, seeks no result, and is wise, released
and unbound. Uses `bg_2_51` and `bg_2_51_wise`. Bridges: `interp_disciplined_is_yoga`,
`interp_action_bondage_is_rebirth`, `interp_bg_6_seeking_is_expecting`. -/
theorem yogi_is_released [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (p : Person) (t : Time)
    (d : Disciplined p t) : (∀ o, ¬ Desires p o t) ∧ (∀ a, ¬ SeeksResult p a t) ∧
      Enlightened p t ∧ Released p t ∧ ¬ BoundByAction p t :=
  have n := bg_6_2_expectations p t d
  have s : ∀ a, ¬ SeeksResult p a t := fun a h => n (interp_bg_6_seeking_is_expecting p a t h)
  have y := interp_disciplined_is_yoga p t d
  have e := bg_2_51_wise p t y s
  have r := bg_2_51 p t y s
  ⟨fun o h => n (bg_6_24 p o t h), s, e, r, fun b => interp_action_bondage_is_rebirth p t b r⟩

/-- 6.1–2: one who does his duty without depending on the result is a monk and a yogi, and by
2.51 is released. This is stronger than 3.19, which promises such a person the highest "then or
later". Bridges: those of `yogi_is_released`. -/
theorem bg_6_1 [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (p : Person) (a : Act) (t : Time)
    (ob : Obligatory p a) (h : Performs p a t) (n : ∀ a', ¬ SeeksResult p a' t) :
    Monk p t ∧ Disciplined p t ∧ Released p t :=
  have m := Textual.bg_6_1 p a t ob h n
  have d := (bg_6_2_same p t).1 m
  ⟨m, d, (yogi_is_released p t d).2.2.2.1⟩

/-- 5.12 with 6.1: whoever desires anything while doing an obligatory duty is bound, and so not released. He seeks some result, since
otherwise he would be a yogi (6.1), who desires nothing; and then 5.12 binds him. This does not need `interp_bg_3_clinging_binds`, which
`Ch05.delusion_binds` uses to say it of everyone deluded. Uses `bg_5_12_bound`. Bridges: those of `yogi_is_released`. -/
theorem desire_binds_in_duty [Ch02.Textual] [Ch02.Interp] [Ch05.Textual] [Textual] [Interp] (p : Person) (a : Act) (o : Obj) (t : Time)
    (ob : Obligatory p a) (h : Performs p a t) (d : Desires p o t) : BoundByAction p t ∧ ¬ Released p t :=
  have n : ¬ Disciplined p t := fun y => (yogi_is_released p t y).1 o d
  have s : ∃ a', SeeksResult p a' t := Classical.byContradiction fun x =>
    n (bg_6_1 p a t ob h fun a' y => x ⟨a', y⟩).2.1
  have b := bg_5_12_bound p t n ⟨o, d⟩ s
  ⟨b, interp_action_bondage_is_rebirth p t b⟩

/-- The same for whoever sins while doing an obligatory duty, since sin comes with desire (3.37). Uses `bg_3_37_sin` and `desire_binds_in_duty`.
Bridges: those of `yogi_is_released`. -/
theorem sin_binds_in_duty [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual] [Textual] [Interp] (p : Person) (a : Act) (t : Time)
    (ob : Obligatory p a) (h : Performs p a t) (s : IncursSin p t) : BoundByAction p t ∧ ¬ Released p t :=
  let ⟨o, d⟩ := bg_3_37_sin p t s
  desire_binds_in_duty p a o t ob h d

/-- 6.1, "not so is he who … is actionless": holding back the organs of action does not by itself
make a monk. It is proved from 3.4: that restraint need not free anyone from action, and a monk is
free. That the monk keeps no fire is not encoded. Uses `bg_3_4`.
Bridges: those of `yogi_is_released`. -/
theorem bg_6_1_not_by_restraint [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] [Interp] :
    ¬ ∀ p t, OrgansRestrained p t → Monk p t :=
  fun all => bg_3_4 fun p t r =>
    (yogi_is_released p t ((bg_6_2_same p t).1 (all p t r))).2.2.2.2

/-- 5.3 joined to 6.1–2: the constant renouncer has yoga and is released from the bondage of
action. The Sanskrit of 5.3 goes on to say just this ("free from the pairs of opposites, he is
easily freed from bondage"), a line that is missing from the English in `data/gita.json`.
Bridges: `interp_bg_6_constant_renouncer_is_monk` and those of `yogi_is_released`. -/
theorem constant_renouncer_is_released [Ch02.Textual] [Ch02.Interp] [Textual] [Interp]
    (p : Person) (t : Time) (r : ConstantRenouncer p t) :
    Yoga p t ∧ Released p t ∧ ¬ BoundByAction p t :=
  have d := (bg_6_2_same p t).1 (interp_bg_6_constant_renouncer_is_monk p t r)
  ⟨interp_disciplined_is_yoga p t d, (yogi_is_released p t d).2.2.2⟩

/-- Why the monk of 6.1–2 is not joined to the renouncer of actions of 5.2. If the two were one,
then by 6.2 renouncing actions would *be* having yoga, and every follower of Sankhya would already
have it. This is no contradiction, but 5.2 would rank yoga above itself, and 5.6 would say that
yoga is hard to attain without yoga. Bridges: `interp_bg_5_sankhya_renounces`,
`interp_disciplined_is_yoga`. -/
theorem monk_is_not_the_renouncer_of_5_2 [Ch02.Interp] [Ch05.Interp] [Textual]
    (joined : ∀ p t, RenouncesActions p t ↔ Monk p t) :
    (∀ p t, RenouncesActions p t ↔ Disciplined p t) ∧ ∀ p t, FollowsSankhya p t → Yoga p t :=
  have same : ∀ p t, RenouncesActions p t ↔ Disciplined p t :=
    fun p t => (joined p t).trans (bg_6_2_same p t)
  ⟨same, fun p t s => interp_disciplined_is_yoga p t
    ((same p t).1 (Ch05.Interp.interp_bg_5_sankhya_renounces p t s))⟩

/-- 6.3 against 3.5: if "calm" meant performing nothing, nobody could ever have ascended to
yoga. Uses `bg_3_5`. -/
theorem calm_is_not_performing_nothing [Ch03.Textual] [Textual]
    (misreading : ∀ p t, IsMeansFor p .calm t → ∀ a, ¬ Performs p a t) :
    ¬ ∃ p t, Ascended p t :=
  fun ⟨p, t, h⟩ => let ⟨a, ha⟩ := bg_3_5 p t
    misreading p t (bg_6_3_ascended p t h) a ha

/-- 6.3–4 with 4.18–20: what the calm can be instead. One who has ascended and is content in
the Self is steady, is still performing something, and really does nothing: the "inaction in
action" of 4.18. Uses `bg_2_55` and `Ch04.steady_inaction_in_action`.
Bridge: `interp_2_55_marks`. -/
theorem bg_6_3_calm [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] [Textual]
    (p : Person) (t : Time) (h : Ascended p t) (c : ContentInSelf p t) :
    IsMeansFor p .calm t ∧ Steady p t ∧ (∃ a, Performs p a t) ∧ ∀ a, ¬ ReallyDoes p a t :=
  have s := bg_2_55 p t (fun o d => h.no_thought (bg_6_24 p o t d)) c
  ⟨bg_6_3_ascended p t h, s, steady_inaction_in_action p t s⟩

/-- 6.3 with 5.21: whoever *stays* ascended does come to that contentment, and so to the inaction
in action of `bg_6_3_calm`. Uses `bg_5_21_self`. Bridge: `interp_2_55_marks`. -/
theorem ascended_comes_to_inaction [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual]
    [Ch05.Textual] [Textual] (p : Person) (t : Time) (h : ∀ t', t ≼ t' → Ascended p t') :
    ∃ t', t ≼ t' ∧ Steady p t' ∧ (∃ a, Performs p a t') ∧ ∀ a, ¬ ReallyDoes p a t' :=
  let ⟨t', l, c⟩ := bg_5_21_self p t (h t (Sorts.le_refl t)).unattached.objects
  ⟨t', l, (bg_6_3_calm p t' (h t' l) c).2⟩

/-! ## Block 2: self-mastery (6.5–6.9) -/

/-- 6.5: "oneself is indeed one's own friend; oneself is indeed one's own enemy." At any time one
is one or the other to oneself, and it turns on self-control. "One should save oneself by oneself"
is not encoded. -/
theorem bg_6_5 [Textual] (p : Person) (t : Time) : OwnFriend p t ∨ OwnEnemy p t := by
  by_cases c : SensesControlled p t
  · exact .inl (bg_6_6_friend p t c)
  · exact .inr (bg_6_6_enemy p t c)

/-- 6.7 against 2.25: the English "the supreme Self becomes manifest" cannot mean that it appears in the world
as bodies do. 2.25 calls the Self unmanifest, so nobody could then be both controlled and
tranquil. Uses `bg_2_25_unmanifest`. -/
theorem composed_is_not_manifest [Ch02.Textual] [Textual]
    (misreading : ∀ p t, SelfComposed p t → ManifestAt (.atman (selfOf p)) t) :
    ¬ ∃ p t, SensesControlled p t ∧ Peaceful p t :=
  fun ⟨p, t, c, h⟩ => bg_2_25_unmanifest _ t (misreading p t (bg_6_7_composed p t c h))

/-- 6.7 with 2.15: the controlled and tranquil one, whom cold and heat do not torment and who is
the same in happiness and sorrow, is fit for immortality. Honor and dishonor are not encoded. Uses
`bg_2_15`, `bg_2_61` and `Ch02.steady_has_yoga`. Bridge: `interp_disciplined_is_yoga`. -/
theorem bg_6_7 [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) (h : Peaceful p t) :
    SelfComposed p t ∧ EvenIn p .happinessSorrow t ∧ FitForImmortality p t :=
  have e := (steady_has_yoga p t (bg_2_61 p t c)).1 .happinessSorrow
  ⟨bg_6_7_composed p t c h, e, bg_2_15 p t (bg_6_7_poised p t c h) e⟩

/-- 6.8: one with organs under control is Self-absorbed (*yukta*), and a lump of earth and gold
are alike to him in that he desires neither. No new premise is needed; satisfaction with knowledge
and being unmoved are not needed either. Uses `bg_2_61` and `bg_2_66_wisdom`.
Bridge: `interp_2_55_marks`. -/
theorem bg_6_8 [Ch02.Textual] [Ch02.Interp] (p : Person) (t : Time) (c : SensesControlled p t) :
    Disciplined p t ∧ ∀ o, ¬ Desires p o t :=
  have s := bg_2_61 p t c
  ⟨Classical.byContradiction fun n => bg_2_66_wisdom p t n s, (interp_2_55_marks p t s).1⟩

/-- 6.9 with 5.18: from some time on, the learned excel. Uses `bg_5_18`. -/
theorem bg_6_9_learned [Ch05.Textual] [Textual] (p : Person) (l : Learned p) :
    ∃ t, ∀ t', t ≼ t' → Excels p t' :=
  let ⟨t, h⟩ := bg_5_18 p l
  ⟨t, fun t' lt => bg_6_9 p t' (h t' lt)⟩

/-! ## Block 3: practice, and the state it leads to (6.10–6.28) -/

/-- 6.16–17: whoever has yoga is moderate, and yoga is the destroyer of his sorrow. The second half
is 6.23. -/
theorem bg_6_17 [Textual] (p : Person) (t : Time) (d : Disciplined p t) :
    Moderate p t ∧ ¬ Sorrowful p t :=
  ⟨fun e g => bg_6_16 p e t g d, bg_6_23 p t d⟩

/-- 6.18 with 3.43: if from now on the controlled mind rests in the Self, then knowing the Self as beyond
the intellect is enough to come to yoga, then or later, since that ends desire. Uses `bg_3_43`. -/
theorem bg_6_18_knower [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (k : KnowsSelfBeyondIntellect p t) (m : ∀ t', t ≼ t' → MindControlled p t')
    (s : ∀ t', t ≼ t' → SteadfastInSelf p t') : ∃ t', t ≼ t' ∧ Disciplined p t' :=
  let ⟨t', l, n⟩ := bg_3_43 p t k (s t (Sorts.le_refl t))
  ⟨t', l, bg_6_18 p t' n (m t' l) (s t' l)⟩

/-- 6.20–23: the state described there is indeed yoga, "severance of contact with sorrow". In it
no object is desired, which is our reading of "does not consider any other acquisition to be
superior", and nothing perturbs. Uses `Ch02.bg_2_66` and `Ch02.bg_2_70_happy`. -/
theorem bg_6_20 [Ch02.Textual] [Textual] (p : Person) (t : Time) (a : Absorption p t) :
    Disciplined p t ∧ ¬ Sorrowful p t ∧ ¬ Perturbed p t ∧ (∀ o, ¬ Desires p o t) ∧
      ∀ t', t ≼ t' → SeesSelf p t' :=
  have h := bg_6_21_happy p t a.bliss
  have d := (bg_2_66 p t h).2.2
  ⟨d, bg_6_23 p t d, bg_6_22 p t a, bg_2_70_happy p t h, bg_6_21_unswerving p t a⟩

/-- 6.27, shortened: for one identified with Brahman, "untainted" need not be asked separately: he is steady, so
has yoga, and has cast off sin. Uses `Ch05.bg_5_20` and `Ch02.steady_has_yoga`. Bridge: `interp_disciplined_is_yoga`. -/
theorem bg_6_27 [Ch02.Textual] [Ch02.Interp] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (h : Peaceful p t) (r : RajasStilled p t) (b : InBrahman p t) :
    ∃ t', t ≼ t' ∧ AbsoluteBliss p t' :=
  Textual.bg_6_27 p t h r b (steady_has_yoga p t (Ch05.bg_5_20 p t b).1).2.2

/-- 6.28 with 2.66: constant concentration, free of sin, leads to bliss, and with it to yoga and
release. Uses `Ch02.bg_2_66`. Bridges: those of `yogi_is_released`. -/
theorem bg_6_28 [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (p : Person) (t : Time)
    (h : ∀ t', t ≼ t' → Practices p t') (n : FreeOfSin p t) :
    ∃ t', t ≼ t' ∧ AbsoluteBliss p t' ∧ Disciplined p t' ∧ Released p t' :=
  let ⟨t', l, b⟩ := Textual.bg_6_28 p t h n
  have d := (bg_2_66 p t' (bg_6_21_happy p t' b)).2.2
  ⟨t', l, b, d, (yogi_is_released p t' d).2.2.2.1⟩

/-! ## Block 4: the vision of sameness (6.29–6.32) -/

/-- 6.29 with 5.19–20: the vision of sameness suffices to see the Self in all, because it already
brings yoga. Uses `bg_5_19`, `Ch05.bg_5_20` and `bg_2_66_wisdom`. -/
theorem bg_6_29 [Ch02.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (s : SeesSameness p t) : SeesSelfInAll p t :=
  Textual.bg_6_29 p t (Classical.byContradiction fun n =>
    bg_2_66_wisdom p t n (Ch05.bg_5_20 p t (Ch05.Textual.bg_5_19 p t s)).1) s

/-- 6.29, "this Self existing in everything", is true whether there is one Self or many: by 2.24
*every* Self pervades everything. So the verse does not settle the question. Uses
`bg_2_24_omnipresent`. -/
theorem bg_6_29_either_way [Ch02.Textual] (p : Person) (e : Entity) : Pervades (selfOf p) e :=
  bg_2_24_omnipresent (selfOf p) e

/-- What a stronger reading of 6.29 would decide. If seeing the Self in all beings showed that the
seer's Self *is* everyone's, then one such seer would mean that there is only one Self. The project
leaves that open until chapter 13, so this is not a premise. Compare `Ch05.bg_5_7_one_self`. No
premise is used here. -/
theorem bg_6_29_one_self
    (stronger : ∀ p t, SeesSelfInAll p t → ∀ q, selfOf q = selfOf p)
    (seer : ∃ p t, SeesSelfInAll p t) : ∀ q r : Person, selfOf q = selfOf r :=
  let ⟨p, t, h⟩ := seer
  fun q r => (stronger p t h q).trans (stronger p t h r).symm

/-! ## Block 5: Arjuna's two questions (6.33–6.45) -/

/-- 6.33–36, the answer to "I do not see its steady continuance": constant practice and
dispassion lead to a controlled mind; and if it stays controlled, with striving, then to yoga, and so to release.
Bridges: those of `yogi_is_released`. -/
theorem bg_6_35_answer [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (p : Person) (t : Time)
    (h : ∀ t', t ≼ t' → Practices p t') (s : ∀ t', t ≼ t' → Strives p t')
    (v : Dispassionate p t) : ∃ t₁, t ≼ t₁ ∧ MindControlled p t₁ ∧
      ((∀ u, t₁ ≼ u → MindControlled p u) → ∃ t', t₁ ≼ t' ∧ Disciplined p t' ∧ Released p t') :=
  let ⟨t₁, l₁, m⟩ := bg_6_35 p t h v
  ⟨t₁, l₁, m, fun c =>
    let ⟨t₂, l₂, d⟩ := bg_6_36 p t₁ fun u l => ⟨s u (Sorts.le_trans l₁ l), c u l⟩
    ⟨t₂, l₂, d, (yogi_is_released p t₂ d).2.2.2.1⟩⟩

/-- 6.35 with 6.15 and 2.52, for Arjuna: once his mind is past delusion, constant practice alone
brings him to the peace that is in Krishna and to liberation. Uses `bg_2_52`. -/
theorem bg_6_15_arjuna [Ch02.Textual] [Textual] (t : Time) (d : ¬ Deluded arjuna t)
    (h : ∀ t', t ≼ t' → Practices arjuna t') :
    ∃ t', t ≼ t' ∧ Peaceful arjuna t' ∧ HasPeaceInKrishna arjuna t' ∧
      ∃ u, t' ≼ u ∧ Released arjuna u :=
  let ⟨t₁, l₁, m⟩ := bg_6_35 _ t h (bg_2_52 t d)
  let ⟨t₂, l₂, r⟩ := bg_6_15 _ t₁ m fun _ l => h _ (Sorts.le_trans l₁ l)
  ⟨t₂, Sorts.le_trans l₁ l₂, r⟩

/-- 6.40: there is no ruin for the one fallen from yoga, here or hereafter.
Bridge: `interp_bg_6_yoga_is_good`. -/
theorem bg_6_40 [Textual] [Interp] (p : Person) (t : Time) (f : FallenFromYoga p t) :
    ∀ t', t ≼ t' → ¬ DeplorableEnd p t' :=
  Textual.bg_6_40 p t (interp_bg_6_yoga_is_good p t f)

/-- Why the "ruin" that 6.40 denies is not the ruin of 2.63. By 2.62–63 desire, anger and delusion
all lead to the latter. So if 6.40 excluded it, nobody who desires anything or is deluded, as
Arjuna describes him in 6.38, could be among those who fall from yoga. Uses `bg_2_62_anger`,
`bg_2_63_memory`, `bg_2_63_understanding`, `bg_2_63_ruin` and `Ch02.anger_ruins`. -/
theorem deplorable_end_is_not_ruin [Ch02.Textual]
    (misreading : ∀ p t, FallenFromYoga p t → ∀ t', t ≼ t' → ¬ Ruined p t') :
    ¬ ∃ p t, FallenFromYoga p t ∧ ((∃ o, Desires p o t) ∨ Deluded p t) := by
  rintro ⟨p, t, f, ⟨o, d⟩ | d⟩
  · obtain ⟨t₁, l₁, a⟩ := bg_2_62_anger p o t d
    obtain ⟨t₂, l₂, r⟩ := anger_ruins p t₁ a
    exact misreading p t f t₂ (Sorts.le_trans l₁ l₂) r
  · obtain ⟨t₁, l₁, m⟩ := bg_2_63_memory p t d
    obtain ⟨t₂, l₂, u⟩ := bg_2_63_understanding p t₁ m
    obtain ⟨t₃, l₃, r⟩ := bg_2_63_ruin p t₂ u
    exact misreading p t f t₃ (Sorts.le_trans l₁ (Sorts.le_trans l₂ l₃)) r

/-- 6.41–42 in short: whoever dies fallen from yoga is born, then or later, into a good family, in a new body. -/
theorem fallen_is_born_again [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (f : FallenFromYoga p t) :
    ∃ t' h, t ≼ t' ∧ BornInto p h t' ∧ NewBodyAt p t t' :=
  (bg_6_41 p t e f).elim
    (fun ⟨_, t', l, l', _, b, n⟩ => ⟨t', _, Sorts.le_trans l l', b, n⟩)
    (fun ⟨t', l, b, n⟩ => ⟨t', _, l, b, n⟩)

/-- Why 6.41 speaks of life's end. Suppose instead that a fall at *any* moment leads to a new birth.
Then, if time is linear, nobody who once falls from yoga can recover and be freed within the same
life. The text does not say so. Uses `bg_2_51_unborn`. -/
theorem rebirth_from_any_fall_excludes_recovery [Ch02.Textual]
    (any_moment : ∀ p t, FallenFromYoga p t → ∃ t', t ≼ t' ∧ NewBodyAt p t t')
    (linear : ∀ a b : Time, a ≼ b ∨ b ≼ a) (p : Person) (t u : Time)
    (f : FallenFromYoga p t) (l : t ≼ u) (r : Released p u) :
    ∃ v, t ≼ v ∧ v ≼ u ∧ NewBodyAt p t v := by
  obtain ⟨t', l', b, w, n⟩ := any_moment p t f
  rcases linear t' u with h | h
  · exact ⟨t', l', h, b, w, n⟩
  · exact ⟨u, l, Sorts.le_refl u, b, bg_2_51_unborn p u r t' b h w, n⟩

/-- 6.41 with 2.51: whoever dies fallen from yoga does not have yoga then and is not released, since
the released take no new body. So he fell on the way to yoga and did not have it at the end. This
speaks of life's end only and not of earlier times. Uses `bg_2_51_unborn`.
Bridges: those of `yogi_is_released`. -/
theorem fallen_did_not_have_yoga [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (p : Person)
    (t : Time) (e : AtLifesEnd p t) (f : FallenFromYoga p t) : ¬ Released p t ∧ ¬ Disciplined p t :=
  have n : ¬ Released p t := fun r =>
    let ⟨t', _, l, _, b, w, w'⟩ := fallen_is_born_again p t e f
    w' (bg_2_51_unborn p t r t' b l w)
  ⟨n, fun d => n (yogi_is_released p t d).2.2.2.1⟩

/-- 6.40–45, the whole answer to 6.37: whoever dies fallen from yoga meets no deplorable end, is born
again with his wisdom restored, and strives; and if he keeps striving, in the end he is purified and released. This also
makes good 2.40's "no effort is wasted", which chapter 2 kept as data: the wisdom gained is not lost.
Bridges: `interp_bg_6_yoga_is_good`, `interp_bg_6_highest_goal_releases`. -/
theorem fallen_is_freed_if_he_strives [Textual] [Interp] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (f : FallenFromYoga p t) : (∀ t', t ≼ t' → ¬ DeplorableEnd p t') ∧
      ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ RegainsWisdom p t' ∧ Strives p t' ∧
        ((∀ u, t' ≼ u → Strives p u) → ∃ u, t' ≼ u ∧ FreeOfSin p u ∧ Released p u) :=
  let ⟨t', h, l, b, n⟩ := fallen_is_born_again p t e f
  have ⟨w, s⟩ := bg_6_43 p t h t' e f l b n
  ⟨bg_6_40 p t f, t', l, n, w, s, fun k =>
    let ⟨u, lu, i, g⟩ := bg_6_45 p t' k
    ⟨u, lu, i, interp_bg_6_highest_goal_releases p u g⟩⟩

/-! ## Block 6: the best of yogis (6.46–6.47) -/

/-- 6.46–47 with 6.1: Arjuna, told to "become a yogi", is one when he fights without seeking a
result, and is among the best if he also adores Krishna with faith, the mind fixed on him. Uses
`Ch02.bg_2_31`. Bridges: `interp_arjuna_kshatriya`, `interp_bg_3_own_duty_obligatory`. -/
theorem bg_6_47_arjuna [Ch02.Textual] [Ch02.Interp] [Ch03.Interp] [Textual] (t : Time)
    (f : Performs arjuna battle t) (n : ∀ a, ¬ SeeksResult arjuna a t) :
    Disciplined arjuna t ∧ (MindOnKrishna arjuna t → Faithful arjuna t →
      DevotionVocab.Devoted arjuna t → BestYogi arjuna t) :=
  have d := (bg_6_2_same _ t).1 (Textual.bg_6_1 _ _ t
    (Ch03.Interp.interp_bg_3_own_duty_obligatory _ _ bg_2_31.1) f n)
  ⟨d, bg_6_47 _ t d⟩

/-! ## Verses recorded as data -/

/-- 6.9: those toward whom one should have sameness of view. -/
def bg_6_9_persons : List String := [
  "a benefactor", "a friend", "an enemy", "a neutral", "an arbiter", "the hateful", "a relative",
  "good people", "sinners"]

/-- 6.10–14: the practice that `Practices` stands for. -/
def bg_6_10_practice : List String := [
  "staying alone in a solitary place", "mind and body controlled",
  "free from expectations and acquisition",
  "a firm seat in a clean place, neither too high nor too low, of cloth, skin and kusa-grass",
  "the mind one-pointed, its actions and those of the senses under control",
  "body, head and neck erect and still", "looking at the tip of the nose and not around",
  "placid, fearless, firm in the vow of celibacy", "the mind fixed on Krishna as the supreme goal"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨6, 10, .krishna, "A yogi should constantly concentrate, alone, in a solitary place."⟩,
  ⟨6, 11, .krishna, "The seat: firm, in a clean place, neither too high nor too low."⟩,
  ⟨6, 12, .krishna, "Seated there, one concentrates the mind for inner purification."⟩,
  ⟨6, 13, .krishna, "Body, head and neck erect and still, eyes on the tip of the nose."⟩,
  ⟨6, 14, .krishna, "Placid, fearless, celibate, with the mind fixed on Krishna."⟩,
  ⟨6, 19, .krishna, "The controlled mind is like a lamp in a windless place."⟩,
  ⟨6, 25, .krishna, "Withdraw gradually, fix the mind in the Self, and think of nothing."⟩,
  ⟨6, 26, .krishna, "Whenever the restless mind wanders away, bring it back to the Self."⟩,
  ⟨6, 33, .arjuna, "The mind is restless; he does not see how this yoga could last."⟩,
  ⟨6, 34, .arjuna, "Controlling the mind seems as hard as controlling the wind."⟩,
  ⟨6, 38, .arjuna, "Fallen from both, is he not ruined like a scattered cloud?"⟩,
  ⟨6, 39, .arjuna, "Only Krishna can dispel this doubt."⟩,
  ⟨6, 44, .krishna, "Past practice carries him on, even in spite of himself."⟩]

end Gita.Ch06
