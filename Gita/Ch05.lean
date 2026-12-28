import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04

/-!
# Chapter 5: Karma-Sannyāsa Yoga

Built on `Core.lean` and chapters 2 to 4, none of which is changed. The layout is the same as
before:

* `RenunciationVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_5_<verse>`.
* `Interp` holds the one bridge premise, `interp_bg_5_sankhya_renounces`.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "When A, then B" places
both sides at the same time. "Leads to", "attains" and "without delay" are read as "then or
later". Verses 5.8–9 share one translation, and so do 5.27–28; each pair is treated once.

**A flaw in the source at 5.19.** `data/gita.json` has "Here itself is *mirth* attained by
those whose minds are established in sameness". The Sanskrit in `data/verse.json` is *jitaḥ
sargaḥ*, "birth (creation) is conquered", and other translations in `data/translation.json`
agree with it, so "mirth" looks like a copying error. That clause is not a premise. In the
Sanskrit sense it is a theorem, `bg_5_19`.
-/

namespace Gita.Ch05

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- The two paths Arjuna asks about (5.1–2). -/
inductive Path | renunciation | karmaYoga
  deriving DecidableEq, Repr

/-- What the Self does not create for anyone (5.14). -/
inductive Bond | agency | actions | results
  deriving DecidableEq, Repr

class RenunciationVocab [World] where
  /-- Follows the path of renunciation of actions (*sannyāsa*, 5.1–2, 5.6). Not the same as
  performing no action, which 3.5 makes impossible: see `renunciation_is_not_inaction`. What it
  is, chapter 5 does not say; compare 6.1–2 and 18.2.

  **Accepted by the project author.** -/
  RenouncesActions : Person → Time → Prop
  /-- `PathExcels x y`: the path `x` is better than `y` (5.2). -/
  PathExcels : Path → Path → Prop
  /-- Properly resorts to Sankhya (5.4–5). -/
  FollowsSankhya : Person → Time → Prop
  /-- Speaks of Sankhya and yoga as different (5.4). -/
  CallsPathsDifferent : Person → Prop
  /-- Has given up all actions mentally (5.13). Kept apart from `RenouncesActions`, since the
  chapter does not say that the two are one.

  **Accepted by the project author.** -/
  RenouncesMentally : Person → Time → Prop
  /-- `CausesToAct p q a t`: `p` makes `q` do `a` (5.13). -/
  CausesToAct : Person → Person → Act → Time → Prop
  /-- The act is undertaken for the person's own purification (5.11). Distinct from
  `SeeksResult`; `purification_is_not_a_sought_result` shows why.

  **Accepted by the project author.** -/
  ForPurification : Person → Act → Time → Prop
  /-- The Self creates this for the person (5.14). -/
  CreatesFor : Atman → Bond → Person → Prop
  /-- Accepts the person's sin (5.15). -/
  AcceptsSin : Atman → Person → Prop
  /-- Accepts the person's virtue (5.15). -/
  AcceptsVirtue : Atman → Person → Prop
  /-- Knowledge is covered by ignorance (*ajñāna*, 5.15–16). Stronger than merely not yet having
  Knowledge; `ignorance_is_not_lack_of_knowledge` shows why.

  **Accepted by the project author.** -/
  Ignorant : Person → Time → Prop
  /-- Intellect absorbed in That, Self being That, steadfast in That, with That as the supreme
  goal (5.17). The four are one predicate, and "whose Self is That" is not analyzed. -/
  AbsorbedInThat : Person → Time → Prop
  /-- Looks with equanimity on all beings (5.18); the mind is established in sameness (5.19).
  The two verses are read as describing one state.

  **Accepted by the project author.** -/
  SeesSameness : Person → Time → Prop
  /-- The heart is absorbed in meditation on Brahman (5.21). -/
  MeditatesOnBrahman : Person → Time → Prop
  /-- Can withstand the impulse arising from desire and anger (5.23). An ability, so it does not
  imply that the impulse is present. -/
  CanWithstandImpulse : Person → Time → Prop
  /-- Has pleasure within (5.24). -/
  PleasureWithin : Person → Time → Prop
  /-- Has light only within (5.24). -/
  LightWithin : Person → Time → Prop
  /-- Engaged in doing good to all beings (5.25). -/
  DoesGoodToAll : Person → Time → Prop
  /-- Knows Krishna as Lord of all the worlds, enjoyer of sacrifices and austerities, and friend
  of all creatures (5.29). -/
  KnowsLordAndFriend : Person → Time → Prop

export RenunciationVocab (RenouncesActions PathExcels FollowsSankhya CallsPathsDifferent
  RenouncesMentally CausesToAct ForPurification CreatesFor AcceptsSin AcceptsVirtue Ignorant
  AbsorbedInThat SeesSameness MeditatesOnBrahman CanWithstandImpulse PleasureWithin LightWithin
  DoesGoodToAll KnowsLordAndFriend)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]

/-- 5.3: who "should be known as a man of constant renunciation": one who neither hates nor
craves. The verse is definitional. It reuses the freedom from attraction and repulsion of 2.64.
"Constant" is not encoded; this says that it holds at `t`. -/
def ConstantRenouncer (p : Person) (t : Time) : Prop := FreeOfLikesDislikes p t

/-! ## Textual premises -/

class Textual : Prop where
  -- Two paths
  /-- 5.2: renunciation of actions leads to liberation. (That karma-yoga does too is proved from
  2.51, in `bg_5_2`.) -/
  bg_5_2_renunciation : ∀ p t, RenouncesActions p t → ∃ t', t ≼ t' ∧ Released p t'
  /-- 5.2: karma-yoga excels over renunciation of actions. -/
  bg_5_2_excels : PathExcels .karmaYoga .renunciation
  /-- 5.4: fools, not the learned, speak of Sankhya and yoga as different. -/
  bg_5_4_fools : ∀ p, CallsPathsDifferent p → ¬ Learned p
  /-- 5.6: the meditative one equipped with yoga attains Brahman "without delay", read as then
  or later. "Yoga" is the karma-yoga the verse has just named. -/
  bg_5_6 : ∀ p t, Meditative p t → KarmaYoga p t → ∃ t', t ≼ t' ∧ InBrahman p t'
  -- Acting without being a doer
  /-- 5.10: one who acts dedicating actions to Brahman, without attachment, is not polluted by
  sin. "Dedicated to Brahman" reuses `ForGod` (3.30). -/
  bg_5_10 : ∀ p t, (∀ a, Performs p a t → ForGod p a t) → Unattached p t → ¬ IncursSin p t
  /-- 5.11: giving up attachment, the yogis work for their own purification. "The yogis" are
  those in karma-yoga. -/
  bg_5_11 : ∀ p a t, KarmaYoga p t → Unattached p t → Performs p a t → ForPurification p a t
  /-- 5.12: giving up results, resolute, one attains peace. "Resolute in faith" is *yukta*, the
  word of 2.66 and 4.18, so `Disciplined` is reused. -/
  bg_5_12_peace : ∀ p t, Disciplined p t → (∀ a, ¬ SeeksResult p a t) →
    ∃ t', t ≼ t' ∧ Peaceful p t'
  /-- 5.12: one who is not (*ayukta*), attached to results under the impulse of desire, becomes
  bound. -/
  bg_5_12_bound : ∀ p t, ¬ Disciplined p t → (∃ o, Desires p o t) → (∃ a, SeeksResult p a t) →
    BoundByAction p t
  /-- 5.13: the self-controlled one who has given up all actions mentally continues happily. -/
  bg_5_13_happy : ∀ p t, SensesControlled p t → RenouncesMentally p t → Happy p t
  /-- 5.13: without causing anyone else to do anything. ("Without doing" is proved in
  `bg_5_13`.) -/
  bg_5_13_not_causing : ∀ p t, SensesControlled p t → RenouncesMentally p t →
    ∀ q a, ¬ CausesToAct p q a t
  /-- 5.14: the Self creates neither agency nor *actions* (*karmāṇi*) for anyone, nor the link with
  the results of actions. "The Self" is *prabhuḥ*, "the lord", which four of the seven translators read as God; it is said here of
  every Self, and so of Krishna's. "It is Nature that acts" is in the theorem `bg_5_14`. The English of the data has "objects of desire", which the Sanskrit does not, and an earlier
  version followed it. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_5_14 : ∀ s b p, ¬ CreatesFor s b p
  -- Ignorance and knowledge
  /-- 5.15: the Omnipresent accepts no one's sin. "The Omnipresent" is read as whatever Self is
  omnipresent in the sense of 2.24. -/
  bg_5_15_sin : ∀ s p, Omnipresent s → ¬ AcceptsSin s p
  /-- 5.15: nor anyone's virtue. -/
  bg_5_15_virtue : ∀ s p, Omnipresent s → ¬ AcceptsVirtue s p
  /-- 5.15: knowledge remains covered by ignorance. ("Thus the creatures become deluded" is
  proved in `bg_5_15`.) -/
  bg_5_15_covered : ∀ p t, Ignorant p t → KnowledgeCovered p t
  /-- 5.16: knowledge, like the sun, reveals the supreme Reality. "Supreme" is *param*, as in
  2.59 and 3.19, so `SeenSupreme` is reused. -/
  bg_5_16 : ∀ p t, HasKnowledge p t → SeenSupreme p t
  /-- 5.17: those wholly given to That, their impurities removed by Knowledge, attain
  non-returning, which is read as release from birth (2.51). -/
  bg_5_17 : ∀ p t, AbsorbedInThat p t → HasKnowledge p t → ∃ t', t ≼ t' ∧ Released p t'
  -- Sameness
  /-- 5.18: the learned look with equanimity on all. `Learned` has no time in `Core.lean`, so
  this is read as: from some time on. Without that, nobody could *become* learned. -/
  bg_5_18 : ∀ p, Learned p → ∃ t, ∀ t', t ≼ t' → SeesSameness p t'
  /-- 5.19: those whose minds are established in sameness are established in Brahman. The reason
  given, that Brahman is the same in all and free from defects, is not encoded. -/
  bg_5_19 : ∀ p t, SeesSameness p t → InBrahman p t
  /-- 5.20: one established in Brahman is neither delighted by the desirable nor dejected by the
  undesirable. The verse says "should"; it is read as a description. (Steady intellect and
  freedom from delusion are proved in `bg_5_20`.)

  **Accepted by the project author.** -/
  bg_5_20 : ∀ p t, InBrahman p t → EvenIn p .goodBad t
  -- Happiness within
  /-- 5.21: with the heart unattached to external objects, one gets the bliss in the Self. Read
  with chapter 2's "satisfied in the Self". -/
  bg_5_21_self : ∀ p t, (∀ o, ¬ AttachedTo p o t) → ∃ t', t ≼ t' ∧ ContentInSelf p t'
  /-- 5.21: absorbed in meditation on Brahman, one acquires undying bliss: happiness that, once
  there, lasts at every later time. -/
  bg_5_21_undying : ∀ p t, MeditatesOnBrahman p t →
    ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → Happy p u
  /-- 5.22: enjoyments that result from contact are sources of sorrow: a contact that produces
  happiness also produces sorrow. (Beginning and end are 2.14.) -/
  bg_5_22_sorrow : ∀ c, Produces c .happiness → Produces c .sorrow
  /-- 5.22: the wise one does not delight in them. -/
  bg_5_22_wise : ∀ p t, Enlightened p t → ¬ DelightsInEnjoyment p t
  /-- 5.23: one who can withstand, while in the body, the impulse of desire and anger is a yogi
  (*yukta*) and happy. -/
  bg_5_23 : ∀ p t, (∃ b, Wears p b t) → CanWithstandImpulse p t → Disciplined p t ∧ Happy p t
  -- Absorption in Brahman
  /-- 5.24: content, pleased and lit from within, the yogi has become Brahman. -/
  bg_5_24_become : ∀ p t, ContentInSelf p t → PleasureWithin p t → LightWithin p t → InBrahman p t
  /-- 5.24: and attains absorption into Brahman. -/
  bg_5_24_absorbed : ∀ p t, ContentInSelf p t → PleasureWithin p t → LightWithin p t →
    ∃ t', t ≼ t' ∧ OneWithBrahman p t'
  /-- 5.25: seers free of sin and doubt, with senses under control, doing good to all, attain
  absorption. "Attenuated" sins (*kṣīṇa*) are read as sins neither carried nor incurred at that time.
  "Doubt" is *dvaidha*, which three translators read as duality, the pairs of opposites; "senses" is *ātman* in *yatātmānaḥ*, the self.

  **Accepted by the project author.** -/
  bg_5_25 : ∀ p t, FreeOfSin p t → ¬ Doubting p t → SensesControlled p t → DoesGoodToAll p t →
    ∃ t', t ≼ t' ∧ OneWithBrahman p t'
  /-- 5.26: for those controlled, free from desire and anger, who have known the Self, there is
  absorption into Brahman "either way". Read as: already now, without the condition of life's end
  in 2.72. "Known the Self" is `HasKnowledge`, as in 5.16.

  **Accepted by the project author.** -/
  bg_5_26 : ∀ p t, SensesControlled p t → (∀ o, ¬ Desires p o t) → ¬ Angry p t →
    HasKnowledge p t → OneWithBrahman p t
  /-- 5.29: knowing Krishna as great Lord, enjoyer of sacrifices and friend of all, one attains
  peace. -/
  bg_5_29 : ∀ p t, KnowsLordAndFriend p t → ∃ t', t ≼ t' ∧ Peaceful p t'

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- Arjuna asks about *renunciation* and karma-yoga (5.1), and Krishna answers about *Sankhya*
  and yoga (5.4–5), without saying how the two pairs are related. For 5.4 to bear on the
  question, the Sankhyas must be the ones who renounce actions.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 18 (18.49, perfection attained through monasticism)
  interp_bg_5_sankhya_renounces : ∀ p t, FollowsSankhya p t → RenouncesActions p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch04.Interp Textual Interp

/-! ## Block 1: renunciation and yoga (5.1–5.6) -/

/-- 5.2: both paths lead to liberation, and karma-yoga excels. The karma-yoga half is 2.51
again. Uses `Ch02.bg_2_51_karma_yoga`. -/
theorem bg_5_2 [Ch02.Textual] [Textual] :
    (∀ p t, RenouncesActions p t → ∃ t', t ≼ t' ∧ Released p t') ∧
      (∀ p t, KarmaYoga p t → Released p t) ∧ PathExcels .karmaYoga .renunciation :=
  ⟨bg_5_2_renunciation, fun p t k => (bg_2_51_karma_yoga p t k).2.1, bg_5_2_excels⟩

/-- Why renunciation of actions is not doing nothing. If it were, 3.5 would leave no renouncers
at all, and the path that 5.2 says leads to liberation would be one nobody can take. Uses
`bg_3_5`. -/
theorem renunciation_is_not_inaction [Ch03.Textual]
    (misreading : ∀ p t, RenouncesActions p t → ∀ a, ¬ Performs p a t) :
    ¬ ∃ p t, RenouncesActions p t :=
  fun ⟨p, t, r⟩ => let ⟨a, h⟩ := bg_3_5 p t; misreading p t r a h

/-- 5.3 with 2.64–65, 3.5 and 4.20: a constant renouncer who has self-control is steady, still
performs something, and really does nothing. So renunciation in the sense of 5.3 is an attitude
within action. Uses `Ch02.bg_2_65` and `Ch04.steady_inaction_in_action`.
Bridge: `interp_2_55_marks`. -/
theorem bg_5_3_acts [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] (p : Person)
    (t : Time) (r : ConstantRenouncer p t) (c : SensesControlled p t) :
    Steady p t ∧ (∃ a, Performs p a t) ∧ ∀ a, ¬ ReallyDoes p a t :=
  have s := (bg_2_65 p t c r).2.2
  ⟨s, steady_inaction_in_action p t s⟩

/-- 5.4–5: whoever properly resorts to either Sankhya or yoga reaches the same state, freedom
from birth. So the paths differ in rank (5.2) and not in where they lead. Uses
`Ch02.bg_2_51_karma_yoga`. Bridge: `interp_bg_5_sankhya_renounces`. -/
theorem bg_5_4 [Ch02.Textual] [Textual] [Interp] (p : Person) (t : Time)
    (h : FollowsSankhya p t ∨ KarmaYoga p t) : ∃ t', t ≼ t' ∧ Released p t' :=
  h.elim (fun s => bg_5_2_renunciation p t (interp_bg_5_sankhya_renounces p t s))
    (fun k => ⟨t, Sorts.le_refl t, (bg_2_51_karma_yoga p t k).2.1⟩)

/-! ## Block 2: established in Brahman (5.18–5.20)

Taken out of order because blocks 3 to 5 build on it. -/

/-- 5.20: one established in Brahman is steady and undeluded. Neither is a new premise: by 2.72
they have no attachment, by 5.20 they are even, and by 2.57 that is steadiness. Uses `bg_2_57`,
`bg_2_72_undeluded` and `Ch02.bg_2_72_no_relapse`. -/
theorem bg_5_20 [Ch02.Textual] [Textual] (p : Person) (t : Time) (b : InBrahman p t) :
    Steady p t ∧ ¬ Deluded p t :=
  have l := Sorts.le_refl t
  ⟨bg_2_57 p t (fun o => ((bg_2_72_no_relapse p t b t l).2 o).2.1) (Textual.bg_5_20 p t b),
   bg_2_72_undeluded p t b t l⟩

/-- 5.20 with chapter 3: being established in Brahman already *is* release, here and now. Neither
life's end (2.72) nor the bridge `interp_nirvana_releases` is needed. Uses
`Ch03.steady_is_released`. Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`,
`interp_action_bondage_is_rebirth`. -/
theorem in_brahman_is_released [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual]
    (p : Person) (t : Time) (b : InBrahman p t) :
    Enlightened p t ∧ Released p t ∧ ¬ BoundByAction p t :=
  have ⟨e, r⟩ := steady_is_released p t (bg_5_20 p t b).1
  ⟨e, r, fun n => interp_action_bondage_is_rebirth p t n r⟩

/-- 5.19, "here itself" birth is conquered by those established in sameness: from now on they
take no new body. This is the clause that the data garbles (see the top of this file), here
derived and not assumed. Uses `bg_2_51_unborn`.
Bridges: those of `in_brahman_is_released`. -/
theorem bg_5_19 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (s : SeesSameness p t) :
    Released p t ∧ ∀ t' b, t ≼ t' → Wears p b t' → Wears p b t :=
  have r := (in_brahman_is_released p t (Textual.bg_5_19 p t s)).2.1
  ⟨r, bg_2_51_unborn p t r⟩

/-- 5.18–20 with 2.11: the learned, whom 2.11 says do not grieve, are from some time on
established in Brahman, steady and released. Bridges: those of `in_brahman_is_released`. -/
theorem bg_5_18_learned [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (p : Person)
    (l : Learned p) : ∃ t, ∀ t', t ≼ t' → InBrahman p t' ∧ Steady p t' ∧ Released p t' :=
  let ⟨t, h⟩ := bg_5_18 p l
  ⟨t, fun t' lt => have b := Textual.bg_5_19 p t' (h t' lt)
    ⟨b, (bg_5_20 p t' b).1, (in_brahman_is_released p t' b).2.1⟩⟩

/-- 4.30–31 with 5.20: those who live on what is left after sacrifice come to be released, which
chapter 4 did not yet yield. Uses `bg_4_31`. Bridges: those of `in_brahman_is_released`. -/
theorem sacrifice_releases [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] [Textual]
    (p : Person) (t : Time) (e : EatsRemnants p t) : ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨t', l, b⟩ := bg_4_31 p t e
  ⟨t', l, (in_brahman_is_released p t' b).2.1⟩

/-- 5.6 with 5.20: the meditative karma-yogi comes to be established in Brahman, with steady
wisdom. -/
theorem bg_5_6_steady [Ch02.Textual] [Textual] (p : Person) (t : Time) (m : Meditative p t)
    (k : KarmaYoga p t) : ∃ t', t ≼ t' ∧ InBrahman p t' ∧ Steady p t' :=
  let ⟨t', l, b⟩ := bg_5_6 p t m k
  ⟨t', l, b, (bg_5_20 p t' b).1⟩

/-! ## Block 3: acting without being a doer (5.7–5.14) -/

/-- 5.7: the conqueror of the organs is not tainted even while performing actions. The verse's
other conditions (yoga, purity, control of the body) are not needed. "The Self of the selves of
all beings" is left out; see `bg_5_7_one_self`. "Tainted" is read as in 4.14. Uses `bg_2_61`,
`bg_3_5` and `Ch03.steady_is_released`. Bridges: `interp_2_55_marks`,
`interp_disciplined_is_yoga`, `interp_action_bondage_is_rebirth`. -/
theorem bg_5_7 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) : (∃ a, Performs p a t) ∧ ¬ BoundByAction p t :=
  ⟨bg_3_5 p t, fun b =>
    interp_action_bondage_is_rebirth p t b (steady_is_released p t (bg_2_61 p t c)).2⟩

/-- What is at stake in 5.7's phrase "the Self of the selves of all beings". If it means that one
person's Self *is* everyone's Self, then a single such person exists exactly when there is only
one Self. As the project leaves "one Self or many" open, the phrase is not a premise. No premise
is used here.

**Decided by the project author:** the phrase stays out until chapter 13, where the Gita argues
the point (13.3, 13.17, 13.31, 13.34). -/
theorem bg_5_7_one_self :
    (∃ p : Person, ∀ q, selfOf q = selfOf p) ↔ ∀ q r : Person, selfOf q = selfOf r :=
  ⟨fun ⟨_, h⟩ q r => (h q).trans (h r).symm, fun h => ⟨krishna, fun q => h q krishna⟩⟩

/-- 5.8–9: the knower of Reality, absorbed in the Self, does not think "I am the doer" while
performing something, and is right, since they really do nothing. "Knower of Reality" is
*tattva-vit*, the word of 3.28, so `KnowsGunas` is reused; "absorbed" is *yukta*, `Disciplined`.
The positive thought "I do nothing" is encoded only as the absence of its opposite. Uses
`bg_2_57`, `bg_3_28`, `Ch03.bg_3_28_not_doer` and `Ch04.steady_inaction_in_action`.
Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`. -/
theorem bg_5_8 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] (p : Person)
    (t : Time) (d : Disciplined p t) (k : KnowsGunas p t) :
    ¬ ThinksDoer p t ∧ (∃ a, Performs p a t) ∧ ∀ a, ¬ ReallyDoes p a t :=
  have s := bg_2_57 p t (bg_3_28 p t k).objects (interp_disciplined_is_yoga p t d _)
  ⟨(bg_3_28_not_doer p t k).2, steady_inaction_in_action p t s⟩

/-- 5.10 with 3.30–31: one who follows the teaching of 3.30 from now on, and is attached to no object and no act, is
neither bound nor touched by sin. Uses `bg_3_31`. -/
theorem bg_5_10_teaching [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (h : ∀ t', t ≼ t' → Teaching p t') (n : ∀ o, ¬ AttachedTo p o t) (c : ∀ a, ¬ ClingsToAct p a t) :
    ¬ IncursSin p t ∧ ¬ BoundByAction p t :=
  have now := h t (Sorts.le_refl t)
  ⟨bg_5_10 p t now.dedicated ⟨n, now.no_expectation, c⟩, bg_3_31 p t h⟩

/-- Why working for purification is not seeking a result. If it were, 5.11's yogis would by 3.5
always be seeking some result, which karma-yoga excludes, so there would be none. Uses
`bg_3_5`. -/
theorem purification_is_not_a_sought_result [Ch03.Textual] [Textual]
    (misreading : ∀ p a t, ForPurification p a t → SeeksResult p a t) :
    ¬ ∃ p t, KarmaYoga p t ∧ Unattached p t := by
  rintro ⟨p, t, k, u⟩
  obtain ⟨a, h⟩ := bg_3_5 p t
  exact k.no_result_seeking a (misreading p a t (bg_5_11 p a t k u h))

/-- 3.29 with 3.31: the deluded are bound by action, and so not released, since they are attached to some act.
Uses `bg_3_29`. Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`. -/
theorem delusion_binds [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] (p : Person) (t : Time) (d : Deluded p t) :
    BoundByAction p t ∧ ¬ Released p t :=
  let ⟨a, c⟩ := bg_3_29 p t d
  have b := Ch03.Interp.interp_bg_3_clinging_binds p a t c
  ⟨b, interp_action_bondage_is_rebirth p t b⟩

/-- 3.29 with 3.37–40: whoever sins is bound, and so not released. The premises had not linked
sin to bondage before: sin comes with desire, desire deludes, the deluded are attached to action, and that binds.
Uses `bg_3_37_sin`, `bg_3_39`, `bg_3_40` and `delusion_binds`.
Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`. -/
theorem sin_binds [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] (p : Person) (t : Time)
    (s : IncursSin p t) : BoundByAction p t ∧ ¬ Released p t :=
  let ⟨o, d⟩ := bg_3_37_sin p t s
  delusion_binds p t (bg_3_40 p t (bg_3_39 p o t d))

/-- 3.29 with 2.33: renouncing *this* battle would bind Arjuna, not free him. This is where the
chapter answers his question in 5.1. Uses `bg_2_33_sin`. Bridges: those of `sin_binds`. -/
theorem refusal_binds [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] (t : Time)
    (oc : Occasion arjuna battle t) (n : ¬ Performs arjuna battle t) :
    BoundByAction arjuna t ∧ ¬ Released arjuna t :=
  sin_binds _ t (bg_2_33_sin t oc n)

/-- 5.13: the self-controlled one who has given up actions mentally is happy in the body, really
does nothing and makes no one act, though something is always being performed. Uses `bg_2_61`
and `Ch04.steady_inaction_in_action`. Bridge: `interp_2_55_marks`. -/
theorem bg_5_13 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] [Textual]
    (p : Person) (t : Time) (c : SensesControlled p t) (r : RenouncesMentally p t) :
    Happy p t ∧ (∀ a, ¬ ReallyDoes p a t) ∧ (∀ q a, ¬ CausesToAct p q a t) ∧
      ∃ a, Performs p a t :=
  have ⟨h, n⟩ := steady_inaction_in_action p t (bg_2_61 p t c)
  ⟨bg_5_13_happy p t c r, n, bg_5_13_not_causing p t c r, h⟩

/-- 5.14: whatever anyone performs, no Self gave them the agency, and some guna does it. "It is
Nature that acts" is 3.5 and 3.27 again, with Nature read as the gunas. Uses `bg_3_5_gunas`. -/
theorem bg_5_14 [Ch03.Textual] [Textual] (p : Person) (a : Act) (t : Time)
    (h : Performs p a t) : (∀ s, ¬ CreatesFor s .agency p) ∧ ∃ g, Impels g p a t :=
  ⟨fun s => Textual.bg_5_14 s .agency p, bg_3_5_gunas p a t h⟩

/-! ## Block 4: ignorance and knowledge (5.15–5.17) -/

/-- 5.15: no Self accepts anyone's sin or virtue, and the ignorant are deluded. That every Self
is omnipresent is 2.24; that covered knowledge deludes is 3.40. Uses `bg_2_24_omnipresent` and
`bg_3_40`. -/
theorem bg_5_15 [Ch02.Textual] [Ch03.Textual] [Textual] :
    (∀ s p, ¬ AcceptsSin s p ∧ ¬ AcceptsVirtue s p) ∧ ∀ p t, Ignorant p t → Deluded p t :=
  ⟨fun s p => ⟨bg_5_15_sin s p (bg_2_24_omnipresent s),
     bg_5_15_virtue s p (bg_2_24_omnipresent s)⟩,
   fun p t i => bg_3_40 p t (bg_5_15_covered p t i)⟩

/-- Why "ignorant" is not "without Knowledge". If it were, everyone lacking Knowledge would be
deluded, and so bound (3.29). A karma-yogi is not (2.39), and so would have Knowledge from
the start, leaving nothing to be reached "in time" as 4.38 says. Uses `Ch02.bg_2_39` and `delusion_binds`.
Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`. -/
theorem ignorance_is_not_lack_of_knowledge [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual]
    (misreading : ∀ p t, ¬ HasKnowledge p t → Ignorant p t) (p : Person) (t : Time)
    (k : KarmaYoga p t) : HasKnowledge p t :=
  Classical.byContradiction fun n =>
    bg_2_39 p t k (delusion_binds p t (bg_5_15.2 p t (misreading p t n))).1

/-- 5.16: Knowledge destroys ignorance and reveals the Supreme, and then even the taste for
objects is gone. That ignorance is destroyed is proved: it would bring delusion back, against
4.35. Uses `bg_2_59_vision` and `bg_4_35_undeluded`. -/
theorem bg_5_16 [Ch02.Textual] [Ch03.Textual] [Ch04.Textual] [Textual] (p : Person) (t : Time)
    (k : HasKnowledge p t) : ¬ Ignorant p t ∧ SeenSupreme p t ∧ ∀ o, ¬ Taste p o t :=
  have v := Textual.bg_5_16 p t k
  ⟨fun i => bg_4_35_undeluded p t k t (Sorts.le_refl t) (bg_5_15.2 p t i), v,
   bg_2_59_vision p t v⟩

/-- 5.17 with 2.51: those wholly given to That, with Knowledge, reach a time after which they
take no new body. Uses `bg_2_51_unborn`. -/
theorem bg_5_17 [Ch02.Textual] [Textual] (p : Person) (t : Time) (a : AbsorbedInThat p t)
    (k : HasKnowledge p t) :
    ∃ t', t ≼ t' ∧ ∀ u b, t' ≼ u → Wears p b u → Wears p b t' :=
  let ⟨t', l, r⟩ := Textual.bg_5_17 p t a k
  ⟨t', l, bg_2_51_unborn p t' r⟩

/-! ## Block 5: happiness within, and absorption in Brahman (5.21–5.29) -/

/-- 5.21 with 2.70: undying bliss is also the lasting end of desire. Uses
`Ch02.bg_2_70_happy`. -/
theorem bg_5_21 [Ch02.Textual] [Textual] (p : Person) (t : Time) (m : MeditatesOnBrahman p t) :
    ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → Happy p u ∧ ∀ o, ¬ Desires p o u :=
  let ⟨t', l, h⟩ := bg_5_21_undying p t m
  ⟨t', l, fun u lu => ⟨h u lu, bg_2_70_happy p u (h u lu)⟩⟩

/-- 5.22: any contact that gives happiness also gives sorrow, and begins and ends. The second
half is 2.14. Uses `bg_2_14_transient`. -/
theorem bg_5_22 [Ch02.Textual] [Textual] (c : Contact) (h : Produces c .happiness) :
    Produces c .sorrow ∧ Transient (.contact c) :=
  ⟨bg_5_22_sorrow c h, bg_2_14_transient c⟩

/-- 5.22 with 2.42–43: those engrossed in rites for the sake of enjoyment are not wise. Uses
`bg_2_43_enjoyment`. -/
theorem ritualist_not_wise [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (r : Ritualist p t) : ¬ Enlightened p t :=
  fun e => bg_5_22_wise p t e (bg_2_43_enjoyment p t r)

/-- 5.23 with 2.70: one who can withstand the impulse is happy, and so has no desire at that
time. Uses `Ch02.bg_2_70_happy`. -/
theorem bg_5_23_no_desire [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (b : ∃ b, Wears p b t) (w : CanWithstandImpulse p t) : Happy p t ∧ ∀ o, ¬ Desires p o t :=
  have h := (bg_5_23 p t b w).2
  ⟨h, bg_2_70_happy p t h⟩

/-- 5.24: the one whose happiness, pleasure and light are within is released already, before the
absorption that the verse promises. Bridges: those of `in_brahman_is_released`. -/
theorem bg_5_24 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (c : ContentInSelf p t) (d : PleasureWithin p t) (l : LightWithin p t) :
    Released p t ∧ ∃ t', t ≼ t' ∧ OneWithBrahman p t' :=
  ⟨(in_brahman_is_released p t (bg_5_24_become p t c d l)).2.1, bg_5_24_absorbed p t c d l⟩

/-- 5.25: given control of the senses, freedom from sin need not be asked for separately: by 2.61 the controlled are
steady, and so have cast off sin. Uses `bg_2_61` and `Ch02.steady_has_yoga`. Bridge: `interp_disciplined_is_yoga`. -/
theorem bg_5_25 [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) (d : ¬ Doubting p t) (g : DoesGoodToAll p t) :
    ∃ t', t ≼ t' ∧ OneWithBrahman p t' :=
  Textual.bg_5_25 p t (steady_has_yoga p t (bg_2_61 p t c)).2.2 d c g

/-- 5.26, shortened: control of the senses and Knowledge are enough for absorption in Brahman,
now and not only at life's end. Freedom from desire and anger follows from Knowledge. Uses
`bg_2_63_delusion`, `bg_4_35_undeluded` and `Ch04.knowledge_ends_desire`. -/
theorem bg_5_26 [Ch02.Textual] [Ch03.Textual] [Ch04.Textual] [Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) (k : HasKnowledge p t) : OneWithBrahman p t :=
  Textual.bg_5_26 p t c (knowledge_ends_desire p t k t (Sorts.le_refl t)).1
    (fun a => let ⟨t', l, d⟩ := bg_2_63_delusion p t a; bg_4_35_undeluded p t k t' l d) k

/-- 5.27–28: "He who is ever thus is verily free." Of the conditions listed, lasting mastery of
the organs already suffices, so neither verse is a new premise. The posture and breathing are
kept as data. Uses `bg_2_61` and `Ch03.steady_is_released`. Bridges: `interp_2_55_marks`,
`interp_disciplined_is_yoga`. -/
theorem bg_5_28 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time)
    (ever : ∀ t', t ≼ t' → SensesControlled p t') :
    ∀ t', t ≼ t' → Released p t' ∧ ∀ o, ¬ Desires p o t' :=
  fun t' l => have s := bg_2_61 p t' (ever t' l)
    ⟨(steady_is_released p t' s).2, (interp_2_55_marks p t' s).1⟩

/-- 5.29 with 2.70: one who knows Krishna as Lord and friend comes to a peace in which nothing is
desired. Uses `bg_2_70`. -/
theorem bg_5_29 [Ch02.Textual] [Textual] (p : Person) (t : Time) (k : KnowsLordAndFriend p t) :
    ∃ t', t ≼ t' ∧ Peaceful p t' ∧ ∀ o, ¬ Desires p o t' :=
  let ⟨t', l, h⟩ := Textual.bg_5_29 p t k
  ⟨t', l, h, fun o d => bg_2_70 p o t' d h⟩

/-! ## Verses recorded as data -/

/-- 5.8–9: what goes on while the knower of Reality thinks "I do not do anything". -/
def bg_5_8_activities : List String := [
  "seeing", "hearing", "touching", "smelling", "eating", "moving", "sleeping", "breathing",
  "speaking", "releasing", "holding", "opening the eyes", "closing the eyes"]

/-- 5.18: those on whom the learned look with equanimity. -/
def bg_5_18_beings : List String := [
  "a Brahmana endowed with learning and humility", "a cow", "an elephant", "a dog",
  "one who eats dog meat"]

/-- 5.27: the contemplative's practice. Chapter 6 develops it. -/
def bg_5_27_practice : List String := [
  "keeping external objects outside", "fixing the eyes at the juncture of the eyebrows",
  "controlling the outgoing and incoming breaths"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨5, 1, .arjuna, "Krishna praises both renunciation and karma-yoga: which one is better?"⟩]

end Gita.Ch05
