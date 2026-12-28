import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05
import Gita.Ch06
import Gita.Ch07

/-!
# Chapter 8: Akṣara-Brahma Yoga

Built on `Core.lean` and chapters 2 to 7, none of which is changed. The layout is the same as
before:

* `DepartureVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_8_<verse>`.
* `Interp` holds one bridge premise, named `interp_bg_8_…`.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Attains", "reaches" and "goes
to" are read as "then or later", as in chapter 7. "At the time of death" is `AtLifesEnd`, as in 2.72
and 7.30.

**Words reused.** "Attains My state", "attain Me", "reaching Me" (8.5, 8.7, 8.14–16) are
`AttainsKrishna`; 4.10 already used it for "My state". "The supreme Goal" (8.13, 8.21) and the
"supreme state" (8.28) are `AtHighestGoal`, as in 6.45. "Thinking of Me" is `MindOnKrishna`.
`TakesRefuge` and `AbidesInKrishna` do not occur in this chapter, and nothing here links them to the
other words.

**The supreme Person is Krishna.** 8.8, 8.10 and 8.22 speak of reaching "the supreme Person". We read
this as attaining Krishna, because Arjuna calls him "O Supreme Person" in 8.1. Accepted by the project
author.

**The main question of the chapter for this project** is whether "no return" is release. See
`no_return_is_release`: it is at life's end or without a body, but not in the middle of a life.

**Flaws in the source.**

* 8.16: the data has "there is no *return* after reaching Me". The Sanskrit is *punar janma na
  vidyate*, "there is no *rebirth*", the words of 8.15. The other translators have "rebirth".
* 8.19: the data says that beings dissolve "of its own accord". The Sanskrit *avaśaḥ* is
  "helplessly", nearly the opposite.
* 8.25: the word order is scrambled; "smoke, night, …" belongs to "following this path".
* 8.11: "aspire for it" is attached to those who enter the Goal. In the Sanskrit it belongs to those
  who practice celibacy.
* 8.9–10 and 8.12–13 are each one sentence in the Sanskrit. "He attains the Supreme Person" in 8.9
  is supplied from 8.10.
* 8.20: "distinct from" is *paraḥ*, "higher than" or "beyond".
* In `data/translation.json` the text given for Swami Adidevananda in this chapter is nearly word for
  word Swami Gambirananda's, in 26 of 28 verses. It is no independent check here.
-/

namespace Gita.Ch08

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded
open Gita.Ch06 hiding Textual Interp recorded
open Gita.Ch07 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- The terms of 7.29–30 that Arjuna asks about (8.1–2). The answers are in `bg_8_3_answers`. -/
inductive Topic | brahman | individual | action | physical | divine | sacrifice
  deriving DecidableEq, Repr

/-- The two Unmanifests: the one from which things emerge and into which they dissolve (8.18), and
"the other eternal, unmanifest Reality" (8.20), which 8.21 calls the supreme Goal. -/
inductive Unmanifest | source | supreme
  deriving DecidableEq, Repr

/-- The two courses after death, white and black (8.24–26). -/
inductive Course | bright | dark
  deriving DecidableEq, Repr

/-- Worlds one can reach and return from (8.16). The first two are known from 6.41 and 7.23. -/
inductive Realm | righteous | gods | brahma
  deriving DecidableEq, Repr

/-- What one may be thinking of at the end (8.5–6): Krishna, or any entity. Krishna is listed apart, so
that nothing is said about whether thinking of him is thinking of some Self. -/
inductive Thought [Sorts]
  | krishna
  | entity (e : Entity)

class DepartureVocab [World] where
  /-- Is a knower of Brahman (*brahma-vid*, 8.24). Kept apart from `InBrahman`; see
  `the_established_need_no_course`.

  **Accepted by the project author.** -/
  KnowsBrahman : Person → Time → Prop
  /-- Is thinking of that entity (8.6). -/
  ThinksOfEntity : Person → Entity → Time → Prop
  /-- Has attained that entity (8.6). It does not say that this is a birth; see
  `attaining_an_entity_is_not_rebirth`.

  **Accepted by the project author.** -/
  GoesToEntity : Person → Entity → Time → Prop
  /-- Has always been engrossed in the thought of it (8.6). -/
  EngrossedIn : Person → Thought → Time → Prop
  /-- Is uttering the single syllable Om (8.13). -/
  UttersOm : Person → Time → Prop
  /-- Has fixed the vital force in the head, and is firm in concentration in yoga (8.12). -/
  HoldsBreathInYoga : Person → Time → Prop
  /-- Is in the world of Brahma (8.16). -/
  InBrahmaWorld : Person → Time → Prop
  /-- It is Brahma's night (8.17–19). All other time is his day. -/
  Night : Time → Prop
  /-- Emerges from that Unmanifest (8.18). -/
  EmergesFrom : Entity → Unmanifest → Prop
  /-- Is dissolved in that Unmanifest (8.18). -/
  DissolvedIn : Entity → Unmanifest → Time → Prop
  /-- Is there, undestroyed (8.20). -/
  Persists : Unmanifest → Time → Prop
  /-- Departs, dying at that time, by that course (8.24–26). -/
  DepartsBy : Person → Course → Time → Prop
  /-- Has reached the lunar light (8.25). -/
  InLunarLight : Person → Time → Prop
  /-- Knows the two courses (8.27). -/
  KnowsCourses : Person → Time → Prop

export DepartureVocab (KnowsBrahman ThinksOfEntity GoesToEntity EngrossedIn UttersOm HoldsBreathInYoga InBrahmaWorld
  Night EmergesFrom DissolvedIn Persists DepartsBy InLunarLight KnowsCourses)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab]

/-- What "thinking of" comes to: for Krishna it is `MindOnKrishna`. -/
def ThinksOf (p : Person) : Thought → Time → Prop
  | .krishna => MindOnKrishna p
  | .entity e => ThinksOfEntity p e

/-- What "attaining" comes to: for Krishna it is `AttainsKrishna`. -/
def GoesTo (p : Person) : Thought → Time → Prop
  | .krishna => AttainsKrishna p
  | .entity e => GoesToEntity p e

/-- Is in that world (8.16). -/
def InRealm (p : Person) : Realm → Time → Prop
  | .righteous => InRighteousWorlds p
  | .gods => WithGods p
  | .brahma => InBrahmaWorld p

/-- 8.23, 8.26: the state of return. From `t`, a birth in a new body lies ahead. -/
def Returns (p : Person) (t : Time) : Prop := ∃ t', t ≼ t' ∧ NewBodyAt p t t'

/-- 8.12–13: departs in yoga. The two verses are one sentence: with all the gates controlled (*saṁyamya*, the word of 2.61),
the mind confined in the heart and the vital force in the head, firm in yoga, uttering Om and thinking of Krishna. -/
structure DepartsInYoga (p : Person) (t : Time) : Prop where
  dying : AtLifesEnd p t
  controlled : SensesControlled p t
  mind_held : MindControlled p t
  breath : HoldsBreathInYoga p t
  om : UttersOm p t
  mind : MindOnKrishna p t

/-! ## Textual premises -/

class Textual : Prop where
  -- The last thought, and constant remembrance
  /-- 8.6: whatever entity one is thinking of on giving up the body, one attains that very one,
  having been always engrossed in its thought. 8.5 is the case of Krishna, proved in `bg_8_5`.

  **Accepted by the project author.** -/
  bg_8_6 : ∀ p x t, AtLifesEnd p t → ThinksOf p x t →
    EngrossedIn p x t ∧ ∃ t', t ≼ t' ∧ GoesTo p x t'
  /-- 8.8: meditating with a mind engaged in the yoga of practice and not straying to anything else,
  one reaches the supreme Person. "Practice" is `Practices`, *abhyāsa* as in 6.35. -/
  bg_8_8 : ∀ p t, (∀ t', t ≼ t' → Practices p t' ∧ MindOnKrishna p t') →
    ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  /-- 8.12–13: whoever departs in yoga, uttering Om and thinking of Me, attains the supreme Goal.

  An earlier version kept 8.12 as data, since the English puts it in a separate sentence, and so left out its conditions.
  Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_8_13 : ∀ p t, DepartsInYoga p t →
    ∃ t', t ≼ t' ∧ AtHighestGoal p t'
  /-- 8.14: the yogi of constant concentration who remembers Me uninterruptedly attains Me.
  "Constant concentration" is *nitya-yukta*, constant `Disciplined`, as in 7.17. "Easily" is not
  encoded. -/
  bg_8_14 : ∀ p t, (∀ t', t ≼ t' → Disciplined p t' ∧ MindOnKrishna p t') →
    ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  -- Return and no return
  /-- 8.16: all the worlds, Brahma's included, are subject to return. Read as: being in any of them
  does not secure one against return. It does not say that everyone there returns.

  **Accepted by the project author.** -/
  bg_8_16_worlds : ∀ w, ¬ ∀ p t, InRealm p w t → ¬ Returns p t
  /-- 8.15–16: there is no rebirth after reaching Me. It speaks of birth, and does not mention
  release; see `no_return_is_release`.

  **Accepted by the project author.** -/
  bg_8_16 : ∀ p t, AttainsKrishna p t → ¬ Returns p t
  -- Day and night
  /-- 8.17–19: Brahma's day and night follow each other without end ("again and again"). Their
  length, a thousand yugas each, is not encoded. -/
  bg_8_17 : ∀ t, (∃ t', t ≼ t' ∧ Night t') ∧ ∃ t', t ≼ t' ∧ ¬ Night t'
  /-- 8.18: all manifested things emerge from the Unmanifest. -/
  bg_8_18_emerge : ∀ e t, ManifestAt e t → EmergesFrom e .source
  /-- 8.18: when night comes, they merge into it. So at night none is manifest. -/
  bg_8_18_dissolve : ∀ e t t', ManifestAt e t → Night t' →
    DissolvedIn e .source t' ∧ ¬ ManifestAt e t'
  /-- 8.19: that very multitude of beings comes to life again at the approach of day. "Beings" are
  read here as persons, who are born; "comes to life" as having a body.

  **Interpretive restriction.** The verse has no exception. We except the released, as in 2.22,
  because otherwise it contradicts 8.16: see `dissolution_needs_an_exception`. 14.2 later says that
  those who attain identity with Krishna "are not born even during creation".

  **Accepted by the project author.** -/
  bg_8_19 : ∀ p t, ¬ Released p t → ∃ t', t ≼ t' ∧ ¬ Night t' ∧ ∃ b, Wears p b t'
  /-- 8.20: the other, eternal Unmanifest is not destroyed when all beings are.

  **Accepted by the project author.** -/
  bg_8_20 : ∀ t, Persists .supreme t
  /-- 8.21: that is the supreme Goal, from which they do not return once they reach it. "My supreme
  abode" is not encoded; see `highest_goal_if_krishnas_abode`.

  **Accepted by the project author.** -/
  bg_8_21 : ∀ p t, AtHighestGoal p t → ¬ Returns p t
  -- The two courses
  /-- 8.24: knowers of Brahman who depart by the bright course attain Brahman. "Attain Brahman" is
  `OneWithBrahman`, what 2.72 promises at life's end.

  **Accepted by the project author.** -/
  bg_8_24 : ∀ p t, KnowsBrahman p t → DepartsBy p .bright t → ∃ t', t ≼ t' ∧ OneWithBrahman p t'
  /-- 8.25: the yogi who departs by the dark one reaches the lunar light and returns. "Yogi" is
  one who practices, not one who has yoga; see `dark_course_yogi_does_not_have_yoga`.

  **Accepted by the project author.** -/
  bg_8_25 : ∀ p t, Practices p t → DepartsBy p .dark t →
    ∃ u t', t ≼ u ∧ u ≼ t' ∧ InLunarLight p u ∧ NewBodyAt p t t'
  /-- 8.26: through the one, a person goes to the state of non-return. -/
  bg_8_26_bright : ∀ p t, DepartsBy p .bright t → ¬ Returns p t
  /-- 8.26: through the other, one returns again. -/
  bg_8_26_dark : ∀ p t, DepartsBy p .dark t → Returns p t
  /-- 8.27: no yogi who has known these two courses is deluded. "Yogi" as in 8.25. For one who has
  yoga this would need no premise; see `bg_8_27`.

  **Accepted by the project author.** -/
  bg_8_27 : ∀ p t, Practices p t → KnowsCourses p t → ¬ Deluded p t
  /-- 8.28: having known this, the yogi reaches the primordial, supreme state. "This" is read as the
  two courses of 8.27. That he transcends the results of righteous deeds is not encoded.

  **Accepted by the project author.** -/
  bg_8_28 : ∀ p t, Practices p t → KnowsCourses p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- 7.29 says that those who strive come to know Brahman, the individual Self, and all about
  actions. Chapter 7 made the three one predicate. 8.1–3 takes them apart, and 8.24 speaks of
  knowers of Brahman only. This unpacks the first of the three, so that 8.24 can apply to the people
  of 7.29.

  **Accepted by the project author.** -/
  interp_bg_8_knowing_all_three : ∀ p t, KnowsBrahmanAndAction p t → KnowsBrahman p t

open Ch02.Textual Ch02.Interp Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Textual Interp

/-! ## Block 1: is "no return" release? (8.15–16, 8.19, 8.21) -/

/-- One direction holds at any time: the released do not return. Uses `bg_2_51_unborn`. -/
theorem released_do_not_return [Ch02.Textual] (p : Person) (t : Time) (r : Released p t) :
    ¬ Returns p t :=
  fun ⟨t', l, b, w, n⟩ => n (bg_2_51_unborn p t r t' b l w)

/-- **At life's end, or without a body, release and no return are the same thing.** 8.16 and 8.21 speak
only of rebirth. For someone at life's end 2.22 supplies the rest, and for someone without a body 8.19
does: the unreleased come to life again.

In the middle of a life the two differ, and should: one who will be freed later in this same life
does not return, and is not released *yet*. Uses `bg_2_22` and `bg_2_51_unborn`. -/
theorem no_return_is_release [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (e : AtLifesEnd p t ∨ ∀ b, ¬ Wears p b t) : Released p t ↔ ¬ Returns p t := by
  refine ⟨released_do_not_return p t, fun n => Classical.byContradiction fun r => ?_⟩
  by_cases h : ∃ b, Wears p b t
  · obtain ⟨b, w⟩ := h
    obtain ⟨t', b', l, _, w', nw⟩ :=
      bg_2_22 p b t (e.elim id fun none => absurd w (none b)) w r
    exact n ⟨t', l, b', w', nw⟩
  · obtain ⟨t', l, _, b, w⟩ := bg_8_19 p t r
    exact n ⟨t', l, b, w, fun w' => h ⟨b, w'⟩⟩

/-- How much of `Ch04.Interp.interp_bg_4_attaining_releases` and
`Ch06.Interp.interp_bg_6_highest_goal_releases` this chapter proves: whoever has attained Krishna
(8.16) or the supreme Goal (8.21) is released *if* at life's end or without a body. For someone in the
middle of a life the two bridges are still needed; `Model.no_return_alone_is_not_release` shows that
nothing else gives them. -/
theorem attaining_releases_at_lifes_end [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (e : AtLifesEnd p t ∨ ∀ b, ¬ Wears p b t) (h : AttainsKrishna p t ∨ AtHighestGoal p t) :
    Released p t :=
  (no_return_is_release p t e).2 (h.elim (Textual.bg_8_16 p t) (bg_8_21 p t))

/-- Why 8.19 needs an exception: if everyone without exception came to life again, and in a new
body, nobody could ever attain Krishna or reach the supreme Goal. -/
theorem dissolution_needs_an_exception [Textual]
    (unrestricted : ∀ p t, ∃ t', t ≼ t' ∧ ¬ Night t' ∧ NewBodyAt p t t') :
    ¬ ∃ p t, AttainsKrishna p t ∨ AtHighestGoal p t :=
  fun ⟨p, t, h⟩ =>
    let ⟨t', l, _, n⟩ := unrestricted p t
    h.elim (fun a => Textual.bg_8_16 p t a ⟨t', l, n⟩) (fun g => bg_8_21 p t g ⟨t', l, n⟩)

/-- 8.16, first half: being with the gods (7.23), in the worlds of the righteous (6.41) or in
Brahma's world is not release. Uses `bg_2_51_unborn`. -/
theorem bg_8_16 [Ch02.Textual] [Textual] (w : Realm) :
    ¬ ∀ p t, InRealm p w t → Released p t :=
  fun all => bg_8_16_worlds w fun p t h => released_do_not_return p t (all p t h)

/-- What linking two words would do. If reaching the supreme Goal, which 8.21 calls "My supreme
abode", *is* attaining Krishna, then `interp_bg_6_highest_goal_releases` is just a case of
`interp_bg_4_attaining_releases`, and whoever keeps striving attains Krishna. The schools read "abode"
differently, so this is not a premise. Uses `bg_6_45`. -/
theorem highest_goal_if_krishnas_abode [Ch04.Interp] [Ch06.Textual]
    (stronger : ∀ p t, AtHighestGoal p t → AttainsKrishna p t) :
    (∀ p t, AtHighestGoal p t → Released p t) ∧
      ∀ p t, (∀ u, t ≼ u → Strives p u) → ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  ⟨fun p t g => Ch04.Interp.interp_bg_4_attaining_releases p t (stronger p t g),
    fun p t s => let ⟨t', l, _, g⟩ := bg_6_45 p t s; ⟨t', l, stronger p t' g⟩⟩

/-- Desire excludes release, and so does sin. This speaks of the moment only: since 2.22 looks to
life's end, one who desires or sins now can still be freed within this life; see
`Model.freed_in_this_life_model`. Uses `Ch03`'s 3.37, 3.39 and 3.40, and `Ch05.delusion_binds`.
Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`. -/
theorem desire_excludes_release [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    (p : Person) (t : Time) (h : IncursSin p t ∨ ∃ o, Desires p o t) : ¬ Released p t :=
  have ⟨o, d⟩ : ∃ o, Desires p o t := h.elim (Ch03.Textual.bg_3_37_sin p t) id
  (delusion_binds p t (Ch03.Textual.bg_3_40 p t (Ch03.Textual.bg_3_39 p o t d))).2

/-! ## Block 2: the last thought (8.5–8.14) -/

/-- 8.5: whoever departs thinking of Krishna attains him, and is released. It is 8.6 applied to
Krishna.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_8_5 [Ch04.Interp] [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (m : MindOnKrishna p t) : ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  let ⟨_, t', l, a⟩ := bg_8_6 p .krishna t e m
  ⟨t', l, a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩

/-- 8.5 is read as "then or later", like every "attains" in the project. Read more strongly, as going
to Krishna with no birth in between, it would make whoever dies in a body with Krishna in mind
released at that very moment, whatever came before in that life. The stronger reading is not a
premise. No premise of this chapter is used; it uses `bg_2_22`.

**Accepted by the project author:** the weaker reading. -/
theorem bg_8_5_if_straight [Ch02.Textual]
    (stronger : ∀ p t, AtLifesEnd p t → MindOnKrishna p t → ¬ Returns p t) (p : Person) (b : Body)
    (t : Time) (w : Wears p b t) (e : AtLifesEnd p t) (m : MindOnKrishna p t) : Released p t :=
  Classical.byContradiction fun r =>
    let ⟨t', b', l, _, w', n⟩ := bg_2_22 p b t e w r
    stronger p t e m ⟨t', l, b', w', n⟩

/-- 8.6 against 7.23: a devotee may die thinking of something else, and goes to that. It is where he
goes *next*, not where he ends: he still attains Krishna. Uses `bg_7_23_devotees`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem last_thought_is_not_the_last_word [Ch04.Interp] [Ch07.Textual] [Textual] (p : Person)
    (x : Entity) (t : Time) (d : DevotionVocab.Devoted p t) (e : AtLifesEnd p t)
    (h : ThinksOfEntity p x t) :
    (∃ t', t ≼ t' ∧ GoesToEntity p x t') ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  let ⟨t', l, a⟩ := bg_7_23_devotees p t d
  ⟨(bg_8_6 p (.entity x) t e h).2, t', l, a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩

/-- 8.6 against 2.51: "attains that very one" cannot always be a birth. Someone released while still
living may think of some entity at the end, and is not born again. If attaining it were being born,
no released person could die with a thought of anything but Krishna. Uses `bg_2_51_unborn`. -/
theorem attaining_an_entity_is_not_rebirth [Ch02.Textual] [Textual]
    (misreading : ∀ p x t t', t ≼ t' → GoesToEntity p x t' → NewBodyAt p t t') :
    ¬ ∃ p x t, Released p t ∧ AtLifesEnd p t ∧ ThinksOfEntity p x t :=
  fun ⟨p, x, t, r, e, h⟩ =>
    let ⟨t', l, g⟩ := (bg_8_6 p (.entity x) t e h).2
    released_do_not_return p t r ⟨t', l, misreading p x t t' l g⟩

/-- 8.7, "therefore, think of Me at all times": whenever death then comes, he is thinking of
Krishna, and so attains him. "And fight" adds nothing to the proof, and does not get in its way: see
`Model.obedient_arjuna_model`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_8_7 [Ch04.Interp] [Textual] (t : Time) (m : ∀ t', t ≼ t' → MindOnKrishna arjuna t')
    (t' : Time) (l : t ≼ t') (e : AtLifesEnd arjuna t') :
    ∃ u, t' ≼ u ∧ AttainsKrishna arjuna u ∧ Released arjuna u :=
  bg_8_5 _ t' e (m t' l)

/-- 8.8 and 8.14 with 8.16: constant practice, or constant yoga, with the mind on Krishna alone leads
to him and to release. Death is not mentioned.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_8_14 [Ch04.Interp] [Textual] (p : Person) (t : Time)
    (m : ∀ t', t ≼ t' → MindOnKrishna p t')
    (h : (∀ t', t ≼ t' → Practices p t') ∨ ∀ t', t ≼ t' → Disciplined p t') :
    ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  let ⟨t', l, a⟩ := h.elim (fun h => bg_8_8 p t fun u l => ⟨h u l, m u l⟩)
    (fun h => Textual.bg_8_14 p t fun u l => ⟨h u l, m u l⟩)
  ⟨t', l, a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩

/-- 8.11: the diligent enter "that immutable Goal". It is 6.45 again: "diligent" (*yati*) has the root
of 6.45's "assiduous", and is read as one who keeps striving. Freedom from attachment is not needed for the proof. Uses `bg_6_45`.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_8_11 [Ch06.Textual] [Ch06.Interp] (p : Person) (t : Time) (s : ∀ t', t ≼ t' → Strives p t') :
    ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  let ⟨t', l, _, g⟩ := bg_6_45 p t s
  ⟨t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 8.12–13 with 8.5: whoever departs in yoga, with Om and with Krishna in mind, reaches the supreme Goal and also
attains Krishna. The text does not say here that the two are one.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_8_13 [Ch06.Interp] [Textual] (p : Person) (t : Time) (d : DepartsInYoga p t) :
    (∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t') ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  let ⟨t', l, g⟩ := Textual.bg_8_13 p t d
  ⟨⟨t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩, (bg_8_6 p .krishna t d.dying d.mind).2⟩

/-! ## Block 3: day and night, and the two Unmanifests (8.17–8.22) -/

/-- 8.18 with 7.6: whatever is ever manifest emerges from the first Unmanifest, springs from Krishna,
and at some later night is dissolved again. The two origins do not exclude each other: 9.7 will say
that beings go back to Krishna's own *Prakrti*. Uses `bg_7_6_origin`. -/
theorem bg_8_18 [Ch07.Textual] [Textual] (e : Entity) (t : Time) (m : ManifestAt e t) :
    EmergesFrom e .source ∧ FromKrishna e ∧
      ∃ t', t ≼ t' ∧ DissolvedIn e .source t' ∧ ¬ ManifestAt e t' :=
  let ⟨t', l, n⟩ := (bg_8_17 t).1
  ⟨bg_8_18_emerge e t m, (bg_7_6_origin e t m).1, t', l, bg_8_18_dissolve e t t' m n⟩

/-- 8.20 against 2.16: "all beings are destroyed" cannot mean that they cease to have being, since
nothing does. They cease to be manifest, as in 2.28. Uses `Ch02.nothing_ceases_to_be` and
`Ch07.something_is_manifest`. -/
theorem dissolution_is_not_ceasing_to_be [Ch02.Textual] [Textual] :
    ¬ ∀ e t, DissolvedIn e .source t → CeasesToBe e :=
  fun misreading =>
    let ⟨e, t, m⟩ := something_is_manifest
    let ⟨t', _, n⟩ := (bg_8_17 t).1
    nothing_ceases_to_be e (misreading e t' (bg_8_18_dissolve e t t' m n).1)

/-- 8.18 against 8.21: why there are two Unmanifests. Beings merge into the first every night. If
that were reaching the second, the supreme Goal, everyone would be released by the next night.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem two_unmanifests [Ch06.Interp] [Textual]
    (misreading : ∀ p t, Night t → AtHighestGoal p t) (p : Person) (t : Time) :
    ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨t', l, n⟩ := (bg_8_17 t).1
  ⟨t', l, Ch06.Interp.interp_bg_6_highest_goal_releases p t' (misreading p t' n)⟩

/-- 8.20 with 2.16, 2.20 and 2.25: the marks of the second Unmanifest, eternal, unmanifest and not
destroyed, belong to *every* Self. So 8.20 does not tell us which Reality it means, nor whether
there is one Self. Uses `bg_2_25_unmanifest`, `Ch02.bg_2_18_self` and `Ch02.bg_2_20_eternal`.
Bridge: `interp_2_12_generalizes`. -/
theorem bg_8_20_fits_every_self [Ch02.Textual] [Ch02.Interp] (a : Atman) :
    Eternal (.atman a) ∧ (∀ t, ¬ ManifestAt (.atman a) t) ∧ Indestructible (.atman a) :=
  ⟨bg_2_20_eternal a, bg_2_25_unmanifest a, bg_2_18_self a⟩

/-- 8.22: the supreme Person, in whom all beings are and by whom all is pervaded, is reached through
one-pointed devotion. No new premise is needed: the three parts are 7.23, 7.7 and 2.24. That he
pervades beings is compatible with 7.12's "I am not in them": see `Ch07.being_in_is_not_pervading`.
Uses `bg_7_23_devotees`, `bg_7_7_strung` and `bg_2_24_omnipresent`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_8_22 [Ch02.Textual] [Ch04.Interp] [Ch07.Textual] :
    (∀ e, InKrishna e) ∧ Omnipresent (selfOf krishna) ∧
      ∀ p t, SoleDevotion p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  ⟨bg_7_7_strung, bg_2_24_omnipresent _, fun p t d =>
    let ⟨t', l, a⟩ := bg_7_23_devotees p t d.devoted
    ⟨t', l, a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩⟩

/-- What a stronger reading of 8.22 would decide. "By whom all this is pervaded" repeats 2.17, and by
2.24 *every* Self pervades everything. If only Krishna's Self did, there would be only one Self. The
project leaves this open until chapter 13, so it is not a premise. Uses `bg_2_24_omnipresent`. -/
theorem bg_8_22_one_self [Ch02.Textual] (stronger : ∀ a, Omnipresent a → a = selfOf krishna)
    (a b : Atman) : a = b :=
  (stronger a (bg_2_24_omnipresent a)).trans (stronger b (bg_2_24_omnipresent b)).symm

/-! ## Block 4: the two courses (8.23–8.28) -/

/-- 8.23–26: the two courses exclude each other. By the bright one a person departs released, by the
dark one unreleased. The first half needs `AtLifesEnd`, because of 2.22. -/
theorem bg_8_26 [Ch02.Textual] [Textual] (p : Person) (t : Time) :
    (AtLifesEnd p t → DepartsBy p .bright t → Released p t) ∧ (DepartsBy p .dark t → ¬ Released p t) :=
  ⟨fun e h => (no_return_is_release p t (.inl e)).2 (bg_8_26_bright p t h),
    fun h r => released_do_not_return p t r (bg_8_26_dark p t h)⟩

/-- 8.25 against 6.2 and 2.51: the yogi who returns does not have yoga (`Disciplined`), since whoever
has it is released. He is a yogi in the sense of one who practices. Chapter 6 has both uses: the yogi
of 6.2 or 6.8 has yoga, the one of 6.45 is on the way to it. The fallen yogi of 6.41 is in the same
position (`Ch06.fallen_did_not_have_yoga`). Bridges: those of `Ch06.yogi_is_released`. -/
theorem dark_course_yogi_does_not_have_yoga [Ch02.Textual] [Ch02.Interp] [Ch06.Textual]
    [Ch06.Interp] [Textual] (p : Person) (t : Time) (h : DepartsBy p .dark t) :
    ¬ Disciplined p t :=
  fun d => (bg_8_26 p t).2 h (yogi_is_released p t d).2.2.2.1

/-- 8.25 with 6.45: for one who keeps striving, the dark course is a detour. He reaches the lunar light and
is born again, and in the end he reaches the highest Goal and is released. Uses `bg_6_45`.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem dark_course_is_not_the_end [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person)
    (t : Time) (y : Practices p t) (s : ∀ t', t ≼ t' → Strives p t') (h : DepartsBy p .dark t) :
    (∃ u t', t ≼ u ∧ u ≼ t' ∧ InLunarLight p u ∧ NewBodyAt p t t') ∧
      ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  ⟨bg_8_25 p t y h, bg_8_11 p t s⟩

/-- 8.24 against 5.19–20 and 5.26: one already established in Brahman needs no course. At life's end
he is one with Brahman (2.72) and released, and he never takes the dark course. 8.24 is not in
conflict: it says that knowers of Brahman attain it then or later, and does not say that they lacked
it before, or that everyone must go this way. Uses `bg_2_72_end` and `Ch05.in_brahman_is_released`.
Bridges: those of `Ch05.in_brahman_is_released`. -/
theorem the_established_need_no_course [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual]
    [Textual] (p : Person) (t : Time) (b : InBrahman p t) :
    (AtLifesEnd p t → OneWithBrahman p t) ∧ Released p t ∧ ¬ DepartsBy p .dark t :=
  have r := (in_brahman_is_released p t b).2.1
  ⟨bg_2_72_end p t b, r, fun h => (bg_8_26 p t).2 h r⟩

/-- 7.29 with 8.24: those who came to know "Brahman, the individual Self, and all about actions" and
depart by the bright course attain Brahman and do not return.
Bridge: `interp_bg_8_knowing_all_three`. -/
theorem bg_8_24 [Ch02.Textual] [Textual] [Interp] (p : Person) (t : Time)
    (e : AtLifesEnd p t) (k : KnowsBrahmanAndAction p t) (h : DepartsBy p .bright t) :
    Released p t ∧ ∃ t', t ≼ t' ∧ OneWithBrahman p t' :=
  ⟨(bg_8_26 p t).1 e h, Textual.bg_8_24 p t (interp_bg_8_knowing_all_three p t k) h⟩

/-- 8.27: for one who *has* yoga, freedom from delusion needs no knowledge of the courses: he is not bound,
and by 3.29 the deluded are. So for the verse to say something, its yogi must again be one
who practices. Uses `Ch05.delusion_binds`. Bridges: `interp_bg_3_clinging_binds` and those of `Ch06.yogi_is_released`. -/
theorem bg_8_27 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch06.Textual] [Ch06.Interp]
    (p : Person) (t : Time) (d : Disciplined p t) : ¬ Deluded p t :=
  fun x => (yogi_is_released p t d).2.2.2.2 (delusion_binds p t x).1

/-- 8.27, "therefore, be steadfast in yoga at all times": then the dark course is closed to him,
whenever he dies. Bridges: those of `Ch06.yogi_is_released`. -/
theorem bg_8_27_therefore [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual]
    (t : Time) (d : ∀ t', t ≼ t' → Disciplined arjuna t') (t' : Time) (l : t ≼ t') :
    ¬ DepartsBy arjuna .dark t' ∧ Released arjuna t' :=
  ⟨fun h => dark_course_yogi_does_not_have_yoga _ t' h (d t' l),
    (yogi_is_released _ t' (d t' l)).2.2.2.1⟩

/-- 8.27–28 with 3.39–40: the yogi who has known the courses is undeluded, so he desires nothing now,
and he comes to the supreme state and is released. Uses `bg_3_39` and `bg_3_40`.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_8_28 [Ch03.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time)
    (y : Practices p t) (k : KnowsCourses p t) :
    ¬ Deluded p t ∧ (∀ o, ¬ Desires p o t) ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  have n := Textual.bg_8_27 p t y k
  let ⟨t', l, g⟩ := Textual.bg_8_28 p t y k
  ⟨n, fun o h => n (Ch03.Textual.bg_3_40 p t (Ch03.Textual.bg_3_39 p o t h)), t', l, g,
    Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-! ## Verses recorded as data -/

/-- 8.3–4: what the terms of 7.29–30 mean. "Action" here is narrower than `Act`, which covers
anything a person does. No premise uses these definitions. -/
def bg_8_3_answers : Topic → String
  | .brahman => "the Immutable, the supreme Brahman"
  | .individual => "selfhood, present in the individual plane"
  | .action => "the offerings that bring about the origin of the existence of things"
  | .physical => "the mutable entity"
  | .divine => "the Person"
  | .sacrifice => "Krishna himself, within this body"

/-- 8.9: what the supreme Person is called. -/
def bg_8_9_titles : List String := [
  "the Omniscient", "the Ancient", "the Ruler", "subtler than the subtle",
  "the Ordainer of everything", "of inconceivable form", "effulgent like the sun",
  "beyond darkness"]

/-- 8.10, 8.12: the practice at the time of death. -/
def bg_8_12_practice : List String := [
  "an unwavering mind", "devotion", "the strength of concentration",
  "the vital force fixed between the eyebrows", "all the senses controlled",
  "the mind confined in the heart", "the vital force fixed in the head", "firm in yoga"]

/-- 8.24–25: the stations of each course. -/
def bg_8_24_stations : Course → List String
  | .bright => ["fire", "light", "daytime", "the bright fortnight",
      "the six months of the northern solstice"]
  | .dark => ["smoke", "night", "the dark fortnight", "the six months of the southern solstice",
      "the lunar light"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨8, 1, .arjuna, "Asks what Brahman, the individual plane, action, and the other planes are."⟩,
  ⟨8, 2, .arjuna, "Asks who is in the sacrifice, and how Krishna is known at death."⟩,
  ⟨8, 3, .krishna, "Explains Brahman, the individual plane, and action."⟩,
  ⟨8, 4, .krishna, "Explains the physical and divine planes; he himself is in the sacrifice."⟩,
  ⟨8, 9, .krishna, "The supreme Person is all-knowing, ancient, subtle, beyond darkness."⟩]

end Gita.Ch08
