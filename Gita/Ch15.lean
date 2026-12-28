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
import Gita.Ch13
import Gita.Ch14

/-!
# Chapter 15: Puruṣottama Yoga

Built on `Core.lean` and chapters 2 to 14, none of which is changed by it.

* `SupremeVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_15_<verse>`.
* `Interp` holds one bridge: reaching the highest Goal is the same as attaining Krishna (15.6).
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Reach" and "become" are read as "then or later", as before.

**The state, the undecaying state and the supreme abode are one, and it is the highest Goal.** 15.4 speaks of a "state" (*pada*), 15.5
of "that undecaying state", 15.6 of "My supreme abode" (*dhāma paramaṁ mama*). 8.21 has the last words, with the same description, and
calls it the highest Goal. So all three are `AtHighestGoal`.

**Reaching that Goal is attaining Krishna.** 8.21, 10.12, 11.38, 12.4–5 and 15.6 point to it, and no verse says it outright. The project author decided it at
15.6, so it is a bridge, `interp_bg_15_goal_is_attaining_krishna`. It is not neutral between the schools; see `COVERAGE.md`.

**Words reused, because the Sanskrit is the same.**

* "I take refuge" (*prapadye*, 15.4) is `TakesRefuge`, as *prapadyante* in 7.14.
* "The deluded" (*vimūḍha*, 15.10) and "undeluded" (*amūḍha*, 15.5; *asammūḍha*, 15.19) go by `Deluded`, as in 10.3.
* "The eye of knowledge" (*jñāna-cakṣus*, 15.10) is `KnowsField`, as in 13.35.
* "Yogis who strive" (15.11) are `Strives` and `Disciplined`, as in 6.45 and 6.46.
* "Wise" (*buddhimān*, 15.20) is `Enlightened`, as in 4.18.
* "Has done what was to be done" (*kṛta-kṛtya*, 15.20) is that nothing is left in the sense of *kārya*, 3.17 and 3.22: `NeedsToDo`.

**The English of the data.**

* 15.6: "to which they do not return" is *yad gatvā na nivartante*, "*having gone* to which, they do not return". The English says that they do
  not come back to the abode. The verse says that they do not come back *from* it. 15.4 has it right.
* 15.8: "When the master leaves it and even when he assumes a body, he departs taking these" is "*whatever body the master obtains, and whatever he
  departs from*, he goes taking these along". The English reverses the order, and makes him depart when he assumes a body.
* 15.16: "the one existing as Maya" is *kūṭastha*, "the *unchanging*", the word of 6.8 and 12.3. "Maya" is commentary, not text.
  "Two kinds of *people*" is *puruṣau*, two "*Persons*", the word of 15.17. "All things" is *bhūtāni*, "all *beings*".
* 15.4: "must be sought" is an ought (*parimārgitavya*), not a report. 15.3–4 are one sentence: "*having cut* this tree …, *then* that state is to be sought".
  The English leaves 15.3 a fragment.
* 15.20: "fulfills their duties" is *kṛta-kṛtya*, "one who has *done* what was to be done". The English sounds like doing them.
* 15.5: "non-discrimination" is *moha*, "*delusion*"; "the evil of association" is *saṅga-doṣa*, "the evil of *attachment*", and the words in brackets are
  commentary; "devoted to spirituality" is *adhyātma-nitya*, "constant in the Self", as in 13.12; "the wise ones" is *amūḍhāḥ*, "the *undeluded*".
* 15.7: "becoming the eternal individual soul". In the Sanskrit "eternal" can go with "part": "an eternal part of Mine, having become the individual soul". Two others have
  it so. What is eternal does not become.
* 15.10: "diversely" is added. 15.11: "lack self-control" is *akṛtātman*, "of *unprepared* self", and "within themselves" is *ātmani*, "in the self".
* 15.3: "continuance" is *sampratiṣṭhā*, "foundation". 15.4: "eternal Manifestation" is *pravṛttiḥ purāṇī*, "the *ancient* going forth".
* 15.17: "transcendental Self" is *paramātman*, "*supreme* Self", as in 13.23.
-/

namespace Gita.Ch15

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
open Gita.Ch13 hiding Textual Interp recorded
open Gita.Ch14 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- What the soul presides over when it experiences objects (15.9), "with the mind as the sixth" (15.7). -/
inductive Sense | ear | eye | touch | taste | smell | mind
  deriving DecidableEq, Repr

/-- What comes from Krishna by 15.15. "Loss" (*apohana*) is the loss of memory and knowledge. -/
inductive Recollection | memory | knowledge | loss
  deriving DecidableEq, Repr

/-- The three *puruṣa*s of 15.16–18. What the immutable one is, the schools dispute, and it is not said here.

**Accepted by the project author.** -/
inductive Purusha | mutable | immutable | supreme
  deriving DecidableEq, Repr

class SupremeVocab [World] where
  /-- Knows the peepul tree of 15.1–3, whose roots are above. -/
  KnowsTree : Person → Time → Prop
  /-- Is a knower of the Vedas (*veda-vid*, 15.1, 15.15). -/
  KnowsVedas : Person → Time → Prop
  /-- That state is to be sought by the person (15.4). An ought, so it does not say that the person seeks it.

  **Accepted by the project author.** -/
  OughtToSeek : Person → Time → Prop
  /-- Seeks that state in the way of 15.4, with the thought "I take refuge in that primal Person". -/
  SeeksState : Person → Time → Prop
  /-- Is a part (*aṁśa*) of Krishna that has become an individual soul (15.7). What "a part" means is not said. It is no fragment, see
  `a_part_is_not_a_fragment`. Not identified with `SustainedByPart` (10.42), where the part is what sustains the world.

  **Accepted by the project author.** -/
  PartOfKrishna : Atman → Prop
  /-- `BringsSenses p t t'`: the senses and mind that the person had at `t` have been taken along to `t'` (15.8). -/
  BringsSenses : Person → Time → Time → Prop
  /-- Presides over that sense (15.9). -/
  PresidesOver : Person → Sense → Time → Prop
  /-- Experiences that object (*upasevate*, 15.9). Distinct from desiring it; see `experiencing_is_not_desiring`.

  **Accepted by the project author.** -/
  ExperiencesObject : Person → Obj → Time → Prop
  /-- Sees the soul as it departs, stays and experiences (15.10–11). Not identified with `SeesSelf` (6.20, 13.25).

  **Accepted by the project author.** -/
  SeesSoul : Person → Time → Prop
  /-- Is of unprepared, unrefined self (*akṛtātman*, 15.11). Not identified with lacking control of the mind (6.36).

  **Accepted by the project author.** -/
  Unprepared : Person → Time → Prop
  /-- Comes from Krishna (*mattaḥ*, 15.15). It does not mean that he hands it out; see `bg_15_15_loss`.

  **Accepted by the project author.** -/
  RecollectionFromKrishna : Recollection → Prop
  /-- Belongs to that *puruṣa* (15.16–18). -/
  Includes : Purusha → Entity → Prop
  /-- `Transcends x y`: `x` is beyond, or higher than, `y` (15.18). -/
  Transcends : Purusha → Purusha → Prop
  /-- Knows Krishna as the supreme Person, "thus", that is as 15.16–18 say (15.19). Not identified with `KnowsKrishna`.

  **Accepted by the project author.** -/
  KnowsSupremePerson : Person → Time → Prop
  /-- Is all-knowing (*sarva-vid*, 15.19). Not identified with `HasKnowledge` or `NothingLeftToKnow`, and less than knowing Krishna as he
  knows himself; see `all_knowing_is_not_comprehending`.

  **Accepted by the project author.** -/
  KnowsAll : Person → Time → Prop
  /-- Has understood this teaching (15.20). -/
  UnderstandsTeaching : Person → Time → Prop

export SupremeVocab (KnowsTree KnowsVedas OughtToSeek SeeksState PartOfKrishna BringsSenses PresidesOver ExperiencesObject
  SeesSoul Unprepared RecollectionFromKrishna Includes Transcends KnowsSupremePerson KnowsAll UnderstandsTeaching)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab] [SupremeVocab]

/-- 15.5: the marks of those who reach the undecaying state. All are kept as conditions. "Free from the dualities known as happiness and
sorrow" is `EvenIn`, as in 2.15 and 2.38. -/
structure MarksOfUndeluded (p : Person) (t : Time) : Prop where
  no_pride : ¬ Proud p t
  undeluded : ¬ Deluded p t
  no_attachment : ∀ o, ¬ AttachedTo p o t
  constant_in_self : HasMark p .constantInSelfKnowledge t
  no_desire : ∀ o, ¬ Desires p o t
  joy_and_sorrow : EvenIn p .happinessSorrow t

/-! ## Textual premises -/

class Textual : Prop where
  -- The tree and the state beyond it
  /-- 15.1: he who knows that tree is a knower of the Vedas. -/
  bg_15_1 : ∀ p t, KnowsTree p t → KnowsVedas p t
  /-- 15.3–4: having cut this tree with the strong sword of detachment, one should then seek that state. The tree is an image; what cuts it is
  detachment, so the condition is that one is attached to nothing. Krishna, who speaks, is not told to seek it.

  **Accepted by the project author.** -/
  bg_15_4 : ∀ p t, p ≠ krishna → (∀ o, ¬ AttachedTo p o t) → OughtToSeek p t
  /-- 15.4: "I take refuge in that primal Person". Read as the thought of the one who seeks. That the primal Person is Krishna is how the poem
  uses these words in 11.38 and 10.12.

  **Accepted by the project author.** -/
  bg_15_4_refuge : ∀ p t, SeeksState p t → TakesRefuge p t
  /-- 15.5: those with these marks go to that undecaying state. (That one does not return from there, 15.4 and 15.6, is `bg_8_21`.)

  **Accepted by the project author.** -/
  bg_15_5 : ∀ p t, MarksOfUndeluded p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'
  -- The individual soul
  /-- 15.7: a part of Mine has become the individual soul in the world of the living. The Self of whoever is not Krishna is such a part.
  (Its being eternal is proved in `bg_15_7`.) As in 7.5, Krishna is left out, since he is no individual soul.

  **Accepted by the project author.** -/
  bg_15_7 : ∀ p, p ≠ krishna → PartOfKrishna (selfOf p)
  /-- 15.7–8: whatever body the master obtains, and whatever he departs from, he goes taking the senses and the mind along. Read of the passage
  from one body to the next, at life's end. "The master" (*īśvara*) is here the soul, master of the body, and not God.

  **Accepted by the project author.** -/
  bg_15_8 : ∀ p t t', AtLifesEnd p t → t ≼ t' → NewBodyAt p t t' → BringsSenses p t t'
  /-- 15.9: he experiences objects by presiding over the ear, the eye, touch, taste, smell and the mind. Read as: whoever experiences an object does it
  through one of these.

  **Accepted by the project author.** -/
  bg_15_9 : ∀ p o t, ExperiencesObject p o t → ∃ s, PresidesOver p s t
  /-- 15.10: the deluded do not see it. -/
  bg_15_10_deluded : ∀ p t, Deluded p t → ¬ SeesSoul p t
  /-- 15.10: those with the eye of knowledge see it.

  **Accepted by the project author.** -/
  bg_15_10_eye : ∀ p t, KnowsField p t → SeesSoul p t
  /-- 15.11: the yogis who strive see it.

  **Accepted by the project author.** -/
  bg_15_11_yogis : ∀ p t, Strives p t → Disciplined p t → SeesSoul p t
  /-- 15.11: those of unprepared self do not see it, even though they strive. "Unintelligent" only describes them. -/
  bg_15_11_unprepared : ∀ p t, Unprepared p t → ¬ SeesSoul p t
  -- Krishna in the world
  /-- 15.15: from Me come memory, knowledge and their loss.

  **Accepted by the project author.** -/
  bg_15_15 : ∀ r, RecollectionFromKrishna r
  /-- 15.15: I am the knower of the Vedas. -/
  bg_15_15_vedas : ∀ t, KnowsVedas krishna t
  -- The three Persons
  /-- 15.16: the mutable is all beings. "Beings" are bodies here, as in 7.6 and 9.4–5. Whether the souls in them belong to it too is not said.

  **Accepted by the project author.** -/
  bg_15_16 : ∀ b, Includes .mutable (.body b)
  /-- 15.17–18: the supreme Person is called the supreme Self, and it is I. -/
  bg_15_17_krishna : Includes .supreme (.atman (selfOf krishna))
  /-- 15.17: the supreme Person is different (*anya*) from those two. Read as: what belongs to the supreme belongs to neither of the others. It does not
  say that the Self of a person belongs to one of the others; see `bg_15_17_many_selves`.

  **Accepted by the project author.** -/
  bg_15_17_other : ∀ e, Includes .supreme e → ¬ Includes .mutable e ∧ ¬ Includes .immutable e
  /-- 15.18: I am beyond the mutable. -/
  bg_15_18_mutable : Transcends .supreme .mutable
  /-- 15.18: and higher even than the immutable. -/
  bg_15_18_immutable : Transcends .supreme .immutable
  -- Knowing him
  /-- 15.19: whoever, undeluded, thus knows Me as the supreme Person is all-knowing. -/
  bg_15_19_all : ∀ p t, ¬ Deluded p t → KnowsSupremePerson p t → KnowsAll p t
  /-- 15.19: and adores Me with his whole being. Encoded as `Devoted`. That "with his whole being" means devotion to him *alone* is not assumed.

  **Accepted by the project author.** -/
  bg_15_19_adores : ∀ p t, ¬ Deluded p t → KnowsSupremePerson p t → DevotionVocab.Devoted p t
  /-- 15.20: having understood this, one becomes wise and one who has done what was to be done.

  **Accepted by the project author.** -/
  bg_15_20 : ∀ p t, UnderstandsTeaching p t → ∃ t', t ≼ t' ∧ Enlightened p t' ∧ ∀ a, ¬ NeedsToDo p a t'

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- 15.6 and 8.21: the highest Goal, from which none return, is "My supreme abode". Read as: to be at that Goal and to have attained Krishna are the same.
  10.12 and 11.38 call Krishna himself the supreme abode, and 12.4–5 give both to the same people, but no verse says outright that they are one. The premises
  do not force it (`Model.goal_link_is_an_assumption`). Without it the poem's two names for the end would stay two things.

  **Accepted by the project author.** -/
  interp_bg_15_goal_is_attaining_krishna : ∀ p t, AtHighestGoal p t ↔ AttainsKrishna p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Ch10.Textual Ch13.Textual Ch14.Textual Textual Interp

/-! ## Block 1: the state from which they do not return (15.4–15.6) -/

/-- 15.4 and 15.6: whoever seeks that state by taking refuge reaches it, and does not return. The verse only says that it should be sought; that the
seeker arrives comes from 9.32. No bridge is used. Uses `Ch09.Textual.bg_9_32` and `bg_8_21`. -/
theorem bg_15_4 [Ch08.Textual] [Ch09.Textual] [Textual] (p : Person) (t : Time) (h : SeeksState p t) :
    ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ ¬ Returns p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t (bg_15_4_refuge p t h)
  ⟨t', l, g, bg_8_21 p t' g⟩

/-- 15.5: the undeluded are sinless now, and reach the state without return. Uses `Ch03.no_desire_no_sin` and `bg_8_21`. -/
theorem bg_15_5 [Ch03.Textual] [Ch08.Textual] [Textual] (p : Person) (t : Time) (h : MarksOfUndeluded p t) :
    ¬ IncursSin p t ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ ¬ Returns p t' :=
  let ⟨t', l, g⟩ := Textual.bg_15_5 p t h
  ⟨no_desire_no_sin p t h.no_desire, t', l, g, bg_8_21 p t' g⟩

/-- 15.4 and 15.6, "they do not return", give release at life's end, or for one without a body, and no more. Within a life the bridge
`Ch06.Interp.interp_bg_6_highest_goal_releases` is still needed; `Model.no_return_alone_is_not_release` proves that. Uses `bg_8_21` and
`Ch08.no_return_is_release`. -/
theorem bg_15_6 [Ch02.Textual] [Ch08.Textual] (p : Person) (t : Time) (g : AtHighestGoal p t) :
    ¬ Returns p t ∧ ((AtLifesEnd p t ∨ ∀ b, ¬ Wears p b t) → Released p t) :=
  have n := bg_8_21 p t g
  ⟨n, fun e => (no_return_is_release p t e).2 n⟩

/-- 15.6: with the link, all paths have one end. Whoever has the marks of 15.5, seeks the state of 15.4, takes refuge (9.32) or keeps striving (6.45) attains Krishna, and
whoever is devoted (7.23) or has Knowledge (7.19) reaches the highest Goal; then or later. Compare `Ch08.highest_goal_if_krishnas_abode`. Uses `bg_6_45`,
`bg_7_19`, `bg_7_23_devotees` and `Ch09.Textual.bg_9_32`. Bridge: `interp_bg_15_goal_is_attaining_krishna`. -/
theorem all_paths_have_one_end [Ch06.Textual] [Ch07.Textual] [Ch09.Textual] [Textual] [Interp] (p : Person) (t : Time) :
    (MarksOfUndeluded p t ∨ SeeksState p t ∨ TakesRefuge p t ∨ (∀ u, t ≼ u → Strives p u) → ∃ t', t ≼ t' ∧ AttainsKrishna p t') ∧
      (DevotionVocab.Devoted p t ∨ HasKnowledge p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t') := by
  constructor
  · intro h
    have ⟨t', l, g⟩ : ∃ t', t ≼ t' ∧ AtHighestGoal p t' := by
      rcases h with h | h | h | h
      · exact Textual.bg_15_5 p t h
      · exact Ch09.Textual.bg_9_32 p t (bg_15_4_refuge p t h)
      · exact Ch09.Textual.bg_9_32 p t h
      · exact let ⟨t', l, _, g⟩ := bg_6_45 p t h; ⟨t', l, g⟩
    exact ⟨t', l, (interp_bg_15_goal_is_attaining_krishna p t').1 g⟩
  · intro h
    have ⟨t', l, a⟩ : ∃ t', t ≼ t' ∧ AttainsKrishna p t' := by
      rcases h with h | h
      · exact bg_7_23_devotees p t h
      · exact let ⟨t', l, a, _⟩ := bg_7_19 p t h; ⟨t', l, a⟩
    exact ⟨t', l, (interp_bg_15_goal_is_attaining_krishna p t').2 a⟩

/-- 15.6: with the link, the bridges `interp_bg_4_attaining_releases` and `interp_bg_6_highest_goal_releases` say the same, so one of the two would be enough. One is still
needed: `Model.no_return_alone_is_not_release` has the link and neither of them. Bridge: `interp_bg_15_goal_is_attaining_krishna`. -/
theorem one_release_bridge_suffices [Interp] :
    (∀ p t, AttainsKrishna p t → Released p t) ↔ ∀ p t, AtHighestGoal p t → Released p t :=
  ⟨fun h p t g => h p t ((interp_bg_15_goal_is_attaining_krishna p t).1 g),
    fun h p t a => h p t ((interp_bg_15_goal_is_attaining_krishna p t).2 a)⟩

/-! ## Block 2: the individual soul (15.7–15.11) -/

/-- 15.7 with 7.5: the Self of a person other than Krishna is a part of him and of his higher Nature, "which has become the individual soul" (*jīva-bhūta*
in both verses). It is eternal and all-pervading and never began to be, so "becoming the eternal soul" is no beginning. Uses `bg_7_5`,
`Ch02.bg_2_20_eternal`, `nothing_comes_to_be` and `bg_2_24_omnipresent`. Bridge: `interp_2_12_generalizes`. -/
theorem bg_15_7 [Ch02.Textual] [Ch02.Interp] [Ch07.Textual] [Textual] (p : Person) (n : p ≠ krishna) :
    PartOfKrishna (selfOf p) ∧ OfHigherNature (selfOf p) ∧ Eternal (.atman (selfOf p)) ∧
      ¬ ComesToBe (.atman (selfOf p)) ∧ Omnipresent (selfOf p) :=
  ⟨Textual.bg_15_7 p n, bg_7_5 p n, bg_2_20_eternal _, nothing_comes_to_be _, bg_2_24_omnipresent _⟩

/-- 15.7, what "part" may *not* mean. A fragment would leave something outside it. By 2.24 every Self pervades everything. Uses `bg_2_24_omnipresent`
and `Ch04.krishna_is_not_arjuna`. Compare `Ch10.a_part_is_not_a_piece_of_the_self`. -/
theorem a_part_is_not_a_fragment [Ch02.Textual] [Ch04.Textual] [Textual] :
    ¬ ∀ a, PartOfKrishna a → ∃ e, ¬ Pervades a e :=
  fun misreading => let ⟨e, h⟩ := misreading _ (Textual.bg_15_7 arjuna fun e => krishna_is_not_arjuna e.symm)
  h (bg_2_24_omnipresent _ e)

/-- 15.7, what would settle the question of one Self or many. If a part of Krishna is his whole Self, only seemingly divided, then all persons share
one Self. If a part is always other than the whole, then nobody shares his. The verse says neither, so neither is a premise. -/
theorem bg_15_7_one_or_many [Textual] :
    ((∀ a, PartOfKrishna a → a = selfOf krishna) → ∀ p q, selfOf p = selfOf q) ∧
      ((∀ a, PartOfKrishna a → a ≠ selfOf krishna) → ∀ p, p ≠ krishna → selfOf p ≠ selfOf krishna) :=
  ⟨fun whole =>
    have h : ∀ p, selfOf p = selfOf krishna := fun p =>
      Classical.byCases (fun e : p = krishna => e ▸ rfl) fun n => whole _ (Textual.bg_15_7 p n)
    fun p q => (h p).trans (h q).symm,
   fun other p n => other _ (Textual.bg_15_7 p n)⟩

/-- 15.8 with 2.22: whoever dies unreleased obtains a new body and has the senses and mind along in it. Whoever dies released obtains none, so 15.8 needs no
exception. Uses `bg_2_22` and `Ch08.released_do_not_return`. -/
theorem bg_15_8 [Ch02.Textual] [Textual] (p : Person) (b : Body) (t : Time) (e : AtLifesEnd p t) (w : Wears p b t) :
    (¬ Released p t → ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BringsSenses p t t') ∧
      (Released p t → ¬ Returns p t) :=
  ⟨fun r => let ⟨t', b', l, _, w', n⟩ := bg_2_22 p b t e w r
    ⟨t', l, ⟨b', w', n⟩, Textual.bg_15_8 p t t' e l ⟨b', w', n⟩⟩, released_do_not_return p t⟩

/-- 15.8 beside 8.6: the mind goes along, and one attains what it last dwelt on. Two facts about the same death. That the first is the reason of the second is
not said. Uses `bg_2_22` and `Ch08.Textual.bg_8_6`. -/
theorem bg_15_8_last_thought [Ch02.Textual] [Ch08.Textual] [Textual] (p : Person) (b : Body) (x : Thought) (t : Time)
    (e : AtLifesEnd p t) (w : Wears p b t) (r : ¬ Released p t) (h : ThinksOf p x t) :
    (∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BringsSenses p t t') ∧ ∃ t', t ≼ t' ∧ GoesTo p x t' :=
  ⟨(bg_15_8 p b t e w).1 r, (Ch08.Textual.bg_8_6 p x t e h).2⟩

/-- 15.8 and 15.10, "departing". It is the person who goes from body to body, not the Self that moves away. If leaving a body meant that the Self no longer
pervades it, then by 2.24 nobody could leave one, and all who die would be released. Uses `bg_2_24_omnipresent` and `bg_2_22`. -/
theorem departing_is_not_moving_away [Ch02.Textual]
    (misreading : ∀ p b t t', t ≼ t' → Wears p b t → ¬ Wears p b t' → ¬ Pervades (selfOf p) (.body b))
    (p : Person) (b : Body) (t : Time) (e : AtLifesEnd p t) (w : Wears p b t) : Released p t :=
  Classical.byContradiction fun r => let ⟨t', _, l, n, _⟩ := bg_2_22 p b t e w r
  misreading p b t t' l w n (bg_2_24_omnipresent _ _)

/-- 15.9 against 6.4 and 2.64: experiencing objects is not desiring them. The data has "enjoys". If it were desire, nobody released could experience anything.
Uses `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem experiencing_is_not_desiring [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    (misreading : ∀ p o t, ExperiencesObject p o t → Desires p o t) :
    ¬ ∃ p o t, Released p t ∧ ExperiencesObject p o t :=
  fun ⟨p, o, t, r, x⟩ => desire_excludes_release p t (.inr ⟨o, misreading p o t x⟩) r

/-- 15.9–10, "experiencing, in association with the qualities": what there is to be seen. Whoever has a body experiences some quality (13.22), and unless he is
beyond them, some quality binds him (14.5) and he is attached to them. Uses `bg_13_22_experiences` and `Ch14.bg_14_5`. Bridge:
`interp_bg_14_binding_is_attachment`. -/
theorem in_association_with_the_qualities [Ch13.Textual] [Ch14.Textual] [Ch14.Interp] (p : Person) (b : Body) (t : Time)
    (w : Wears p b t) :
    (∃ g, Experiences p g t) ∧ (¬ BeyondGunas p t → (∃ g, Binds g p t) ∧ AttachedToGunas p t) :=
  ⟨bg_13_22_experiences p b t w, fun n =>
    let ⟨⟨g, h, _⟩, a⟩ := Ch14.bg_14_5 p b t w n
    ⟨⟨g, h⟩, a⟩⟩

/-- 15.10: those with the eye of knowledge see the soul, and always will be undeluded. Whoever desires anything does not see it, since desire deludes. Uses
`Ch13.bg_13_35`, `bg_3_39` and `bg_3_40`. -/
theorem bg_15_10 [Ch03.Textual] [Ch04.Textual] [Ch05.Textual] [Ch13.Textual] [Textual] (p : Person) (t : Time) :
    (KnowsField p t → SeesSoul p t ∧ ∀ t', t ≼ t' → ¬ Deluded p t') ∧ ((∃ o, Desires p o t) → ¬ SeesSoul p t) :=
  ⟨fun k => ⟨bg_15_10_eye p t k, fun t' l => ((Ch13.bg_13_35 p t k).2.2 t' l).1⟩,
    fun ⟨o, d⟩ => bg_15_10_deluded p t (bg_3_40 p t (bg_3_39 p o t d))⟩

/-- 15.11: striving by itself is not enough. If all who strive saw the soul, nobody of unprepared self could strive, and the verse says that some do. -/
theorem striving_is_not_enough [Textual] (misreading : ∀ p t, Strives p t → SeesSoul p t) :
    ¬ ∃ p t, Strives p t ∧ Unprepared p t :=
  fun ⟨p, t, s, u⟩ => bg_15_11_unprepared p t u (misreading p t s)

/-- 15.11 with 6.45: and yet their striving is not in vain. They do not see it now, are not yet yogis, and, if they keep striving, will reach the highest Goal.
Uses `bg_6_45`. -/
theorem the_unprepared_striver_arrives [Ch06.Textual] [Textual] (p : Person) (t : Time) (s : ∀ t', t ≼ t' → Strives p t') (u : Unprepared p t) :
    ¬ SeesSoul p t ∧ ¬ Disciplined p t ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' :=
  have n := bg_15_11_unprepared p t u
  let ⟨t', l, _, g⟩ := bg_6_45 p t s
  ⟨n, fun d => n (bg_15_11_yogis p t (s t (Sorts.le_refl t)) d), t', l, g⟩

/-! ## Block 3: Krishna in the world (15.12–15.15) -/

/-- 15.13–14: entering the earth he sustains the beings, and as the fire in them digests their food. That he sustains them was said in 9.5 and 10.42. "Entering"
and "residing in the bodies" do not mean that they contain him (9.4), and "I digest" does not make him a real agent (4.13). Uses `bg_9_5_sustain`,
`Ch10.Textual.bg_10_42`, `bg_2_24_omnipresent`, `Ch09.Textual.bg_9_4` and `bg_4_13_non_agent`. -/
theorem bg_15_13 [Ch02.Textual] [Ch04.Textual] [Ch09.Textual] [Ch10.Textual] (b : Body) :
    SustainedByKrishna (.body b) ∧ (∀ t, ManifestAt (.body b) t → SustainedByPart (.body b)) ∧
      Pervades (selfOf krishna) (.body b) ∧ ¬ ContainsKrishna (.body b) ∧ ∀ a t, ¬ ReallyDoes krishna a t :=
  ⟨bg_9_5_sustain b, Ch10.Textual.bg_10_42 _, bg_2_24_omnipresent _ _, Ch09.Textual.bg_9_4 b, bg_4_13_non_agent⟩

/-- 15.15, "seated in the hearts of all": his Self is the knower in every body and pervades it, and he is not contained in it. This is what 10.20 and 13.3 already
say. It is said of *all*, unlike 9.29, "I exist in them", which is said of devotees. Uses `bg_13_3`, `bg_2_24_omnipresent` and `Ch09.Textual.bg_9_4`. -/
theorem bg_15_15 [Ch02.Textual] [Ch09.Textual] [Ch13.Textual] (b : Body) :
    FieldVocab.KnowerOf (selfOf krishna) b ∧ Pervades (selfOf krishna) (.body b) ∧ ¬ ContainsKrishna (.body b) :=
  ⟨bg_13_3 b, bg_2_24_omnipresent _ _, Ch09.Textual.bg_9_4 b⟩

/-- 15.15, "from Me come memory, knowledge and their loss", beside 2.62–63. Whoever desires comes to anger, delusion and failure of memory: the loss comes about through
the person's own desire. It also comes from Krishna, as everything does (10.5), and yet he does nothing, his Self assigns no results, and he hates and favors no one. Uses
`bg_2_62_anger`, `bg_2_63_delusion`, `bg_2_63_memory`, `bg_4_13_non_agent`, `Ch05.Textual.bg_5_14` and `bg_9_29_impartial`. -/
theorem bg_15_15_loss [Ch02.Textual] [Ch04.Textual] [Ch05.Textual] [Ch09.Textual] [Textual] (p : Person) (o : Obj)
    (t : Time) (d : Desires p o t) :
    (∃ t', t ≼ t' ∧ MemoryFailed p t') ∧ RecollectionFromKrishna .loss ∧ (∀ a u, ¬ ReallyDoes krishna a u) ∧
      ¬ CreatesFor (selfOf krishna) .results p ∧ ¬ Detested p t ∧ ¬ Favored p t :=
  let ⟨_, l₁, h₁⟩ := bg_2_62_anger p o t d
  let ⟨_, l₂, h₂⟩ := bg_2_63_delusion p _ h₁
  let ⟨t', l₃, h₃⟩ := bg_2_63_memory p _ h₂
  ⟨⟨t', Sorts.le_trans l₁ (Sorts.le_trans l₂ l₃), h₃⟩, Textual.bg_15_15 _, bg_4_13_non_agent, Ch05.Textual.bg_5_14 _ _ _,
    bg_9_29_impartial p t⟩

/-- 15.15, the misreading: if whatever comes from Krishna were handed out by his Self to someone, 5.14 would be false. Uses `Ch05.Textual.bg_5_14`. Compare
`Ch10.springing_from_krishna_is_not_being_assigned`. -/
theorem coming_from_krishna_is_not_being_assigned [Ch05.Textual] [Textual] :
    ¬ ∀ r, RecollectionFromKrishna r → ∃ p, CreatesFor (selfOf krishna) .results p :=
  fun misreading => let ⟨p, h⟩ := misreading .loss (Textual.bg_15_15 _)
  Ch05.Textual.bg_5_14 _ _ p h

/-! ## Block 4: the mutable, the immutable and the supreme Person (15.16–15.18) -/

/-- 15.17–18: the supreme Person is beyond both the others, and nothing is higher than he (7.7). His Self is no body, belongs to neither of the two, pervades the worlds
and is eternal and indestructible, and he sustains every body. Uses `bg_7_7_highest`, `bg_2_24_omnipresent`, `Ch02.bg_2_20_eternal`, `Ch02.bg_2_18_self` and
`bg_9_5_sustain`. Bridge: `interp_2_12_generalizes`. -/
theorem bg_15_18 [Ch02.Textual] [Ch02.Interp] [Ch07.Textual] [Ch09.Textual] [Textual] :
    (Transcends .supreme .mutable ∧ Transcends .supreme .immutable ∧ ∀ e, ¬ HigherThanKrishna e) ∧
      (¬ Includes .mutable (.atman (selfOf krishna)) ∧ ¬ Includes .immutable (.atman (selfOf krishna))) ∧
      Omnipresent (selfOf krishna) ∧ Eternal (.atman (selfOf krishna)) ∧ Indestructible (.atman (selfOf krishna)) ∧
      ∀ b, SustainedByKrishna (.body b) ∧ ¬ Includes .supreme (.body b) :=
  ⟨⟨bg_15_18_mutable, bg_15_18_immutable, bg_7_7_highest⟩, bg_15_17_other _ bg_15_17_krishna, bg_2_24_omnipresent _,
    bg_2_20_eternal _, bg_2_18_self _, fun b => ⟨bg_9_5_sustain b, fun s => (bg_15_17_other _ s).1 (bg_15_16 b)⟩⟩

/-- 15.16, "mutable" as perishable. If whatever belongs to the mutable is bound to perish, then no Self belongs to it, for a Self is never manifest (2.25). So on that
reading the mutable are the bodies, or the souls only as joined to bodies. Uses `bg_2_25_unmanifest`. -/
theorem no_self_is_mutable_if_mutable_is_perishable [Ch02.Textual]
    (perishable : ∀ e, Includes .mutable e → BoundToPerish e) (a : Atman) : ¬ Includes .mutable (.atman a) :=
  fun h => let ⟨⟨t, m⟩, _⟩ := perishable _ h
  bg_2_25_unmanifest a t m

/-- 15.16 against 12.3: "the immutable" (*akṣara*) and "unchanging" (*kūṭastha*) stand in both verses, and cannot simply mean the same. The marks of 12.3 are pervading
all, being unmanifest and being eternal, and every Self has them (2.24–25). If whatever has them were the immutable of 15.16, Krishna's own Self would belong to it, but he is
higher than it. So the immutable of 15.16 is something narrower. Uses `Ch12.bg_12_3`. Bridge: `interp_2_12_generalizes`. -/
theorem the_immutable_is_not_that_of_12_3 [Ch02.Textual] [Ch02.Interp] [Textual] :
    ¬ ∀ a, Omnipresent a → (∀ t, ¬ ManifestAt (.atman a) t) → Eternal (.atman a) → Includes .immutable (.atman a) :=
  fun misreading =>
    have ⟨o, m, e, _⟩ := Ch12.bg_12_3 (selfOf krishna)
    (bg_15_17_other _ bg_15_17_krishna).2 (misreading _ o m e)

/-- 15.16–17, what would give many Selves. If the Self of each person other than Krishna belongs to the mutable or to the immutable, as bound and released souls,
then nobody shares Krishna's Self. "Different" by itself does not say this, so it is not a premise. -/
theorem bg_15_17_many_selves [Textual]
    (souls : ∀ p, p ≠ krishna → Includes .mutable (.atman (selfOf p)) ∨ Includes .immutable (.atman (selfOf p)))
    (p : Person) (n : p ≠ krishna) : selfOf p ≠ selfOf krishna :=
  fun e => have ⟨m, i⟩ := bg_15_17_other _ bg_15_17_krishna
  (souls p n).elim (fun h => m (e ▸ h)) fun h => i (e ▸ h)

/-- 15.17, what would give one Self. If "the supreme Self" is the Self of everyone, and only one Self is supreme, then all persons share it. The verse does not say
whose Self it is, so this is not a premise either. -/
theorem bg_15_17_one_self [Textual] (of_all : ∀ p, Includes .supreme (.atman (selfOf p)))
    (one : ∀ a a', Includes .supreme (.atman a) → Includes .supreme (.atman a') → a = a') (p q : Person) :
    selfOf p = selfOf q ∧ selfOf p = selfOf krishna :=
  ⟨one _ _ (of_all p) (of_all q), one _ _ (of_all p) bg_15_17_krishna⟩

/-! ## Block 5: knowing the supreme Person (15.19–15.20) -/

/-- 15.19: whoever, undeluded, knows Krishna as the supreme Person is all-knowing, adores him, and so attains him and is released, then or later. Uses
`Ch07.devotee_is_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_15_19 [Ch04.Interp] [Ch07.Textual] [Textual] (p : Person) (t : Time) (u : ¬ Deluded p t)
    (k : KnowsSupremePerson p t) :
    KnowsAll p t ∧ DevotionVocab.Devoted p t ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  have d := bg_15_19_adores p t u k
  ⟨bg_15_19_all p t u k, d, devotee_is_released p t d⟩

/-- **15.19 supports the bridge `Ch07.Interp.interp_bg_7_knowing_krishna_is_knowledge`, and does not discharge it.** Two links are missing, and no verse has them: that knowing
Krishna in truth (7.3) is knowing him as the supreme Person, and that being all-knowing is having the Knowledge of 4.34–39. With both the bridge follows. The condition
"undeluded" costs nothing: by 7.13 the deluded do not know Krishna. -/
theorem knowing_krishna_is_knowledge_if [Ch07.Textual] [Textual] (as_supreme : ∀ p t, KnowsKrishna p t → KnowsSupremePerson p t)
    (all_is_knowledge : ∀ p t, KnowsAll p t → HasKnowledge p t) (p : Person) (t : Time) (k : KnowsKrishna p t) :
    HasKnowledge p t :=
  all_is_knowledge p t (bg_15_19_all p t (fun d => bg_7_13 p t d k) (as_supreme p t k))

/-- What 15.19 gives without the second link: if knowing Krishna in truth is knowing him as the supreme Person, then whoever knows him is all-knowing and has nothing left to
know (7.2), and adores him. Uses `bg_7_2` and `bg_7_13`. -/
theorem knowing_krishna_is_knowing_all_if [Ch07.Textual] [Textual]
    (as_supreme : ∀ p t, KnowsKrishna p t → KnowsSupremePerson p t) (p : Person) (t : Time) (k : KnowsKrishna p t) :
    KnowsAll p t ∧ NothingLeftToKnow p t ∧ DevotionVocab.Devoted p t :=
  have u := fun d => bg_7_13 p t d k
  ⟨bg_15_19_all p t u (as_supreme p t k), bg_7_2 p t k, bg_15_19_adores p t u (as_supreme p t k)⟩

/-- 15.19 against 10.15: "all-knowing" does not mean knowing Krishna as he knows himself. If it did, only Krishna could know Krishna as the supreme Person. Uses
`Ch10.Textual.bg_10_2_alone`. -/
theorem all_knowing_is_not_comprehending [Ch10.Textual] [Textual] (misreading : ∀ p t, KnowsAll p t → Comprehends p t) :
    ¬ ∃ p t, p ≠ krishna ∧ ¬ Deluded p t ∧ KnowsSupremePerson p t :=
  fun ⟨p, t, n, u, k⟩ => n (Ch10.Textual.bg_10_2_alone p t (misreading p t (bg_15_19_all p t u k)))

/-- 15.20 with 3.25: whoever understands this becomes wise and has nothing left to do *for himself*, and just because he is wise, he still ought to do his obligatory work when it
falls to him. Uses `bg_3_25`. Compare `Ch03.steady_still_acts`. -/
theorem bg_15_20 [Ch03.Textual] [Textual] (p : Person) (t : Time) (h : UnderstandsTeaching p t) :
    ∃ t', t ≼ t' ∧ (∀ a, ¬ NeedsToDo p a t') ∧ ∀ a, Obligatory p a → Occasion p a t' → Ought p a t' :=
  let ⟨t', l, w, n⟩ := Textual.bg_15_20 p t h
  ⟨t', l, n, fun a ob oc => bg_3_25 p a t' w ob oc⟩

/-- 15.20 does not excuse Arjuna. Once he has understood this and nothing is left for him to do, he still ought to fight the battle that falls to him. If "nothing left to do"
meant "nothing he ought to do", it could never fall to him. Uses `bg_2_31` and `bg_3_25`. Bridges: `interp_arjuna_kshatriya`,
`interp_bg_3_own_duty_obligatory`. -/
theorem understanding_does_not_excuse_arjuna [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (t : Time)
    (h : UnderstandsTeaching arjuna t) :
    ∃ t', t ≼ t' ∧ (∀ a, ¬ NeedsToDo arjuna a t') ∧ (Occasion arjuna battle t' → Ought arjuna battle t') ∧
      ((∀ a, ¬ NeedsToDo arjuna a t' → ¬ Ought arjuna a t') → ¬ Occasion arjuna battle t') :=
  let ⟨t', l, n, o⟩ := bg_15_20 arjuna t h
  have f := o battle (Ch03.Interp.interp_bg_3_own_duty_obligatory _ _ bg_2_31.1)
  ⟨t', l, n, f, fun misreading oc => misreading battle (n _) (f oc)⟩

/-! ## Verses recorded as data -/

/-- 15.1–3: the peepul tree of the world. -/
def bg_15_1_tree : List (String × String) := [
  ("roots", "above; others spread downward in the human world, and actions follow from them"),
  ("branches", "below, reaching down and up, strengthened by the qualities"), ("leaves", "the Vedas"), ("shoots", "the objects of the senses"),
  ("form, end, beginning, foundation", "not perceived here"), ("what cuts it", "the strong sword of detachment")]

/-- 15.12: whose light is Krishna's. By 15.6 none of them lights his abode. -/
def bg_15_12_lights : List String := ["the sun", "the moon", "fire"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨15, 1, .krishna, "The imperishable peepul tree has its roots above and its branches below, and the Vedas are its leaves"⟩,
  ⟨15, 2, .krishna, "Its branches are strengthened by the qualities, its shoots are the objects, and its roots are followed by actions"⟩,
  ⟨15, 3, .krishna, "Its form, end, beginning and foundation are not perceived here; it is to be cut with the strong sword of detachment"⟩,
  ⟨15, 6, .krishna, "Neither sun nor moon nor fire lights That, My supreme abode, having gone to which they do not return"⟩,
  ⟨15, 12, .krishna, "The light in the sun, in the moon and in fire: know that light to be Mine"⟩,
  ⟨15, 13, .krishna, "Becoming Soma, the sap, I nourish all plants"⟩,
  ⟨15, 14, .krishna, "As the fire in the bodies of creatures, joined with the breaths, I digest the four kinds of food"⟩,
  ⟨15, 15, .krishna, "I alone am to be known through all the Vedas, and I am the maker of the Vedanta"⟩,
  ⟨15, 18, .krishna, "Therefore I am well known in the world and in the Veda as the supreme Person"⟩,
  ⟨15, 20, .krishna, "Thus I have uttered this most secret teaching, O sinless one"⟩]

end Gita.Ch15
