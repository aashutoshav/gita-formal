import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05
import Gita.Ch06
import Gita.Ch07
import Gita.Ch08
import Gita.Ch09
import Gita.Ch10
import Gita.Ch11
import Gita.Ch12

/-!
# Chapter 13: Kṣetra-Kṣetrajña-Vibhāga Yoga

Built on `Core.lean` and chapters 2 to 12, none of which is changed by it.

* `FieldVocab`, reserved in `Core.lean`, is used here for the first time: `InField` and `KnowerOf`.
* `KnowerVocab` adds the other words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_13_<verse>`.
* `Interp` holds one bridge: the immortality of 13.13 and 13.26 is release.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Attain", "reach" and "become" are read as
"then or later", as before.

**One Self or many stays open, by decision of the project author.** 13.3 is encoded as it stands: Krishna is the knower of the
field in every body. By 13.2 each person's Self is the knower of their own body. What neither verse says is that a body has *only
one* knower. `bg_13_3_exactly_what_is_missing` proves that this is all that is missing, if a body has no knowers beyond those two
verses name.

**Two words that must not be mixed up.** The Self (*ātman*, `Atman`) does not act and is not tainted (13.32). The soul (*puruṣa*)
of 13.21–22, who experiences the qualities, is attached to them and is reborn, is encoded as the `Person`. See
`attachment_is_not_a_taint_of_the_self`.

**Words reused, because the Sanskrit is the same.**

* "Knowledge" (*jñāna*, 13.3, 13.12) is `HasKnowledge`, the word of 4.34–39.
* "Control of the body and its organs" (*ātma-vinigraha*, 13.8) is `SensesControlled`, as in 6.7. "Non-attachment to objects of the
  senses" (*vairāgya*, 13.9) is `Dispassionate`, as in 6.35. "Unwavering devotion … single-minded" (*ananya*, 13.11) is
  `SoleDevotion`. "Forbearance" (*kṣānti*) and "cleanliness" (*śauca*, 13.8) are the marks `forgiving` and `pure` of 12.13–16.
* "Realize the Self" (13.25) is `SeesSelf`, as in 6.20. "The supreme Goal" (*parā gati*, 13.29) is `AtHighestGoal`.
* "Reach the Supreme" (*param*, 13.35) is `SeenSupreme`, as in 2.59, 3.19 and 5.16.
* "Identified with Brahman" (13.31) is `InBrahman`, as in 5.24 and 6.27.

**The English of the data.**

* 13.1 has no translation by Gambirananda; many editions omit the verse. So it is data.
* 13.32: "without beginning and without *end*" is *nirguṇatvāt*, "being without *qualities*", as all the others have it.
* 13.33: "present everywhere in *bodies*" is singular, *dehe*, "in *the body*". The plural makes the verse sound more like one Self
  in all bodies than it does in Sanskrit.
* 13.28–29: "existing *truly* in all beings", "by *truly* seeing God" is *samam*, "*alike*", "equally".
* 13.18: "the Known" is *jñāna-gamya*, "to be reached by knowledge". "Specially" is not in most of the others.
* 13.13: *anādi mat-param* or *anādimat param*: "having Me as the highest" (Adidevananda), or "the *supreme* Brahman is without
  beginning" (the data and most others). The letters allow both.
* 13.22: "contact with the qualities" is *guṇa-saṅga*, elsewhere translated "attachment", as three of the others have it.
* 13.31: "their manifestation" is *vistāra*, "expansion".
* 13.23: "the transcendental Self" is *paramātman*, which in 13.32 is "supreme Self".
* 13.8–12 and 13.6–7 are each one sentence split up.
-/

namespace Gita.Ch13

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded
open Gita.Ch06 hiding Textual Interp recorded
open Gita.Ch07 hiding Textual Interp recorded
open Gita.Ch08 hiding Textual Interp recorded
open Gita.Ch09 hiding Textual recorded
open Gita.Ch10 hiding Textual recorded
open Gita.Ch11 hiding Textual recorded
open Gita.Ch12 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- 13.6: what the field consists of. "The ten organs and the one": the one is the mind. -/
inductive Constituent
  | greatElements | egoism | intellect | unmanifest | tenOrgans | mind | senseObjects
  deriving DecidableEq, Repr

/-- 13.7: what the verse adds, read as the field's "modifications". -/
inductive Modification
  | desire | repulsion | happiness | sorrow | aggregate | sentience | fortitude
  deriving DecidableEq, Repr

inductive FieldPart
  | constituent (c : Constituent)
  | modification (m : Modification)
  deriving DecidableEq, Repr

/-- What 13.20 says is born of Nature: the modifications and the qualities. -/
inductive Product
  | modification (m : Modification)
  | quality (g : Guna)
  deriving DecidableEq, Repr

/-- Marks of 13.8–12 for which no earlier chapter has a word. They are names only. -/
inductive Mark
  | humble | unpretentious | nonInjury | sincere | servesTeacher | steadfast       -- 13.8
  | seesEvilInBirth | noFondness                                                   -- 13.9–10
  | seeksSolitude | noDelightInCrowds                                              -- 13.11
  | constantInSelfKnowledge | contemplatesGoal                                     -- 13.12
  deriving DecidableEq, Repr

class KnowerVocab [World] where
  /-- Belongs to the field (13.6–7). For bodies there is `FieldVocab.InField`. -/
  PartOfField : FieldPart → Prop
  /-- Is born of Nature (13.20). -/
  BornOfNature : Product → Prop
  /-- Has the knowledge of the field and of the knower of the field (13.3), that is, of the distinction between them (13.35).
  **Accepted by the project author.** -/
  KnowsField : Person → Time → Prop
  /-- Has that mark (13.8–12). -/
  HasMark : Person → Mark → Time → Prop
  /-- Has realized "that which is to be known", the supreme Brahman (13.13). Which Reality this is, is not said; see
  `the_marks_of_the_knowable`.
  **Accepted by the project author.** -/
  RealizesKnowable : Person → Time → Prop
  /-- Has attained immortality (*amṛta*, 13.13); has overcome death (13.26). -/
  Immortal : Person → Time → Prop
  /-- Experiences that quality (13.21–22). Distinct from being attached to it; see `experiencing_is_not_attachment`.
  **Accepted by the project author.** -/
  Experiences : Person → Guna → Time → Prop
  /-- Is attached to the qualities (*guṇa-saṅga*, 13.22).
  **Accepted by the project author.** -/
  AttachedToGunas : Person → Time → Prop
  /-- Knows the Person, Nature and the qualities (13.24). Not identified with `KnowsField`.
  **Accepted by the project author.** -/
  KnowsPersonAndNature : Person → Time → Prop
  /-- Does not know thus, but has heard from others and worships accordingly, devoted to hearing (13.26). -/
  FollowsHearing : Person → Time → Prop
  /-- Sees the supreme Lord existing alike in all beings, the Imperishable among the perishable (13.28–29). -/
  SeesLordAlike : Person → Time → Prop
  /-- Injures the Self by the self (13.29). It cannot be the destroying that 2.19–21 deny; see
  `injuring_is_not_destroying`.
  **Accepted by the project author.** -/
  InjuresSelf : Person → Time → Prop
  /-- The Self does that act (13.30, 13.32). `ReallyDoes` says it of a person.
  **Accepted by the project author.** -/
  SelfDoes : Atman → Act → Time → Prop
  /-- The Self is affected, or tainted (13.32–33). -/
  SelfTainted : Atman → Time → Prop
  /-- Realizes that the diversity of beings is rooted in the One and comes from That (13.31). What "the One" is, is not
  analyzed.
  **Accepted by the project author.** -/
  SeesAllRootedInOne : Person → Time → Prop
  /-- `Illuminates a b`: the Self illuminates that whole body (13.34). -/
  Illuminates : Atman → Body → Prop

export KnowerVocab (PartOfField BornOfNature KnowsField HasMark RealizesKnowable Immortal Experiences AttachedToGunas
  KnowsPersonAndNature FollowsHearing SeesLordAlike InjuresSelf SelfDoes SelfTainted SeesAllRootedInOne Illuminates)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab]

/-- 13.8–12: the marks that "are spoken of as Knowledge". All are kept as conditions. "Constant equanimity toward the desirable and
the undesirable" is read as evenness in good and bad, as in 5.20.
**Accepted by the project author.** -/
structure MarksOfKnowledge (p : Person) (t : Time) : Prop where
  marks : ∀ m, HasMark p m t
  forbearing : HasTrait p .forgiving t
  clean : HasTrait p .pure t
  controlled : SensesControlled p t
  dispassionate : Dispassionate p t
  no_egotism : ¬ Proud p t
  unattached : ∀ o, ¬ AttachedTo p o t
  even : EvenIn p .goodBad t
  devoted : SoleDevotion p t

/-! ## Textual premises -/

class Textual : Prop where
  -- The field and its knower
  /-- 13.2: this body is called the field. -/
  bg_13_2_field : ∀ b, FieldVocab.InField (.body b)
  /-- 13.2: him who is conscious of it they call the knower of the field. Read as: a person's Self is the knower of the body the
  person has.
  **Accepted by the project author.** -/
  bg_13_2_knower : ∀ p b t, Wears p b t → FieldVocab.KnowerOf (selfOf p) b
  /-- 13.3: understand Me to be the knower of the field in all the fields. Read as: Krishna's Self knows every body. The verse does
  not say that a body has no other knower; see `bg_13_3_exactly_what_is_missing`.
  **Accepted by the project author.** -/
  bg_13_3 : ∀ b, FieldVocab.KnowerOf (selfOf krishna) b
  /-- 13.3: that is Knowledge which is the knowledge of the field and the knower of the field. Encoded in one direction: whoever has
  this has the Knowledge of 4.34–39.
  **Accepted by the project author.** -/
  bg_13_3_knowledge : ∀ p t, KnowsField p t → HasKnowledge p t
  /-- 13.6–7: all this is the field, together with its modifications. -/
  bg_13_7 : ∀ x, PartOfField x
  -- Knowledge
  /-- 13.8–12: these marks are spoken of as Knowledge. Read literally: whoever has them all has Knowledge. "Ignorance is what is other
  than this" is not encoded; see `if_the_rest_were_ignorance`.
  **Accepted by the project author.** -/
  bg_13_12 : ∀ p t, MarksOfKnowledge p t → HasKnowledge p t
  -- That which is to be known
  /-- 13.13: by realizing it one attains immortality.
  **Accepted by the project author.** -/
  bg_13_13 : ∀ p t, RealizesKnowable p t → ∃ t', t ≼ t' ∧ Immortal p t'
  -- Nature and the soul
  /-- 13.20: the modifications and the qualities are born of Nature. (That the soul is without beginning is proved in
  `bg_13_20`.) -/
  bg_13_20_born : ∀ x, BornOfNature x
  /-- 13.22: seated in Nature, the soul experiences the qualities born of Nature. "Seated in Nature" is read as having a body.
  **Accepted by the project author.** -/
  bg_13_22_experiences : ∀ p b t, Wears p b t → ∃ g, Experiences p g t
  /-- 13.22: attachment to the qualities is the cause of its births. Read as: at life's end, a new birth lies ahead for exactly those
  who are attached to the qualities. "In good and evil wombs" is not encoded.
  **Accepted by the project author.** -/
  bg_13_22_cause : ∀ p t, AtLifesEnd p t → (Returns p t ↔ AttachedToGunas p t)
  /-- 13.24: whoever knows the Person, Nature and the qualities will not be born again, however he may live.
  **Accepted by the project author.** -/
  bg_13_24 : ∀ p t, KnowsPersonAndNature p t → ∀ t', t ≼ t' → ¬ Returns p t'
  -- Ways to realize the Self
  /-- 13.25: *some* (*kecit*) realize the Self through meditation (*dhyānena*): someone who meditated came to it. That it came *through* the
  way is not encoded, here or in the next two clauses; only that it followed.

  An earlier version said in all three clauses that everyone who goes that way arrives. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_13_25_meditation : ∃ p t, Practices p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t'
  /-- 13.25: others (*anye*) through Sankhya-Yoga. That they are other persons than the first is not encoded.

  **Accepted by the project author.** -/
  bg_13_25_sankhya : ∃ p t, FollowsSankhya p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t'
  /-- 13.25: still others (*apare*) through Karma-Yoga.

  **Accepted by the project author.** -/
  bg_13_25_karma : ∃ p t, KarmaYoga p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t'
  /-- 13.26: others, who do not know thus but have heard from others and are devoted to hearing, certainly overcome death too.
  **Accepted by the project author.** -/
  bg_13_26 : ∀ p t, FollowsHearing p t → ∃ t', t ≼ t' ∧ Immortal p t'
  -- Seeing truly
  /-- 13.29: whoever sees God present everywhere alike does not injure the Self by the self.
  **Accepted by the project author.** -/
  bg_13_29_injury : ∀ p t, SeesLordAlike p t → ¬ InjuresSelf p t
  /-- 13.29: therefore he attains the supreme Goal. -/
  bg_13_29_goal : ∀ p t, SeesLordAlike p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'
  /-- 13.31: when one realizes that the diversity of beings is rooted in the One, then one becomes identified with Brahman. "When …
  then" is read as: at once.
  **Accepted by the project author.** -/
  bg_13_31 : ∀ p t, SeesAllRootedInOne p t → InBrahman p t
  -- The Self does not act
  /-- 13.32, with 13.30: although it exists in the body, this supreme Self does not act. Read of every Self, as 13.30 and 13.33 speak
  of "the Self".
  **Accepted by the project author.** -/
  bg_13_32_acts : ∀ a x t, ¬ SelfDoes a x t
  /-- 13.32–33: nor is it affected, as space is not defiled.
  **Accepted by the project author.** -/
  bg_13_32_tainted : ∀ a t, ¬ SelfTainted a t
  /-- 13.34: as the single sun illuminates this world, the knower of the field illuminates the entire field. -/
  bg_13_34 : ∀ a b, FieldVocab.KnowerOf a b → Illuminates a b
  /-- 13.35: there is a distinction between the field and the knower of the field. Read as: no Self belongs to the field.
  **Accepted by the project author.** -/
  bg_13_35_distinct : ∀ a, ¬ FieldVocab.InField (.atman a)

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- 13.13 and 13.26 promise immortality, but do not say what it is. It cannot be the Self's not dying, which by 2.20 everyone has
  anyway. Read as release from birth and death.
  -- forward-ref: possibly discharged in Ch 14 (14.20: "free from birth, death … experiences Immortality")
  **Accepted by the project author.** -/
  interp_bg_13_immortality_releases : ∀ p t, Immortal p t → Released p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Textual Interp

/-! ## Block 1: the field and its knower (13.2–13.7) -/

/-- 13.2, with 13.35: a person's body is the field and perishes; the person's Self is its knower, does not belong to the field, and
does not perish. Uses `bg_2_28` and `Ch02.bg_2_18_self`. -/
theorem bg_13_2 [Ch02.Textual] [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t) :
    (FieldVocab.InField (.body b) ∧ Transient (.body b)) ∧
      FieldVocab.KnowerOf (selfOf p) b ∧ ¬ FieldVocab.InField (.atman (selfOf p)) ∧ Indestructible (.atman (selfOf p)) :=
  ⟨⟨bg_13_2_field b, bg_2_28 b⟩, bg_13_2_knower p b t w, bg_13_35_distinct _, bg_2_18_self _⟩

/-- 13.3: what it would take to decide "one Self or many". *If* a body has only one knower, then whoever ever has a body has
Krishna's Self, and so all of them have one Self. This is the strongest argument for one Self in the Gita so far. The hypothesis is
stated in no verse, so it is not a premise. Compare `Ch10.bg_10_20_one_self`. -/
theorem bg_13_3_one_self [Textual] (only_one : ∀ a a' b, FieldVocab.KnowerOf a b → FieldVocab.KnowerOf a' b → a = a')
    (p q : Person) (b c : Body) (t u : Time) (w : Wears p b t) (v : Wears q c u) :
    selfOf p = selfOf krishna ∧ selfOf p = selfOf q :=
  have h : selfOf p = selfOf krishna := only_one _ _ b (bg_13_2_knower p b t w) (bg_13_3 b)
  ⟨h, h.trans (only_one _ _ c (bg_13_3 c) (bg_13_2_knower q c u v))⟩

/-- The same from the other side: if someone's Self is not Krishna's, that person's body has two knowers, the person's own Self and
Krishna's. This is how 13.3 reads if there are many Selves. -/
theorem two_knowers_if_many [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t)
    (n : selfOf p ≠ selfOf krishna) :
    ∃ a a', a ≠ a' ∧ FieldVocab.KnowerOf a b ∧ FieldVocab.KnowerOf a' b :=
  ⟨_, _, n, bg_13_2_knower p b t w, bg_13_3 b⟩

/-- "Only one knower" is not merely enough for one Self, it is exactly what is missing. Suppose that a body has no knowers beyond the
two that 13.2 and 13.3 name. Then "a body that someone has, has only one knower" and "whoever has a body has Krishna's Self" say the
same thing. -/
theorem bg_13_3_exactly_what_is_missing [Textual]
    (named : ∀ a b, FieldVocab.KnowerOf a b → a = selfOf krishna ∨ ∃ p t, Wears p b t ∧ a = selfOf p) :
    (∀ b, (∃ p t, Wears p b t) → ∀ a a', FieldVocab.KnowerOf a b → FieldVocab.KnowerOf a' b → a = a') ↔
      ∀ p b t, Wears p b t → selfOf p = selfOf krishna := by
  constructor
  · exact fun h p b t w => h b ⟨p, t, w⟩ _ _ (bg_13_2_knower p b t w) (bg_13_3 b)
  · intro h b _ a a' k k'
    have one : ∀ x, FieldVocab.KnowerOf x b → x = selfOf krishna := fun x kx =>
      (named x b kx).elim id fun ⟨p, t, w, e⟩ => e.trans (h p b t w)
    exact (one a k).trans (one a' k').symm

/-- 13.3 and 13.35: whoever knows the field and its knower has Knowledge, and so reaches the Supreme; delusion, desire and sin are over
for good. No new premise is needed for 13.35, because 5.16 says it of Knowledge. "The annihilation of the Matrix of beings" is not
encoded. Uses `bg_5_16`, `bg_4_35_undeluded` and `Ch04.knowledge_ends_desire`. -/
theorem bg_13_35 [Ch03.Textual] [Ch04.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (k : KnowsField p t) :
    HasKnowledge p t ∧ SeenSupreme p t ∧
      ∀ t', t ≼ t' → ¬ Deluded p t' ∧ (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' :=
  have h := bg_13_3_knowledge p t k
  ⟨h, bg_5_16 p t h, fun t' l => ⟨bg_4_35_undeluded p t h t' l, knowledge_ends_desire p t h t' l⟩⟩

/-- 13.19: the devotee who understands this is qualified for Krishna's state. Every devotee attains him in the end (7.23). What
understanding adds is that he has yoga and is released already. Uses `Ch07.knower_is_released`.
Bridges: those of `Ch06.yogi_is_released`. -/
theorem bg_13_19 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Ch07.Textual] [Textual] (p : Person)
    (t : Time) (d : DevotionVocab.Devoted p t) (k : KnowsField p t) :
    Released p t ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  ⟨knower_is_released p t d (bg_13_3_knowledge p t k), bg_7_23_devotees p t d⟩

/-- Where 13.6–7 put the faculties that 3.42 ranks. The Self has no place in the field. -/
def placeInField : Faculty → Option FieldPart
  | .body => some (.modification .aggregate)
  | .organs => some (.constituent .tenOrgans)
  | .mind => some (.constituent .mind)
  | .intellect => some (.constituent .intellect)
  | .self => none

/-- 13.6–7 with 3.42: everything that 3.42 ranks below the Self belongs to the field. Uses `Ch03.bg_3_42`. -/
theorem all_below_the_self_is_the_field [Ch03.Textual] [Textual] (f : Faculty) (n : f ≠ .self) :
    Above .self f ∧ ∃ x, placeInField f = some x ∧ PartOfField x := by
  refine ⟨bg_3_42 f n, ?_⟩
  cases f
  case self => exact absurd rfl n
  all_goals exact ⟨_, rfl, bg_13_7 _⟩

/-- 13.27: whatever body appears, it is a field, and it has a knower. That it *comes from* their combination is not encoded. By 2.16
"comes into existence" cannot mean that a Self begins to be. Follows from 13.3. -/
theorem bg_13_27 [Ch02.Textual] [Textual] (b : Body) :
    FieldVocab.InField (.body b) ∧ (∃ a, FieldVocab.KnowerOf a b) ∧ ∀ a, FieldVocab.KnowerOf a b → ¬ ComesToBe (.atman a) :=
  ⟨bg_13_2_field b, ⟨_, bg_13_3 b⟩, fun _ _ => nothing_comes_to_be _⟩

/-! ## Block 2: Knowledge (13.8–13.12) -/

/-- 13.8–12: whoever has these marks not only has Knowledge but is steady, free of desire and released, already now. For 2.61 makes the
controlled steady. So the list describes someone at the end of the path, although it reads like a way there. Uses
`Ch07.bg_7_17` and `Ch03.steady_is_released`. Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`. -/
theorem bg_13_12_released [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual] [Ch07.Textual] [Textual]
    (p : Person) (t : Time) (h : MarksOfKnowledge p t) :
    HasKnowledge p t ∧ Steady p t ∧ (∀ o, ¬ Desires p o t) ∧ Released p t ∧ Excels p t ∧ Disciplined p t :=
  have k := bg_13_12 p t h
  have s := bg_2_61 p t h.controlled
  have x := bg_7_17 p t h.devoted.devoted k
  ⟨k, s, (interp_2_55_marks p t s).1, (steady_is_released p t s).2, x.1, x.2.1⟩

/-- 13.8 with 2.31–37: "non-injury" does not forbid the battle. If the battle falls to an Arjuna who has all these marks, he fights,
because refusing would come from desire. Compare `Ch12.hating_none_he_fights`. Uses `Ch03.refusal_is_desire`.
Bridge: `interp_2_55_marks`. -/
theorem harming_none_he_fights [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (t : Time)
    (oc : Occasion arjuna battle t) (h : MarksOfKnowledge arjuna t) :
    HasMark arjuna .nonInjury t ∧ Performs arjuna battle t :=
  ⟨h.marks _, Classical.byContradiction fun n =>
    let ⟨o, d⟩ := refusal_is_desire t oc n
    (interp_2_55_marks arjuna t (bg_2_61 arjuna t h.controlled)).1 o d⟩

/-- 13.12, "Ignorance is that which is other than this", is not a premise. If lacking any of these marks were the ignorance of 5.15–16,
then everyone with Knowledge would have to have them all, the love of solitude and the dislike of crowds included. Uses
`Ch05.bg_5_16`. Compare `Ch05.ignorance_is_not_lack_of_knowledge`. -/
theorem if_the_rest_were_ignorance [Ch02.Textual] [Ch03.Textual] [Ch04.Textual] [Ch05.Textual]
    (stronger : ∀ p t, ¬ MarksOfKnowledge p t → Ignorant p t) (p : Person) (t : Time) (k : HasKnowledge p t) :
    HasMark p .seeksSolitude t ∧ HasMark p .noDelightInCrowds t :=
  have h : MarksOfKnowledge p t := Classical.byContradiction fun n => (Ch05.bg_5_16 p t k).1 (stronger p t n)
  ⟨h.marks _, h.marks _⟩

/-! ## Block 3: that which is to be known (13.13–13.18) -/

/-- 13.13: whoever realizes "that which is to be known" is released, then or later.
Bridge: `interp_bg_13_immortality_releases`. -/
theorem bg_13_13 [Textual] [Interp] (p : Person) (t : Time) (k : RealizesKnowable p t) :
    ∃ t', t ≼ t' ∧ Immortal p t' ∧ Released p t' :=
  let ⟨t', l, h⟩ := Textual.bg_13_13 p t k
  ⟨t', l, h, interp_bg_13_immortality_releases p t' h⟩

/-- 13.13: "called neither being nor non-being" does not use the words of 2.16. By 2.16 whatever is not real never has being, so
nothing that is without beginning and always there could be unreal. Uses `bg_2_16_unreal`. -/
theorem beginningless_is_not_unreal [Ch02.Textual] (e : Entity) (always : Eternal e) : Real e :=
  Classical.byContradiction fun n => bg_2_16_unreal e n now (always now)

/-- 13.13–17: which Reality is the Knowable? Some of its marks fit every Self: without beginning, pervading all, inside and outside all
beings, never manifest. Others chapters 7 and 9 gave to Krishna: sustainer, originator and devourer of beings. So this does not decide
the question, and it is left open. Uses `bg_2_24_omnipresent`, `Ch02.bg_2_20_eternal` and `Ch10.bg_10_20`.
Bridge: `interp_2_12_generalizes`. -/
theorem the_marks_of_the_knowable [Ch02.Textual] [Ch02.Interp] [Ch07.Textual] [Ch09.Textual] (a : Atman) (b : Body) :
    (Eternal (.atman a) ∧ Omnipresent a ∧ ∀ t, ¬ ManifestAt (.atman a) t) ∧
      SustainedByKrishna (.body b) ∧ FromKrishna (.body b) ∧ EndsInKrishna (.body b) :=
  have h := Ch10.bg_10_20 b
  ⟨⟨bg_2_20_eternal a, bg_2_24_omnipresent a, bg_2_25_unmanifest a⟩, h.2.2.1, h.2.1, h.2.2.2⟩

/-- 13.17, "undivided, appears to exist as divided in all beings". If the Knowable were the very Self of each person, there would be only
one Self. The verse says "in all beings", not that, so this is not a premise. No premise is used here. -/
theorem bg_13_17_one_self (knowable : Atman) (stronger : ∀ p, selfOf p = knowable) (p q : Person) :
    selfOf p = selfOf q :=
  (stronger p).trans (stronger q).symm

/-! ## Block 4: Nature and the soul (13.20–13.27) -/

/-- 13.20–21: the soul's Self is without beginning; Nature is the source of the body; happiness and sorrow, which the soul experiences,
belong to the field and are born of Nature. That Nature is without beginning is not encoded. Uses `Ch02.bg_2_20` and `bg_7_6_source`.
Bridge: `interp_2_12_generalizes`. -/
theorem bg_13_20 [Ch02.Textual] [Ch02.Interp] [Ch07.Textual] [Textual] (p : Person) (b : Body) :
    (¬ ComesToBe (.atman (selfOf p)) ∧ Eternal (.atman (selfOf p))) ∧ SourceOf .lower (.body b) ∧
      (∀ m : Modification, PartOfField (.modification m) ∧ BornOfNature (.modification m)) :=
  ⟨⟨(bg_2_20 _).1, bg_2_20_eternal _⟩, bg_7_6_source .lower b, fun _ => ⟨bg_13_7 _, bg_13_20_born _⟩⟩

/-- 13.22: at life's end, being free of attachment to the qualities is being released. Uses `Ch08.no_return_is_release`. -/
theorem bg_13_22 [Ch02.Textual] [Ch08.Textual] [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t) :
    Released p t ↔ ¬ AttachedToGunas p t :=
  (no_return_is_release p t (.inl e)).trans (not_congr (bg_13_22_cause p t e))

/-- 13.22 names two things, experiencing the qualities and attachment to them. They must differ: everyone who has a body experiences
the qualities. If that were attachment, nobody could be released while in the body at life's end. Uses
`Ch08.released_do_not_return`. -/
theorem experiencing_is_not_attachment [Ch02.Textual] [Textual]
    (misreading : ∀ p g t, Experiences p g t → AttachedToGunas p t) :
    ¬ ∃ p b t, Wears p b t ∧ AtLifesEnd p t ∧ Released p t :=
  fun ⟨p, b, t, w, e, r⟩ =>
    let ⟨g, x⟩ := bg_13_22_experiences p b t w
    released_do_not_return p t r ((bg_13_22_cause p t e).2 (misreading p g t x))

/-- 13.22 against 13.32: the attachment is the person's, not a taint on the person's Self. Otherwise nobody would ever be reborn. This
is why the "soul" (*puruṣa*) of 13.21–22 is encoded as the person. -/
theorem attachment_is_not_a_taint_of_the_self [Textual]
    (misreading : ∀ p t, AttachedToGunas p t → SelfTainted (selfOf p) t) :
    ¬ ∃ p t, AtLifesEnd p t ∧ Returns p t :=
  fun ⟨p, t, e, r⟩ => bg_13_32_tainted _ t (misreading p t ((bg_13_22_cause p t e).1 r))

/-- 13.23: the Witness, the Sustainer, "the supreme Person in this body". Krishna, whom 8.22 calls the supreme Person, is the knower of
every body and sustains and pervades it. Yet "in this body" cannot mean contained in it, which 9.4 denies. Whether this Person is also
each one's own Self is left open: Adidevananda reads the verse so. Uses `bg_9_4`, `bg_9_5_sustain`, `bg_2_24_omnipresent`. -/
theorem bg_13_23 [Ch02.Textual] [Ch09.Textual] [Textual] (b : Body) :
    FieldVocab.KnowerOf (selfOf krishna) b ∧ SustainedByKrishna (.body b) ∧ Pervades (selfOf krishna) (.body b) ∧
      ¬ ContainsKrishna (.body b) :=
  ⟨bg_13_3 b, bg_9_5_sustain b, bg_2_24_omnipresent _ _, bg_9_4 b⟩

/-- 13.24: "however he may live" is not a license. Whoever knows the Person and Nature is, at any later life's end, released, and so by
then neither desires nor sins, nor is attached to the qualities. Uses `Ch08.no_return_is_release` and `Ch08.desire_excludes_release`.
Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_13_24 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch08.Textual] [Textual]
    (p : Person) (t : Time) (k : KnowsPersonAndNature p t) (t' : Time) (l : t ≼ t') (e : AtLifesEnd p t') :
    Released p t' ∧ ¬ AttachedToGunas p t' ∧ (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' :=
  have n := Textual.bg_13_24 p t k t' l
  have r : Released p t' := (no_return_is_release p t' (.inl e)).2 n
  ⟨r, fun a => n ((bg_13_22_cause p t' e).2 a), fun o d => desire_excludes_release p t' (.inr ⟨o, d⟩) r,
    fun s => desire_excludes_release p t' (.inl s) r⟩

/-- 13.25: each of the three ways has led someone to the realization of the Self. The way of works is one of them, on a level with the
others. -/
theorem bg_13_25 [Textual] :
    (∃ p t, Practices p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t') ∧
      (∃ p t, FollowsSankhya p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t') ∧ ∃ p t, KarmaYoga p t ∧ ∃ t', t ≼ t' ∧ SeesSelf p t' :=
  ⟨bg_13_25_meditation, bg_13_25_sankhya, bg_13_25_karma⟩

/-- 13.26: whoever only hears from others and worships accordingly is released too, then or later. No Knowledge is required at the
start. Bridge: `interp_bg_13_immortality_releases`. -/
theorem bg_13_26 [Textual] [Interp] (p : Person) (t : Time) (h : FollowsHearing p t) :
    ∃ t', t ≼ t' ∧ Immortal p t' ∧ Released p t' :=
  let ⟨t', l, i⟩ := Textual.bg_13_26 p t h
  ⟨t', l, i, interp_bg_13_immortality_releases p t' i⟩

/-! ## Block 5: seeing truly (13.28–13.35) -/

/-- 13.28, "he sees indeed": what he sees is so. The Lord's Self pervades every body alike, and does not perish while the bodies do.
Uses `bg_2_24_omnipresent`, `Ch02.bg_2_18_self` and `Ch02.bg_2_18_bodies`. -/
theorem bg_13_28 [Ch02.Textual] :
    (∀ b, Pervades (selfOf krishna) (.body b)) ∧ Indestructible (.atman (selfOf krishna)) ∧
      ∀ b, ∃ t t', t ≼ t' ∧ ManifestAt (.body b) t ∧ ¬ ManifestAt (.body b) t' :=
  ⟨fun _ => bg_2_24_omnipresent _ _, bg_2_18_self _, bg_2_18_bodies⟩

/-- 13.29: whoever sees the Lord alike everywhere does not injure the Self, and is released in the end.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_13_29 [Ch06.Interp] [Textual] (p : Person) (t : Time) (h : SeesLordAlike p t) :
    ¬ InjuresSelf p t ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  let ⟨t', l, g⟩ := bg_13_29_goal p t h
  ⟨bg_13_29_injury p t h, t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 13.29 against 2.19–21: "injuring the Self" cannot mean destroying it. That way nobody would ever injure it, and the verse would
praise the seer for what everyone does. Not a contradiction. Uses `Ch02.bg_2_19`. -/
theorem injuring_is_not_destroying [Ch02.Textual]
    (misreading : ∀ p t, InjuresSelf p t → ∃ x, Destroys x (.atman (selfOf p)) t) : ¬ ∃ p t, InjuresSelf p t :=
  fun ⟨p, t, h⟩ => let ⟨x, d⟩ := misreading p t h
  (bg_2_19 (selfOf p) x t).2 d

/-- 13.30, "he sees": what he sees is so. Whatever anyone does, a quality born of Nature does it, and the person's Self does not. Uses
`bg_3_5_gunas`. -/
theorem bg_13_30 [Ch03.Textual] [Textual] (p : Person) (a : Act) (t : Time) (h : Performs p a t) :
    (∃ g, Impels g p a t ∧ BornOfNature (.quality g)) ∧ ¬ SelfDoes (selfOf p) a t :=
  let ⟨g, i⟩ := bg_3_5_gunas p a t h
  ⟨⟨g, i, bg_13_20_born _⟩, bg_13_32_acts _ a t⟩

/-- 13.30 and 13.32 do not excuse anyone. The Self does nothing in every case, yet if the battle falls to Arjuna and he does not fight,
he sins and is bound. Uses `bg_2_33_sin` and `Ch05.sin_binds`. Bridges: `interp_action_bondage_is_rebirth`, and
`interp_bg_3_clinging_binds`. -/
theorem the_self_as_non_agent_excuses_no_one [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual]
    (t : Time) (oc : Occasion arjuna battle t) (n : ¬ Performs arjuna battle t) :
    (∀ a, ¬ SelfDoes (selfOf arjuna) a t) ∧ IncursSin arjuna t ∧ BoundByAction arjuna t :=
  have s := bg_2_33_sin t oc n
  ⟨fun a => bg_13_32_acts _ a t, s, (sin_binds arjuna t s).1⟩

/-- 13.31: whoever sees all diversity rooted in the One is established in Brahman, and so steady and released, at once. Uses
`Ch05.in_brahman_is_released`. Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_13_31 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (h : SeesAllRootedInOne p t) : InBrahman p t ∧ Steady p t ∧ Released p t :=
  have b := Textual.bg_13_31 p t h
  ⟨b, (Ch05.bg_5_20 p t b).1, (in_brahman_is_released p t b).2.1⟩

/-- 13.34, with 13.2–3: a person's Self illuminates the person's body, and Krishna's Self illuminates every body. The verse compares one
sun with one knower and *one* field, so by itself it does not say that one Self lights all bodies. -/
theorem bg_13_34 [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t) :
    Illuminates (selfOf p) b ∧ ∀ c, Illuminates (selfOf krishna) c :=
  ⟨Textual.bg_13_34 _ b (bg_13_2_knower p b t w), fun c => Textual.bg_13_34 _ c (bg_13_3 c)⟩

/-! ## Verses recorded as data -/

/-- 13.13–18: how that which is to be known is described. -/
def bg_13_13_knowable : List String := [
  "without beginning", "called neither being nor non-being", "with hands, feet, eyes, heads, mouths and ears everywhere",
  "pervading all", "shining through the functions of the organs, yet without organs", "unattached, yet the supporter of all",
  "without qualities, yet the perceiver of qualities", "outside and inside all beings", "moving and non-moving",
  "incomprehensible because subtle", "far away, yet near", "undivided, yet appearing divided in beings",
  "sustainer, devourer and originator of beings", "the Light of lights, beyond darkness",
  "knowledge, the knowable, and what is reached by knowledge", "situated in the hearts of all"]

/-- 13.23: what the supreme Person in this body is called. -/
def bg_13_23_titles : List String := [
  "the Witness", "the Permitter", "the Sustainer", "the Experiencer", "the great Lord", "the supreme Self"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨13, 1, .arjuna, "I wish to know Nature and the soul, the field and its knower, knowledge and what is to be known"⟩,
  ⟨13, 4, .krishna, "Hear in brief what the field is, its changes and causes, and who its knower is and his powers"⟩,
  ⟨13, 5, .krishna, "This has been sung in many ways by the seers, in the Vedas, and in reasoned words about Brahman"⟩,
  ⟨13, 15, .krishna, "It shines through the organs, yet has none; it is unattached, yet supports all"⟩,
  ⟨13, 18, .krishna, "It is the Light of lights, beyond darkness, situated in the hearts of all"⟩]

end Gita.Ch13
