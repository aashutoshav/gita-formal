import Gita.Core
import Gita.Ch02
import Gita.Ch03

/-!
# Chapter 4: Jñāna-Karma-Sannyāsa Yoga

Built on `Core.lean`, `Ch02.lean` and `Ch03.lean`, none of which is changed. The layout is the
same as before:

* `KnowledgeVocab` adds the words this chapter needs. Devotion uses `DevotionVocab`, which
  `Core.lean` reserved.
* `Textual` holds premises stated in verses, named `bg_4_<verse>`.
* `Interp` holds bridge premises, named `interp_bg_4_<name>`.
* `recorded` lists the verses kept as data.

A theorem's signature shows which chapters' premises and bridges it can depend on.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "When A, then B" places
both sides at the same time. "Attains", "soon" and "over time" are read as "then or later".
-/

namespace Gita.Ch04

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded

/-! ## Vocabulary -/

class KnowledgeVocab [World] where
  /-- The moment at which Krishna is speaking (4.3, 4.5). -/
  now : Time
  /-- `TakesForm b t`: Krishna is manifest in the form `b` at `t`, "through My own Maya"
  (4.6–8). Distinct from `Wears krishna b t`, which is ordinary embodiment;
  `descent_is_not_rebirth` shows why.

  **Accepted by the project author:** others are born through bondage, he takes form by his own
  power. -/
  TakesForm : Body → Time → Prop
  /-- A decline in virtue and an increase in vice (4.7). -/
  VirtueDeclines : Time → Prop
  /-- Knows the past lives, one's own and others' (4.5). -/
  KnowsPastLives : Person → Time → Prop
  /-- Knows truly Krishna's divine birth and actions (4.9). -/
  KnowsDivineBirth : Person → Time → Prop
  /-- Knows Krishna as untainted by action and without hankering (4.14). -/
  KnowsUntainted : Person → Time → Prop
  /-- "Attains Me", "attained My state" (4.9–10). -/
  AttainsKrishna : Person → Time → Prop
  /-- Purified by the austerity of knowledge (4.10). -/
  Purified : Person → Time → Prop
  /-- Bringing the four castes into being (4.13). -/
  classification : Act
  /-- Is the real agent of the act (4.13, 4.20). `Performs` says only that the act goes on
  through the person; `performing_is_not_doing` shows why the two must differ.

  **Accepted by the project author.** -/
  ReallyDoes : Person → Act → Time → Prop
  /-- Finds inaction in action (4.18). -/
  SeesInactionInAction : Person → Time → Prop
  /-- Finds action in inaction (4.18). -/
  SeesActionInInaction : Person → Time → Prop
  /-- The act is burned up by knowledge (4.19, 4.23, 4.37). -/
  Burned : Person → Act → Time → Prop
  /-- Possesses the Knowledge (*jñāna*) that 4.33–42 praise. -/
  HasKnowledge : Person → Time → Prop
  /-- Has become perfected in yoga (*yoga-saṁsiddha*, 4.38). How one becomes so is not said there. Distinct from `KarmaYoga`, which can
  be a matter of one moment.

  **Accepted by the project author.** -/
  PerfectedInYoga : Person → Time → Prop
  /-- Sees the ladle, oblation, fire and offerer as Brahman (4.24). -/
  SeesOfferingAsBrahman : Person → Time → Prop
  /-- Sees all beings in the Self and in Krishna (4.35). -/
  SeesAllInSelf : Person → Time → Prop
  Faithful : Person → Time → Prop
  Diligent : Person → Time → Prop
  Doubting : Person → Time → Prop

export KnowledgeVocab (now TakesForm VirtueDeclines KnowsPastLives KnowsDivineBirth
  KnowsUntainted AttainsKrishna Purified classification ReallyDoes SeesInactionInAction
  SeesActionInInaction Burned HasKnowledge PerfectedInYoga SeesOfferingAsBrahman SeesAllInSelf Faithful
  Diligent Doubting)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab]

/-! ## Textual premises -/

class Textual : Prop where
  -- Krishna's births
  /-- 4.3: "you … My devotee and friend." -/
  bg_4_3 : DevotionVocab.Devoted arjuna now
  /-- 4.5: many lives of Krishna have passed. "Many" is reduced to: he took some earlier form
  that is not his present one. -/
  bg_4_5_krishna : ∃ t b, t ≼ now ∧ TakesForm b t ∧ ¬ TakesForm b now
  /-- 4.5: and so have Arjuna's: he had some earlier body that is not his present one. -/
  bg_4_5_arjuna : ∃ t b, t ≼ now ∧ Wears arjuna b t ∧ ¬ Wears arjuna b now
  /-- 4.5: "I know them all." -/
  bg_4_5_knows : KnowsPastLives krishna now
  /-- 4.5: "but you do not know." -/
  bg_4_5_not_knows : ¬ KnowsPastLives arjuna now
  /-- 4.7: whenever virtue declines, "I manifest Myself". -/
  bg_4_7 : ∀ t, VirtueDeclines t → ∃ b, TakesForm b t
  /-- 4.8: "I manifest myself in every age." From any time there is a later new form. -/
  bg_4_8 : ∀ t, ∃ t' b, t ≼ t' ∧ TakesForm b t' ∧ ¬ TakesForm b t
  /-- 4.9: one who truly knows My divine birth and actions gets no rebirth. -/
  bg_4_9_no_rebirth : ∀ p t, KnowsDivineBirth p t → Released p t
  /-- 4.9: "He attains Me." -/
  bg_4_9_attains : ∀ p t, KnowsDivineBirth p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  /-- 4.10: devoid of attachment, fear and anger, absorbed in Me and purified by the austerity
  of knowledge, *many* have attained My state. "Many" is reduced to: someone, other than Krishna, did. That it was
  before the time of speaking is not encoded, nor that they "took refuge in Me" (*mām upāśritāḥ*).

  An earlier version made it a rule for everyone with these marks. Corrected at the project author's
  decision, after the comparison with the seven translators. (7.23 does promise it to every devotee.)

  **Accepted by the project author.** -/
  bg_4_10 : ∃ p t, p ≠ krishna ∧ (∀ o, ¬ AttachedTo p o t) ∧ ¬ Fearful p t ∧ ¬ Angry p t ∧
    DevotionVocab.Devoted p t ∧ Purified p t ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  -- Action and the agent
  /-- 4.13: Krishna is the agent of the classification into four castes. -/
  bg_4_13_agent : ∃ t, Performs krishna classification t
  /-- 4.13: "still know Me to be non-agentive." -/
  bg_4_13_non_agent : ∀ a t, ¬ ReallyDoes krishna a t
  /-- 4.14: "Actions do not taint Me." -/
  bg_4_14_untainted : ∀ t, ¬ BoundByAction krishna t
  /-- 4.14: one who knows Me thus is not bound by actions. -/
  bg_4_14_knower : ∀ p t, KnowsUntainted p t → ¬ BoundByAction p t
  /-- 4.18: one who finds inaction in action and action in inaction is wise and engaged in
  yoga. "Engaged in yoga" is *yukta*, the word of 2.66, so `Disciplined` is reused. -/
  bg_4_18 : ∀ p t, SeesInactionInAction p t → SeesActionInInaction p t →
    Enlightened p t ∧ Disciplined p t
  /-- 4.19: the wise call learned the one whose undertakings are all without desire and whose
  actions are burned by the fire of wisdom. -/
  bg_4_19 : ∀ p, (∀ o t, ¬ Desires p o t) → (∀ a t, Performs p a t → Burned p a t) → Learned p
  /-- 4.20: without attachment to results, ever-content and dependent on nothing, one does not
  really do anything though engaged in action. "Ever-content" is read as content in the Self. -/
  bg_4_20 : ∀ p t, (∀ a, ¬ SeeksResult p a t) → ContentInSelf p t → ∀ a, ¬ ReallyDoes p a t
  /-- 4.23: for the liberated and unattached, mind fixed in knowledge, an action done for
  sacrifice (*yajña*, the word of 3.9) is wholly dissolved.

  **Accepted by the project author.** -/
  bg_4_23 : ∀ p a t, Released p t → (∀ o, ¬ AttachedTo p o t) → HasKnowledge p t →
    Performs p a t → ForSacrifice p a t → Burned p a t
  -- Sacrifice
  /-- 4.24: one absorbed in the offering as Brahman reaches Brahman. -/
  bg_4_24 : ∀ p t, SeesOfferingAsBrahman p t → ∃ t', t ≼ t' ∧ InBrahman p t'
  /-- 4.31: those who partake of what is left after sacrifice reach the eternal Brahman. -/
  bg_4_31 : ∀ p t, EatsRemnants p t → ∃ t', t ≼ t' ∧ InBrahman p t'
  -- Knowledge
  /-- 4.35: knowing this, one will not be deluded again. The Sanskrit adds "in this way" (*evam*), which is not
  encoded, so this claims more than the verse. It is read without restriction because delusion comes of ignorance (5.15), which Knowledge destroys (5.16), and
  because 2.72 says "one is not deluded" without the phrase.

  **Accepted by the project author.** -/
  bg_4_35_undeluded : ∀ p t, HasKnowledge p t → ∀ t', t ≼ t' → ¬ Deluded p t'
  /-- 4.35: and one will see all beings in the Self and in Me. What this implies about whether
  selves are one or many is left open. -/
  bg_4_35_sees : ∀ p t, HasKnowledge p t → ∃ t', t ≼ t' ∧ SeesAllInSelf p t'
  /-- 4.36: by the raft of Knowledge one crosses over *all* wickedness (*sarvaṁ vṛjinam*). Read as: from then on none of
  it is carried any more. (That none is incurred either is proved in `bg_4_36`.) Added when 2.50, 3.13 and 18.66
  received a word for past sins.

  **Accepted by the project author.** -/
  bg_4_36 : ∀ p t, HasKnowledge p t → ∀ t', t ≼ t' → ¬ BearsSin p t'
  /-- 4.37: the fire of Knowledge reduces all actions to ashes. -/
  bg_4_37 : ∀ p t, HasKnowledge p t → ∀ a, Performs p a t → Burned p a t
  /-- 4.38: one *perfected* in yoga (*yoga-saṁsiddhaḥ*) finds Knowledge in time (*kālena … vindati*), in himself. The English of
  the data has "perfected over time"; five translators join "in time" to the finding, as the word order suggests. "Of his own accord,
  in himself" is not encoded.

  Earlier versions asked instead for a moment of karma-yoga, and then for karma-yoga without a break.

  **Accepted by the project author.** -/
  bg_4_38 : ∀ p t, PerfectedInYoga p t → ∃ t', t ≼ t' ∧ HasKnowledge p t'
  /-- 4.39: the faithful and diligent, with controlled organs, attain Knowledge. -/
  bg_4_39_knowledge : ∀ p t, Faithful p t → Diligent p t → SensesControlled p t →
    ∃ t', t ≼ t' ∧ HasKnowledge p t'
  /-- 4.39: having Knowledge, one soon attains supreme Peace. -/
  bg_4_39_peace : ∀ p t, HasKnowledge p t → ∃ t', t ≼ t' ∧ Peaceful p t'
  /-- 4.40: the ignorant, faithless doubter perishes. -/
  bg_4_40_ruin : ∀ p t, ¬ HasKnowledge p t → ¬ Faithful p t → Doubting p t → Ruined p t
  /-- 4.40: there is no happiness for the doubter. -/
  bg_4_40_unhappy : ∀ p t, Doubting p t → ¬ Happy p t
  /-- 4.41–42: Knowledge cuts away doubt. -/
  bg_4_42 : ∀ p t, HasKnowledge p t → ¬ Doubting p t

/-! ## Interpretive bridges -/

class Interp : Prop where
  /-- 4.9 joins "no rebirth" to "attains Me" for the knower of Krishna's birth, while 4.10
  says only that others attained "My state". To conclude that they too are free of rebirth,
  attaining Krishna must release.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 8 (8.16, "there is no return after reaching Me")
  interp_bg_4_attaining_releases : ∀ p t, AttainsKrishna p t → Released p t
  /-- 4.37 says that knowledge burns actions, 4.41 that actions do not bind one whose doubts
  knowledge has dispelled. The image of burning needs a meaning: when all of a person's acts
  are burned, none of them binds.

  **Accepted by the project author.** -/
  interp_bg_4_burned_does_not_bind : ∀ p t, (∀ a, Performs p a t → Burned p a t) →
    ¬ BoundByAction p t

open Ch02.Textual Ch02.Interp Ch03.Textual Textual Interp

/-! ## Block 1: Krishna's births (4.1–4.10) -/

/-- 4.6 with 2.12: Krishna's Self is birthless and eternal, and yet he takes form. "Birthless"
is about being, "takes birth" about appearing, the distinction of
`Ch02.being_is_not_manifestation`. Uses `bg_2_12` and `Ch02.nothing_comes_to_be`. -/
theorem bg_4_6 [Ch02.Textual] [Textual] :
    Eternal (.atman (selfOf krishna)) ∧ ¬ ComesToBe (.atman (selfOf krishna)) ∧
      ∀ t, ∃ t' b, t ≼ t' ∧ TakesForm b t' :=
  ⟨bg_2_12 _ (.inl rfl), nothing_comes_to_be _,
   fun t => let ⟨t', b, l, h, _⟩ := bg_4_8 t; ⟨t', b, l, h⟩⟩

/-- Why Krishna's descent is not ordinary birth. Suppose the forms he takes were bodies he
wears as others do. By 3.22 he seeks no result, so if he ever has the yoga he teaches, 2.51
releases him, and the released take no new body. But 4.8 has him take a new form in every age.
Uses `bg_2_51`, `bg_2_51_unborn` and `bg_3_22_nothing_sought`. -/
theorem descent_is_not_rebirth [Ch02.Textual] [Ch03.Textual] [Textual]
    (misreading : ∀ b t, TakesForm b t ↔ Wears krishna b t) : ¬ ∃ t, Yoga krishna t := by
  rintro ⟨t, y⟩
  have r := bg_2_51 _ t y (bg_3_22_nothing_sought · t)
  obtain ⟨t', b, l, h, n⟩ := bg_4_8 t
  exact n ((misreading b t).2 (bg_2_51_unborn _ t r t' b l ((misreading b t').1 h)))

/-- 4.5: Krishna and Arjuna are different persons, since one knows the past lives and the other
does not. Their Selves may still be the same. -/
theorem krishna_is_not_arjuna [Textual] : krishna ≠ arjuna :=
  fun e => bg_4_5_not_knows (e ▸ bg_4_5_knows)

/-- 4.9 with 2.51: one who knows the divine birth takes no new body from then on. Uses
`bg_2_51_unborn`. -/
theorem bg_4_9 [Ch02.Textual] [Textual] (p : Person) (t : Time) (k : KnowsDivineBirth p t)
    (t' : Time) (b : Body) (l : t ≼ t') (w : Wears p b t') : Wears p b t :=
  bg_2_51_unborn p t (bg_4_9_no_rebirth p t k) t' b l w

/-- 4.10 with 2.56: someone other than Krishna, devoted to him, came to be released; and if also unperturbed and free
from longing, had steady wisdom before that. Uses `bg_2_56`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_4_10_released [Ch02.Textual] [Textual] [Interp] :
    ∃ p t, p ≠ krishna ∧ DevotionVocab.Devoted p t ∧ (¬ Perturbed p t → ¬ Longs p t → Steady p t) ∧
      ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨p, t, n, a, f, g, d, _, t', l, h⟩ := bg_4_10
  ⟨p, t, n, d, fun u l => bg_2_56 p t u l a f g, t', l, interp_bg_4_attaining_releases p t' h⟩

/-! ## Block 2: inaction in action (4.11–4.23) -/

/-- Why `Performs` is not `ReallyDoes`. By 4.13 Krishna performs an act and yet is no agent, so
the two cannot be the same. -/
theorem performing_is_not_doing [Textual] : ¬ ∀ p a t, Performs p a t ↔ ReallyDoes p a t :=
  fun same => let ⟨t, h⟩ := bg_4_13_agent
  bg_4_13_non_agent _ t ((same _ _ t).1 h)

/-- 4.14 with 3.9 and 3.22: Krishna seeks no result, is not bound, and does every act for
sacrifice (*yajña*). Uses `bg_3_22_nothing_sought` and `Ch03.freedom_is_through_action`. -/
theorem bg_4_14 [Ch03.Textual] [Textual] (t : Time) :
    (∀ a, ¬ SeeksResult krishna a t) ∧ ¬ BoundByAction krishna t ∧
      ∀ a, Performs krishna a t → ForSacrifice krishna a t :=
  have n := bg_4_14_untainted t
  ⟨(bg_3_22_nothing_sought · t), n, (freedom_is_through_action _ t n).2⟩

/-- 3.21 says others do whatever a superior person does. If the creation of the castes is
Krishna's alone, he is not "superior" in that sense: he can be imitated in working without
attachment, not in everything. Uses `bg_3_21`. -/
theorem krishna_is_beyond_imitation [Ch03.Textual] [Textual]
    (alone : ∀ p t, Performs p classification t → p = krishna) : ¬ Superior krishna := by
  intro s
  obtain ⟨t, h⟩ := bg_4_13_agent
  obtain ⟨q, t', ne, _, h'⟩ := bg_3_21 _ _ t s h
  exact ne (alone q t' h')

/-- 4.18 with 2.66 and 2.50: one who finds inaction in action and action in inaction has the
Yoga of 2.48 and is beyond virtue and vice. Uses `bg_2_50`.
Bridge: `interp_disciplined_is_yoga`. -/
theorem bg_4_18_yoga [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (i : SeesInactionInAction p t) (a : SeesActionInInaction p t) :
    Yoga p t ∧ FreeOfVirtue p t ∧ FreeOfSin p t :=
  have y := interp_disciplined_is_yoga p t (bg_4_18 p t i a).2
  ⟨y, bg_2_50 p t y⟩

/-- 4.18, 4.20 with 3.5: the steady are the case of "inaction in action". They are always
performing something, and really do nothing. Uses `bg_3_5` and `bg_3_18`.
Bridge: `interp_2_55_marks`. -/
theorem steady_inaction_in_action [Ch02.Interp] [Ch03.Textual] [Textual]
    (p : Person) (t : Time) (s : Steady p t) :
    (∃ a, Performs p a t) ∧ ∀ a, ¬ ReallyDoes p a t :=
  have c := (interp_2_55_marks p t s).2
  ⟨bg_3_5 p t, bg_4_20 p t (bg_3_18 p t c) c⟩

/-- 4.18 with 3.5–6: the hypocrite is a case of "action in inaction". Holding back the organs,
they are still performing something. Uses `bg_3_5` and `bg_3_6`. -/
theorem hypocrite_action_in_inaction [Ch03.Textual] (p : Person) (o : Obj) (t : Time)
    (r : OrgansRestrained p t) (d : DwellsOn p o t) :
    Hypocrite p t ∧ ∃ a, Performs p a t :=
  ⟨(bg_3_6 p o t r d).1, bg_3_5 p t⟩

/-- 4.21: with mind and senses controlled, one incurs no sin in acting. The verse's other
conditions (no solicitation, no possessions, acting only for the body) are not needed, given
chapter 3's `Ch03.bg_3_41`. Bridge: `interp_2_55_marks`. -/
theorem bg_4_21 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) : ¬ IncursSin p t :=
  (bg_3_41 p t c).2

/-- 4.22, 4.41: one beyond the dualities and seeking no result is not bound even while acting.
It follows from 2.51, so neither verse is added as a premise. Uses `bg_2_51` and `bg_3_5`.
Bridge: `interp_action_bondage_is_rebirth`. -/
theorem bg_4_22 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time)
    (y : Yoga p t) (n : ∀ a, ¬ SeeksResult p a t) :
    (∃ a, Performs p a t) ∧ ¬ BoundByAction p t :=
  ⟨bg_3_5 p t, fun b => interp_action_bondage_is_rebirth p t b (bg_2_51 p t y n)⟩

/-! ## Block 3: sacrifice (4.24–4.33) -/

/-- 4.24 with 2.72: one absorbed in the offering as Brahman comes to a point after which no
desire or anger ever returns. Uses `Ch02.bg_2_72_no_relapse`. -/
theorem bg_4_24_no_relapse [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (s : SeesOfferingAsBrahman p t) :
    ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → ¬ Angry p u ∧ ∀ o, ¬ Desires p o u :=
  let ⟨t', l, b⟩ := bg_4_24 p t s
  ⟨t', l, fun u lu => have h := bg_2_72_no_relapse p t' b u lu; ⟨h.1, fun o => (h.2 o).1⟩⟩

/-- 4.30–31 with 3.13: those who partake of the remnants are freed from all sins and reach Brahman.
Uses `bg_3_13_remnants`. -/
theorem bg_4_30 [Ch03.Textual] [Textual] (p : Person) (t : Time) (e : EatsRemnants p t) :
    FreeOfSin p t ∧ ∃ t', t ≼ t' ∧ InBrahman p t' :=
  ⟨bg_3_13_remnants p t e, bg_4_31 p t e⟩

/-- 4.32: all the kinds of sacrifice are born of action. This is 3.14 again
(`bg_3_14_action`). -/
theorem bg_4_32 [Ch03.Textual] : ArisesFrom .sacrifice .action :=
  bg_3_14_action

/-- 4.33 with 4.37–38: action culminates in knowledge. Whoever is perfected in yoga comes to a time when he has
Knowledge and every act is burned. That keeping up karma-yoga perfects one is not claimed. -/
theorem bg_4_33 [Textual] (p : Person) (t : Time) (k : PerfectedInYoga p t) :
    ∃ t', t ≼ t' ∧ HasKnowledge p t' ∧ ∀ a, Performs p a t' → Burned p a t' :=
  let ⟨t', l, h⟩ := bg_4_38 p t k
  ⟨t', l, h, bg_4_37 p t' h⟩

/-! ## Block 4: knowledge (4.34–4.42) -/

/-- 4.35 with 3.37–40: from the moment of Knowledge on, there is no desire and no sin, since
both would bring delusion back. Uses `bg_3_39`, `bg_3_40` and `Ch03.no_desire_no_sin`. -/
theorem knowledge_ends_desire [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (k : HasKnowledge p t) (t' : Time) (l : t ≼ t') :
    (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' :=
  have d : ∀ o, ¬ Desires p o t' := fun o h =>
    bg_4_35_undeluded p t k t' l (bg_3_40 p t' (bg_3_39 p o t' h))
  ⟨d, no_desire_no_sin p t' d⟩

/-- 4.36: *even* one who has sinned before crosses over all wickedness by Knowledge: what was done is
carried no more, and none is added. The second half is proved. The earlier sin is stated only because the verse stresses
it; the proof does not need it. -/
theorem bg_4_36 [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (_ : ∃ s, s ≼ t ∧ IncursSin p s) (k : HasKnowledge p t) :
    ∀ t', t ≼ t' → FreeOfSin p t' :=
  fun t' l => ⟨Textual.bg_4_36 p t k t' l, (knowledge_ends_desire p t k t' l).2⟩

/-- 4.37, 4.41 with 3.9: actions do not bind one who has Knowledge, and so all of them are done
for sacrifice. Uses `Ch03.freedom_is_through_action`. Bridge: `interp_bg_4_burned_does_not_bind`. -/
theorem bg_4_37_unbound [Ch03.Textual] [Textual] [Interp] (p : Person) (t : Time)
    (k : HasKnowledge p t) : ¬ BoundByAction p t ∧ ∀ a, Performs p a t → ForSacrifice p a t :=
  have n := interp_bg_4_burned_does_not_bind p t (bg_4_37 p t k)
  ⟨n, (freedom_is_through_action p t n).2⟩

/-- 4.19 with 2.11: one always without desire, whose actions are all burned, is learned, and so
does not grieve for anyone's Self or body. Uses `Ch02.bg_2_11`.
Bridges: `interp_grief_needs_loss`, `interp_learned_grieve_rightly`. -/
theorem bg_4_19_no_grief [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person)
    (d : ∀ o t, ¬ Desires p o t) (b : ∀ a t, Performs p a t → Burned p a t) (t : Time) :
    (∀ q, ¬ Grieves p (.atman (selfOf q)) t) ∧ ∀ c, ¬ Grieves p (.body c) t :=
  bg_2_11 p (bg_4_19 p d b) t

/-- 4.39, the whole path: faith, diligence and controlled organs lead to Knowledge, and that to
Peace, by then without desire or sin. -/
theorem bg_4_39 [Ch03.Textual] [Textual] (p : Person) (t : Time) (f : Faithful p t)
    (d : Diligent p t) (c : SensesControlled p t) :
    ∃ t', t ≼ t' ∧ Peaceful p t' ∧ (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' :=
  let ⟨t₁, l₁, k⟩ := bg_4_39_knowledge p t f d c
  let ⟨t₂, l₂, h⟩ := bg_4_39_peace p t₁ k
  ⟨t₂, Sorts.le_trans l₁ l₂, h, knowledge_ends_desire p t₁ k t₂ l₂⟩

/-- 4.40 read backward: the happy have no doubt, and one who does not perish is either faithful
or without doubt. -/
theorem bg_4_40 [Textual] (p : Person) (t : Time) :
    (Happy p t → ¬ Doubting p t) ∧ (¬ Ruined p t → Faithful p t ∨ ¬ Doubting p t) := by
  refine ⟨fun h d => bg_4_40_unhappy p t d h, fun n => ?_⟩
  by_cases f : Faithful p t
  · exact .inl f
  · exact .inr fun d => n (bg_4_40_ruin p t (fun k => bg_4_42 p t k d) f d)

/-- 4.42, "take recourse to yoga and rise up": with the battle before him, an Arjuna who
is in karma-yoga fights; and if he is ever perfected in yoga, he comes to a Knowledge that cuts away his doubt.
Uses `Ch02.arjuna_in_yoga_fights`. -/
theorem bg_4_42_rise [Ch02.Textual] [Textual] (t : Time) (o : Occasion arjuna battle t)
    (k : KarmaYoga arjuna t) (s : ∃ t', t ≼ t' ∧ PerfectedInYoga arjuna t') :
    Performs arjuna battle t ∧ ∃ t', t ≼ t' ∧ HasKnowledge arjuna t' ∧ ¬ Doubting arjuna t' :=
  ⟨arjuna_in_yoga_fights t o k.even,
   let ⟨u, m, q⟩ := s
   let ⟨t', l, h⟩ := bg_4_38 _ u q
   ⟨t', Sorts.le_trans m l, h, bg_4_42 _ t' h⟩⟩

/-! ## Verses recorded as data -/

/-- 4.1: the succession through which the Yoga came down. -/
def bg_4_1_succession : List String := ["Krishna", "Vivasvan", "Manu", "Iksvaku"]

/-- 4.16–17: what is to be known about action. -/
inductive ActionKind | action | prohibited | inaction
  deriving DecidableEq, Repr

/-- 4.25–30: the sacrifices that various yogis perform: what is offered, and where. -/
def bg_4_25_sacrifices : List (String × String) := [
  ("worship", "the gods"),
  ("the Self, by itself", "the fire of Brahman"),
  ("the organs", "the fires of self-control"),
  ("sense objects", "the fires of the organs"),
  ("activities of the organs and vital force", "the fire of the yoga of self-control"),
  ("wealth, austerity, yoga, study and knowledge", "–"),
  ("the outgoing breath", "the incoming breath"),
  ("the incoming breath", "the outgoing breath"),
  ("the vital forces, with food regulated", "the vital forces")]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨4, 1, .krishna, "He taught this Yoga to Vivasvan, who passed it to Manu, and he to Iksvaku."⟩,
  ⟨4, 2, .krishna, "The king-sages knew it by succession; over a long time it was lost."⟩,
  ⟨4, 4, .arjuna, "How could Krishna, born later, have taught Vivasvan?"⟩,
  ⟨4, 11, .krishna, "As people approach him, so he favors them; all follow his path."⟩,
  ⟨4, 12, .krishna, "Those longing for results worship the gods; such success comes quickly."⟩,
  ⟨4, 15, .krishna, "Ancient seekers of liberation acted with this knowledge; so should you."⟩,
  ⟨4, 16, .krishna, "Even the intelligent are confused about action and inaction."⟩,
  ⟨4, 17, .krishna, "Action, prohibited action and inaction must each be understood."⟩,
  ⟨4, 25, .krishna, "Some sacrifice to the gods; others offer the Self in Brahman's fire."⟩,
  ⟨4, 26, .krishna, "Some offer the organs in self-control; others, objects in the organs."⟩,
  ⟨4, 27, .krishna, "Others offer all activity in the fire of self-control, lit by knowledge."⟩,
  ⟨4, 28, .krishna, "Others sacrifice by wealth, austerity, yoga, study or strict vows."⟩,
  ⟨4, 29, .krishna, "Others, by breath control, offer one breath into the other."⟩,
  ⟨4, 34, .krishna, "Learn it from the wise, by reverence, inquiry and service."⟩]

end Gita.Ch04
