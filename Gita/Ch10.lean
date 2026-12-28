import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05
import Gita.Ch06
import Gita.Ch07
import Gita.Ch08
import Gita.Ch09

/-!
# Chapter 10: Vibhūti Yoga

Built on `Core.lean` and chapters 2 to 9, none of which is changed by it. Like chapter 9 it needs no
interpretive bridge:

* `VibhutiVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_10_<verse>`.
* `recorded` lists the verses kept as data. Most of 10.19–42 is a catalog, `bg_10_21_manifestations`.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Come to", "leads to" and "becomes
imbued with" are read as "then or later", as before.

**Words reused.** "Adore Me" and "worship Me" (10.8, 10.10) are `Devoted`. "Minds fixed on Me" (10.9) is
`MindOnKrishna`. "I am the origin of all … realizing this" (10.8) is `KnowsAsSource`, as in 9.13. "Yoga"
(10.7) is `Disciplined`. "Come to Me" (10.10) is `AttainsKrishna`.

**Three ways of knowing Krishna.** The chapter says that not even gods and sages know him (10.2, 10.14),
that nobody else does (7.26; 10.15 is Arjuna's), and that whoever knows him in a certain way is freed (10.3, 10.7).
One word for all of this is contradictory or empties a verse; see
`knowing_in_truth_is_not_comprehending` and `the_promised_knowing_is_not_comprehending`.

**Flaws in the source.**

* 10.4: *fear* is missing. The Sanskrit has "fear and also fearlessness" (*bhayaṁ cābhayam eva ca*), and
  so do all the other translators. It is restored in `Disposition`.
* 10.23: the data lists eleven names, which are those of all the Rudras. The Sanskrit has one,
  *Śaṅkara*, and so do three of the other four translators. A note seems to have replaced the name.
* 10.25: two clauses have run together, "the ritual of Japa of the immovables, the Himalayas". The
  Sanskrit has: of rituals, Japa; of immovable things, the Himalaya.
* 10.36: "the irresistible *end* of the mighty" is *tejas*, "splendor" or "brilliance". "Excellence" is
  *jaya*, "victory".
* 10.41: "[all living beings]" is a misplaced gloss on *sattvam*, "being", which the data has as "object".
* 10.12 and 10.13 share one translation. Its bracket is the translator's note, and so are those of
  10.21, 10.27 and 10.34.

**Wording that matters.**

* 10.2 and 10.7 both have "majesty", for two Sanskrit words: *prabhava*, "origin" or "power", and
  *vibhūti*, "manifestation".
* 10.12: "the supreme *Light*" is *paraṁ dhāma*. In 8.21 the same words are "My supreme *abode*", and three
  of the other four translators have "abode" or "home" here.
* 10.15: "You *alone* know Yourself" rests on *svayam eva*, "Yourself indeed". Two others agree;
  one has no "alone", and one has "know Yourself alone".
* 10.11: "residing in their hearts" is *ātma-bhāva-stha*, which others read as "in their mental activity
  as its object" or "as their very Self".
* 10.28: "Kandarpa, the Progenitor" is the god of love as the cause of offspring, not a creator.
* 10.6: "the four" are Manus here; two of the other translators have "the ancient four *and* the Manus".
* 10.34: "bestower of prosperity to those destined to be prosperous" is, for two others, "origin of all
  that is to be born".
-/

namespace Gita.Ch10

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded
open Gita.Ch06 hiding Textual Interp recorded
open Gita.Ch07 hiding Textual Interp recorded
open Gita.Ch08 hiding Textual Interp recorded
open Gita.Ch09 hiding Textual recorded

/-! ## Vocabulary -/

/-- The dispositions of beings that spring from Krishna (10.4–5). `fear` is missing from the English in
the data and is restored from the Sanskrit. -/
inductive Disposition
  | intelligence | wisdom | nonDelusion | forgiveness | truth | controlOfOuterOrgans
  | controlOfInnerOrgans | happiness | sorrow | birth | death | fear | fearlessness
  | nonInjury | equanimity | satisfaction | austerity | charity | fame | infamy
  deriving DecidableEq, Repr

class VibhutiVocab [World] where
  /-- Comprehends Krishna as he comprehends himself (10.2, 10.14–15). Distinct from `KnowsKrishna`, which
  7.3 grants to someone; see `knowing_in_truth_is_not_comprehending`.

  **Accepted by the project author.** -/
  Comprehends : Person → Time → Prop
  /-- Knows Krishna as birthless, beginningless and great Lord of the worlds (10.3). Not identified with
  `KnowsKrishna`; see `bg_10_3_if_in_truth`.

  **Accepted by the project author.** -/
  KnowsBirthless : Person → Time → Prop
  /-- The disposition springs from Krishna (10.5). `FromKrishna` says this of entities only. It does not
  mean that his Self hands it out; see `springing_from_krishna_is_not_being_assigned`.

  **Accepted by the project author.** -/
  DispositionFromKrishna : Disposition → Prop
  /-- Knows truly Krishna's majesty, that is his manifestations (*vibhūti*), and his yoga (10.7). Distinct
  from `Comprehends`; see `the_promised_knowing_is_not_comprehending`.

  **Accepted by the project author.** -/
  KnowsMajesty : Person → Time → Prop
  /-- Derives satisfaction and rejoices in speaking of Krishna (10.9). Distinct from `Happy`, the
  happiness of 2.66; see `rejoicing_is_not_2_66`.

  **Accepted by the project author.** -/
  RejoicesInKrishna : Person → Time → Prop
  /-- Has been granted by Krishna the wisdom that leads to him (*buddhi-yoga*, 10.10). What this wisdom is,
  is not said: it is linked neither to `HasKnowledge` nor to the `Yoga` of 2.48–51, although 2.49 has the
  same Sanskrit word.

  **Accepted by the project author.** -/
  GivenWisdom : Person → Time → Prop
  /-- Krishna has lit the lamp of knowledge in the person (10.11). Not identified with `HasKnowledge`; see
  `bg_10_11_if_knowledge`.

  **Accepted by the project author.** -/
  Illumined : Person → Time → Prop
  /-- Is endowed with majesty, prosperous or energetic (10.41). -/
  Majestic : Entity → Prop
  /-- Has a part of Krishna's power as its source (10.41). -/
  FromPartOfPower : Entity → Prop
  /-- Is sustained by Krishna with a part of himself (10.42). What "a part" means is not said; it does not
  mean a piece of his Self, see `a_part_is_not_a_piece_of_the_self`.

  **Accepted by the project author.** -/
  SustainedByPart : Entity → Prop

export VibhutiVocab (Comprehends KnowsBirthless DispositionFromKrishna KnowsMajesty RejoicesInKrishna
  GivenWisdom Illumined Majestic FromPartOfPower SustainedByPart)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab]

/-- 10.10: "ever devoted": devoted now and from now on.

**Accepted by the project author.** -/
def EverDevoted (p : Person) (t : Time) : Prop := ∀ t', t ≼ t' → DevotionVocab.Devoted p t'

/-! ## Textual premises -/

class Textual : Prop where
  -- Knowing Krishna
  /-- 10.3: whoever knows Me as birthless, beginningless and Lord of the worlds is undeluded.

  **Accepted by the project author.** -/
  bg_10_3 : ∀ p t, KnowsBirthless p t → ¬ Deluded p t
  /-- 10.3: and he is freed from *all* sins. Read as: he carries none any more. (That he incurs none is proved in
  `bg_10_3`.) Added when 2.50, 3.13 and 18.66 received a word for past sins.

  **Accepted by the project author.** -/
  bg_10_3_sins : ∀ p t, KnowsBirthless p t → ¬ BearsSin p t
  /-- 10.4–5: these dispositions of beings spring from Me alone.

  **Accepted by the project author.** -/
  bg_10_5 : ∀ d, DispositionFromKrishna d
  /-- 10.7: whoever truly knows this majesty and yoga of Mine becomes imbued with unwavering yoga. "Becomes"
  is read as "then or later", and "unwavering" as: from then on for good.

  **Accepted by the project author.** -/
  bg_10_7 : ∀ p t, KnowsMajesty p t → ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → Disciplined p u
  /-- 10.2, with 7.26: nobody but Krishna comprehends him. "Neither the gods nor the great sages know" his origin, and
  "no one knows Me". Both are Krishna's words. They say "know"; that this is comprehending, and not the
  knowing of 7.3, and that Krishna himself is excepted, is our reading.

  An earlier version took this from 10.15, "You alone know Yourself". But Arjuna says that, and his words tell us only
  about Arjuna (decision 200).

  **Accepted by the project author.** -/
  bg_10_2_alone : ∀ p t, Comprehends p t → p = krishna
  -- The wise who adore him
  /-- 10.8: realizing that I am the origin of all, the wise adore Me. "The wise" is read as describing
  those who realize this, not as a further condition.

  **Accepted by the project author.** -/
  bg_10_8 : ∀ p t, KnowsAsSource p t → DevotionVocab.Devoted p t
  /-- 10.9: their minds are fixed on Me, and they derive satisfaction and rejoice. That they dedicate their
  lives and enlighten one another is not encoded.

  **Accepted by the project author.** -/
  bg_10_9 : ∀ p t, KnowsAsSource p t → MindOnKrishna p t ∧ RejoicesInKrishna p t
  /-- 10.10: to those who are ever devoted and worship Me with love, I grant wisdom.

  **Accepted by the project author.** -/
  bg_10_10_given : ∀ p t, EverDevoted p t → ∃ t', t ≼ t' ∧ GivenWisdom p t'
  /-- 10.10: and it leads them to Me. -/
  bg_10_10_leads : ∀ p t, GivenWisdom p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  /-- 10.11: out of compassion for them I light the lamp of knowledge. "Them" are those of 10.10.
  ("Residing in their hearts" is `KrishnaIn`, which 9.29 gives.)

  **Accepted by the project author.** -/
  bg_10_11_lamp : ∀ p t, EverDevoted p t → ∃ t', t ≼ t' ∧ Illumined p t'
  /-- 10.11: and with it destroy the darkness born of ignorance. "Destroy" is read as: for good.

  **Accepted by the project author.** -/
  bg_10_11_darkness : ∀ p t, Illumined p t → ∀ t', t ≼ t' → ¬ Ignorant p t'
  -- The world and a part of him
  /-- 10.41: whatever is endowed with majesty, prosperous or energetic has a part of My power as its
  source.

  **Accepted by the project author.** -/
  bg_10_41 : ∀ e, Majestic e → FromPartOfPower e
  /-- 10.42: I remain sustaining this whole creation with a part of Myself. "This whole creation" is read
  as whatever is ever manifest, as "the universe" in 7.6.

  **Accepted by the project author.** -/
  bg_10_42 : ∀ e t, ManifestAt e t → SustainedByPart e

open Ch02.Textual Ch03.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch09.Textual Textual

/-! ## Block 1: who knows Krishna (10.2–3, 10.7, 10.12–15) -/

/-- 10.2, 10.14–15: nobody but Krishna comprehends him, be it a god, a sage or a demon, and whatever body such
a one has springs from Krishna. The verse gives the second as the reason for the first ("for I am the
source of them all"). That inference is not analyzed; each half is proved separately. Uses `bg_2_28`
and `bg_7_6_origin`. -/
theorem bg_10_2 [Ch02.Textual] [Ch07.Textual] [Textual] (p : Person) (t : Time) (n : p ≠ krishna) :
    ¬ Comprehends p t ∧ ∀ b, Wears p b t → FromKrishna (.body b) :=
  ⟨fun c => n (bg_10_2_alone p t c), fun b _ =>
    let ⟨_, u, _, _, _, _, m, _⟩ := bg_2_28 b
    (bg_7_6_origin _ u m).1⟩

/-- 10.2 and 7.26 against 7.3: "no one knows Me" cannot use the knowing of 7.3, "one perchance knows Me in
truth". That one is not Krishna. Uses `bg_7_3`. -/
theorem knowing_in_truth_is_not_comprehending [Ch07.Textual] [Textual] :
    ¬ ∀ p t, KnowsKrishna p t → Comprehends p t :=
  fun misreading => let ⟨p, t, n, k⟩ := bg_7_3
  n (bg_10_2_alone p t (misreading p t k))

/-- 10.3 and 10.7 against 10.2 and 7.26. If the knowing that frees from sin, or the knowing that brings yoga, were
the one that Krishna alone has, only he could have either, and both promises would be empty. But 10.3 is
about "mortals". 10.2 and 10.7 both say "majesty" in English; the Sanskrit has two words. -/
theorem the_promised_knowing_is_not_comprehending [Textual]
    (misreading : ∀ p t, KnowsBirthless p t ∨ KnowsMajesty p t → Comprehends p t) :
    ¬ ∃ p t, p ≠ krishna ∧ (KnowsBirthless p t ∨ KnowsMajesty p t) :=
  fun ⟨p, t, n, k⟩ => n (bg_10_2_alone p t (misreading p t k))

/-- 10.3: whoever knows Krishna as birthless is freed from all sins, at once. That he is
undeluded and carries no sin are premises. By 3.39–40 desire deludes, so such a person desires nothing, and by 3.37 without desire there is
no new sin. It holds as long as he knows this; that it lasts is not claimed, nor that he is released. Uses
`bg_3_39`, `bg_3_40` and `Ch03.no_desire_no_sin`. -/
theorem bg_10_3 [Ch03.Textual] [Textual] (p : Person) (t : Time) (k : KnowsBirthless p t) :
    ¬ Deluded p t ∧ (∀ o, ¬ Desires p o t) ∧ FreeOfSin p t :=
  have d := Textual.bg_10_3 p t k
  have n : ∀ o, ¬ Desires p o t := fun o h => d (bg_3_40 p t (bg_3_39 p o t h))
  ⟨d, n, bg_10_3_sins p t k, no_desire_no_sin p t n⟩

/-- What a stronger reading of 10.3 would give. If knowing Krishna as birthless were knowing him in truth
(7.3), such a person would have Knowledge, would never be deluded, desire or sin again, and would attain
Krishna; and the verse would need no premise. It is not one, because the verse does not say "in truth", as
7.3 and 10.7 do, and because Arjuna, who has just called Krishna birthless (10.12), still asks "how shall I
know You?" (10.17). Uses `bg_4_35_undeluded`, `bg_7_19` and `Ch04.knowledge_ends_desire`.
Bridge: `interp_bg_7_knowing_krishna_is_knowledge`. -/
theorem bg_10_3_if_in_truth [Ch03.Textual] [Ch04.Textual] [Ch07.Textual] [Ch07.Interp]
    (stronger : ∀ p t, KnowsBirthless p t → KnowsKrishna p t) (p : Person) (t : Time)
    (k : KnowsBirthless p t) :
    (∀ t', t ≼ t' → ¬ Deluded p t' ∧ (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t') ∧
      ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  have h := Ch07.Interp.interp_bg_7_knowing_krishna_is_knowledge p t (stronger p t k)
  let ⟨u, l, a, _⟩ := bg_7_19 p t h
  ⟨fun t' l => ⟨Ch04.Textual.bg_4_35_undeluded p t h t' l, knowledge_ends_desire p t h t' l⟩, u, l, a⟩

/-- 10.7: whoever truly knows Krishna's majesty and yoga comes, then or later, to a yoga that lasts, and
with it to freedom from desire and to release. Uses `Ch06.yogi_is_released`. Bridges:
`interp_disciplined_is_yoga`, `interp_action_bondage_is_rebirth`, `interp_bg_6_seeking_is_expecting`. -/
theorem bg_10_7 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person)
    (t : Time) (k : KnowsMajesty p t) :
    ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → Disciplined p u ∧ (∀ o, ¬ Desires p o u) ∧ Released p u :=
  let ⟨t', l, h⟩ := Textual.bg_10_7 p t k
  ⟨t', l, fun u lu => have y := yogi_is_released p u (h u lu)
    ⟨h u lu, y.1, y.2.2.2.1⟩⟩

/-- What "at once" would mean in 10.7. If knowing the majesty *is* having yoga, then whoever knows it
desires nothing and is released already. The verse says "becomes imbued", so this is not a premise.
Uses `Ch06.yogi_is_released`. Bridges: as in `bg_10_7`. -/
theorem bg_10_7_if_at_once [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp]
    (stronger : ∀ p t, KnowsMajesty p t → Disciplined p t) (p : Person) (t : Time)
    (k : KnowsMajesty p t) : (∀ o, ¬ Desires p o t) ∧ Released p t :=
  have y := yogi_is_released p t (stronger p t k)
  ⟨y.1, y.2.2.2.1⟩

/-- 10.12–13: "eternal", "Birthless", "Omnipresent". Said of Krishna's Self, these are 2.12, 7.25 and 2.24.
The other titles are in `bg_10_12_titles`. Uses `bg_2_24_omnipresent` and `Ch04.bg_4_6`. -/
theorem bg_10_12 [Ch02.Textual] [Ch04.Textual] :
    Eternal (.atman (selfOf krishna)) ∧ ¬ ComesToBe (.atman (selfOf krishna)) ∧
      Omnipresent (selfOf krishna) :=
  ⟨bg_4_6.1, bg_4_6.2.1, bg_2_24_omnipresent _⟩

/-! ## Block 2: what springs from him (10.4–5, 10.20, 10.39, 10.41–42) -/

/-- 10.5, "from Me *alone*", with 2.14: happiness and sorrow are produced by the contacts of the organs with
objects, and yet spring from Krishna alone. The contacts are no rival source, because they spring from
him too. Uses `bg_2_14_produce`, `bg_2_14_transient` and `bg_7_6_origin`. -/
theorem bg_10_5 [Ch02.Textual] [Ch07.Textual] [Textual] :
    (∃ c, Produces c .happiness ∧ FromKrishna (.contact c) ∧ DispositionFromKrishna .happiness) ∧
      ∃ c, Produces c .sorrow ∧ FromKrishna (.contact c) ∧ DispositionFromKrishna .sorrow :=
  have h (f : Feeling) : ∃ c, Produces c f ∧ FromKrishna (.contact c) :=
    let ⟨c, x⟩ := bg_2_14_produce f
    let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_14_transient c
    ⟨c, x, (bg_7_6_origin _ t m).1⟩
  let ⟨c, x, y⟩ := h .happiness
  let ⟨d, z, w⟩ := h .sorrow
  ⟨⟨c, x, y, Textual.bg_10_5 _⟩, d, z, w, Textual.bg_10_5 _⟩

/-- 10.5 against 5.14–15: sorrow and infamy spring from Krishna, but his Self does not hand them out as the
results of anyone's deeds, since the Self creates no link with results. It is the distinction of
`Ch07.dispensing_is_not_creating`. Uses `bg_5_14`. -/
theorem springing_from_krishna_is_not_being_assigned [Ch05.Textual] [Textual] :
    ¬ ∀ d, DispositionFromKrishna d → ∃ p, CreatesFor (selfOf krishna) .results p :=
  fun misreading => let ⟨p, h⟩ := misreading .sorrow (Textual.bg_10_5 _)
  bg_5_14 _ _ p h

/-- 10.20: Krishna's Self is present throughout every being, and he is its beginning, middle and end. No new
premise is needed: these are 2.24, 7.6 and, for the middle, "sustainer" in 9.5. **"I am the Self" of all
beings is left out**; see `bg_10_20_one_self`. Uses `bg_2_24_omnipresent`, `bg_2_28`, `bg_7_6_origin` and
`bg_9_5_sustain`. -/
theorem bg_10_20 [Ch02.Textual] [Ch07.Textual] [Ch09.Textual] (b : Body) :
    Pervades (selfOf krishna) (.body b) ∧ FromKrishna (.body b) ∧ SustainedByKrishna (.body b) ∧
      EndsInKrishna (.body b) :=
  let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_28 b
  have o := bg_7_6_origin _ t m
  ⟨bg_2_24_omnipresent _ _, o.1, bg_9_5_sustain b, o.2⟩

/-- What one reading of 10.20 would decide. "I am the Self residing in the hearts of all beings", *if* "the
Self" in the heart is each one's own Self, says that everyone's Self is Krishna's, and that is the same as
there being one Self. It is the plainest reading, and the most direct statement of one Self so far, but not
the only one: the words can also mean that Krishna dwells within each self as its inner Self. The project
leaves the question open until chapter 13, so it is not a premise. Compare `Ch05.bg_5_7_one_self` and
`Ch09.bg_9_22_one_self`. No premise is used.

**Leaving it open is accepted by the project author.** -/
theorem bg_10_20_one_self :
    (∀ p, selfOf p = selfOf krishna) ↔ ∀ p q : Person, selfOf p = selfOf q :=
  ⟨fun h p q => (h p).trans (h q).symm, fun h p => h p krishna⟩

/-- 10.39: nothing exists without Krishna. "Exist" is read as being manifest: whatever ever appears springs
from him, is in him, is sustained by him and ends in him. In the sense of 2.16 a body has no being to
lose, and nothing begins to be; see `Ch07.origin_is_not_beginning`. By 9.5 beings still do not "dwell" in
him. "Can" is not encoded, since the logic has no modality. Uses `bg_7_6_origin` and `bg_7_7_strung`. -/
theorem bg_10_39 [Ch07.Textual] [Textual] :
    ¬ ∃ e t, ManifestAt e t ∧
      (¬ FromKrishna e ∨ ¬ InKrishna e ∨ ¬ SustainedByPart e ∨ ¬ EndsInKrishna e) :=
  fun ⟨e, t, m, h⟩ => have o := bg_7_6_origin e t m
  h.elim (· o.1) (·.elim (· (bg_7_7_strung e)) (·.elim (· (Textual.bg_10_42 e t m)) (· o.2)))

/-- 10.41 with 10.42: what is glorious has a part of Krishna's power as its source, and is sustained by a part
of him like everything else that ever appears. So the glorious things are where he shows most, not the
only ones that depend on him. -/
theorem bg_10_41 [Textual] (e : Entity) (t : Time) (m : ManifestAt e t) :
    SustainedByPart e ∧ (Majestic e → FromPartOfPower e) :=
  ⟨Textual.bg_10_42 e t m, Textual.bg_10_41 e⟩

/-- 10.42 against 2.24: "with a part of Myself" cannot mean that his Self is only partly there, because every
Self pervades everything, and some things do appear. Uses `bg_2_24_omnipresent` and
`Ch07.something_is_manifest`. -/
theorem a_part_is_not_a_piece_of_the_self [Ch02.Textual] [Textual] :
    ¬ ∀ e, SustainedByPart e → ¬ Pervades (selfOf krishna) e :=
  fun misreading => let ⟨e, t, m⟩ := something_is_manifest
  misreading e (Textual.bg_10_42 e t m) (bg_2_24_omnipresent _ e)

/-- 10.42 with 9.4–5: he sustains the whole creation with a part of himself, his Self pervades it, and he is
not contained in it. Uses `bg_2_24_omnipresent`, `bg_2_28`, `bg_9_4` and `bg_9_5_sustain`. -/
theorem bg_10_42 [Ch02.Textual] [Ch09.Textual] [Textual] (b : Body) :
    SustainedByPart (.body b) ∧ SustainedByKrishna (.body b) ∧ Pervades (selfOf krishna) (.body b) ∧
      ¬ ContainsKrishna (.body b) :=
  let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_28 b
  ⟨Textual.bg_10_42 _ t m, bg_9_5_sustain b, bg_2_24_omnipresent _ _, Ch09.Textual.bg_9_4 b⟩

/-! ## Block 3: the wise who adore him, and what he gives them (10.8–10.11) -/

/-- 10.8 with 7.23: whoever realizes that Krishna is the origin of all adores him, with a mind fixed on him,
exists in him, and in the end attains him and is released. Uses `bg_9_29_mutual` and
`Ch07.devotee_is_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_10_8 [Ch04.Interp] [Ch07.Textual] [Ch09.Textual] [Textual] (p : Person) (t : Time)
    (k : KnowsAsSource p t) :
    DevotionVocab.Devoted p t ∧ MindOnKrishna p t ∧ AbidesInKrishna p t ∧
      ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  have d := Textual.bg_10_8 p t k
  ⟨d, (bg_10_9 p t k).1, (bg_9_29_mutual p t d).1, devotee_is_released p t d⟩

/-- 10.9 against 10.11: the joy of these devotees is not yet the happiness of 2.66. If it were, all of them
would already have yoga and be released, and would be free of ignorance; there would be no darkness left
for Krishna to destroy. This is not a contradiction; it empties 10.11. Uses `Ch02.bg_2_66`,
`bg_5_15_covered`, `bg_3_40`, `Ch05.delusion_binds` and `Ch06.yogi_is_released`. Bridges: `interp_bg_3_clinging_binds`, and as in
`bg_10_7`. -/
theorem rejoicing_is_not_2_66 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch05.Textual]
    [Ch06.Textual] [Ch06.Interp] [Textual]
    (misreading : ∀ p t, RejoicesInKrishna p t → Happy p t) (p : Person) (t : Time)
    (k : KnowsAsSource p t) : Released p t ∧ ¬ Ignorant p t :=
  have ⟨_, _, _, r, _⟩ :=
    yogi_is_released p t (bg_2_66 p t (misreading p t (bg_10_9 p t k).2)).2.2
  ⟨r, fun i => (delusion_binds p t (bg_3_40 p t (bg_5_15_covered p t i))).2 r⟩

/-- 10.10: the ever devoted are given wisdom, and through it attain Krishna and are released. That they attain
him was already known from 7.23. New is that the wisdom comes from him, and comes first.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_10_10 [Ch04.Interp] [Textual] (p : Person) (t : Time) (d : EverDevoted p t) :
    ∃ t', t ≼ t' ∧ GivenWisdom p t' ∧ ∃ u, t' ≼ u ∧ AttainsKrishna p u ∧ Released p u :=
  let ⟨t', l, g⟩ := bg_10_10_given p t d
  let ⟨u, lu, a⟩ := bg_10_10_leads p t' g
  ⟨t', l, g, u, lu, a, Ch04.Interp.interp_bg_4_attaining_releases p u a⟩

/-- 10.11: Krishna is in the hearts of the ever devoted all along, and at some time lights the lamp there, from
when on they are never in ignorance again. Uses `bg_9_29_mutual`. -/
theorem bg_10_11 [Ch09.Textual] [Textual] (p : Person) (t : Time) (d : EverDevoted p t) :
    (∀ t', t ≼ t' → KrishnaIn p t') ∧
      ∃ t', t ≼ t' ∧ Illumined p t' ∧ ∀ u, t' ≼ u → ¬ Ignorant p u :=
  let ⟨t', l, i⟩ := bg_10_11_lamp p t d
  ⟨fun u lu => (bg_9_29_mutual p u (d u lu)).2, t', l, i, bg_10_11_darkness p t' i⟩

/-- What joining two words in 10.11 would do. If the lamp of knowledge is the Knowledge of 4.34–39, then every
ever-devoted person comes to have Knowledge, and is released at that very moment: devotion then leads to
release *by way of Knowledge*. That is one school's answer to a disputed question, so it is not a premise.
Uses `Ch07.knower_is_released`. Bridges: as in `bg_10_7`. -/
theorem bg_10_11_if_knowledge [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp]
    [Ch07.Textual] [Textual] (stronger : ∀ p t, Illumined p t → HasKnowledge p t) (p : Person)
    (t : Time) (d : EverDevoted p t) :
    ∃ t', t ≼ t' ∧ HasKnowledge p t' ∧ Released p t' :=
  let ⟨t', l, i⟩ := bg_10_11_lamp p t d
  have k := stronger p t' i
  ⟨t', l, k, knower_is_released p t' (d t' l) k⟩

/-- 10.11, "for them *alone*", against 9.29, "I am impartial": giving wisdom to the devoted is not
partiality. If it were, nobody could ever stay devoted. Uses `bg_9_29_impartial`. -/
theorem grace_is_not_partiality [Ch09.Textual] [Textual]
    (misreading : ∀ p t, GivenWisdom p t → Favored p t) : ¬ ∃ p t, EverDevoted p t :=
  fun ⟨p, t, d⟩ => let ⟨t', _, g⟩ := bg_10_10_given p t d
  (bg_9_29_impartial p t').2 (misreading p t' g)

/-! ## Block 4: the catalog (10.19–10.38) -/

/-- 10.37, "of the Pandavas, I am Arjuna". The catalog is data, but this shows what its "I am" cannot mean. In
whatever sense `IAm` Krishna is the persons he names, Arjuna among them, that sense is not being the same
person: by 4.5 one of the two knows the past lives and the other does not. Whether their Selves are one is
a separate question. Uses `Ch04.krishna_is_not_arjuna`. -/
theorem i_am_is_not_identity [Ch04.Textual] (IAm : Person → Prop) (named : IAm arjuna) :
    ¬ ∀ p, IAm p → p = krishna :=
  fun misreading => krishna_is_not_arjuna (misreading _ named).symm

/-! ## Verses recorded as data -/

/-- 10.6: those born from Krishna's mind, from whom the creatures of the world have descended. -/
def bg_10_6_progenitors : List String := ["the seven great sages", "the four Manus of ancient days"]

/-- 10.12–15: the titles Arjuna gives Krishna. -/
def bg_10_12_titles : List String := [
  "the supreme Brahman", "the supreme Light (dhāma, also 'abode')", "the supreme Sanctifier",
  "the eternal divine Person", "the Primal God", "the Birthless", "the Omnipresent",
  "the Supreme Person", "Creator of beings", "Lord of beings", "God of gods", "Lord of the worlds"]

/-- 10.13: those who call him so. -/
def bg_10_13_witnesses : List String := ["all the sages", "Narada", "Asita", "Devala", "Vyasa"]

/-- 10.21–38: what Krishna says he is, and among what. It continues `Ch07.bg_7_8_manifestations` and
`Ch09.bg_9_16_manifestations`. "–" means that no group is named. 10.23, 10.25 and 10.36 follow the Sanskrit
where the English of the data is corrupted. "I am the Self" (10.20) is not listed here; see
`bg_10_20_one_self`. -/
def bg_10_21_manifestations : List (String × String) := [
  ("Vishnu", "the Adityas"), ("the radiant sun", "the luminaries"), ("Marici", "the Maruts"),
  ("the moon", "the stars"),
  ("the Sama-Veda", "the Vedas"), ("Indra", "the gods"), ("the mind", "the organs"),
  ("the intelligence", "creatures"),
  ("Shankara", "the Rudras"), ("Kubera", "the Yaksas and goblins"), ("Fire", "the Vasus"),
  ("Meru", "the mountains"),
  ("Brhaspati", "the priests of kings"), ("Skanda", "the commanders of armies"),
  ("the sea", "large expanses of water"),
  ("Bhrgu", "the great sages"), ("the single syllable Om", "words"), ("Japa", "rituals"),
  ("the Himalaya", "the immovables"),
  ("the Ashvattha", "the trees"), ("Narada", "the divine sages"), ("Citraratha", "the Gandharvas"),
  ("Kapila", "the perfected ones"),
  ("Uccaihsravas", "horses"), ("Airavata", "lordly elephants"), ("the king", "men"),
  ("the thunderbolt", "weapons"), ("Kamadhenu", "cows"), ("Kandarpa, the progenitor", "–"),
  ("Vasuki", "serpents"),
  ("Ananta", "snakes"), ("Varuna", "the gods of the waters"), ("Aryama", "the manes"),
  ("Yama", "the maintainers of law and order"),
  ("Prahlada", "the demons"), ("Time", "the reckoners of time"), ("the lion", "animals"),
  ("Garuda", "birds"),
  ("the air", "the purifiers"), ("Rama", "the wielders of weapons"), ("the shark", "fishes"),
  ("Ganga", "rivers"),
  ("the beginning, the middle and the end", "creations"), ("the knowledge of the Self", "knowledge"),
  ("vada", "those who debate"),
  ("the letter A", "letters"), ("the Dvandva", "compound words"), ("infinite time", "–"),
  ("the Dispenser with faces everywhere", "–"),
  ("Death, the destroyer of all", "–"), ("the bestower of prosperity", "those destined to it"),
  ("fame, beauty, speech, memory, intelligence, fortitude and forbearance", "the feminine"),
  ("the Brhat-sama", "the Sama-mantras"), ("Gayatri", "the meters"), ("Marga-sirsa", "the months"),
  ("spring", "the seasons"),
  ("gambling", "the fraudulent"), ("the splendor", "the splendid"), ("victory", "–"), ("effort", "–"),
  ("the sattva quality", "those possessed of sattva"),
  ("Vasudeva", "the Vrsnis"), ("Arjuna", "the Pandavas"), ("Vyasa", "the wise"),
  ("Usanas", "the omniscient"),
  ("the rod", "the punishers"), ("righteous policy", "those who desire to conquer"),
  ("silence", "things secret"), ("the knowledge", "the wise")]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨10, 1, .krishna, "Listen once more to my supreme utterance, spoken for your welfare."⟩,
  ⟨10, 6, .krishna, "The seven sages and four Manus, ancestors of all, were born from his mind."⟩,
  ⟨10, 16, .arjuna, "Speak in full of the manifestations by which you pervade these worlds."⟩,
  ⟨10, 17, .arjuna, "How shall I know you by meditating, and through what objects?"⟩,
  ⟨10, 18, .arjuna, "Tell me again of your yoga and manifestations; I am not satiated."⟩,
  ⟨10, 19, .krishna, "He will name his glories by importance, for there is no end to them."⟩,
  ⟨10, 21, .krishna, "He is Vishnu, the sun, Marici and the moon."⟩,
  ⟨10, 22, .krishna, "He is the Sama-Veda, Indra, the mind and the intelligence in creatures."⟩,
  ⟨10, 23, .krishna, "He is Shankara, Kubera, Fire and Meru."⟩,
  ⟨10, 24, .krishna, "He is Brhaspati, Skanda and the sea."⟩,
  ⟨10, 25, .krishna, "He is Bhrgu, Om, the ritual of Japa and the Himalaya."⟩,
  ⟨10, 26, .krishna, "He is the Ashvattha, Narada, Citraratha and Kapila."⟩,
  ⟨10, 27, .krishna, "He is Uccaihsravas, Airavata and the king among men."⟩,
  ⟨10, 28, .krishna, "He is the thunderbolt, Kamadhenu, Kandarpa and Vasuki."⟩,
  ⟨10, 29, .krishna, "He is Ananta, Varuna, Aryama and Yama."⟩,
  ⟨10, 30, .krishna, "He is Prahlada, Time, the lion and Garuda."⟩,
  ⟨10, 31, .krishna, "He is the air, Rama, the shark and Ganga."⟩,
  ⟨10, 32, .krishna, "He is beginning, middle and end of creations, and knowledge of the Self."⟩,
  ⟨10, 33, .krishna, "He is the letter A, the Dvandva, infinite time and the Dispenser."⟩,
  ⟨10, 34, .krishna, "He is Death, the bestower of prosperity, and fame, speech and memory."⟩,
  ⟨10, 35, .krishna, "He is the Brhat-sama, Gayatri, Marga-sirsa and spring."⟩,
  ⟨10, 36, .krishna, "He is gambling, splendor, victory, effort and the sattva quality."⟩,
  ⟨10, 37, .krishna, "He is Vasudeva, Arjuna, Vyasa and Usanas."⟩,
  ⟨10, 38, .krishna, "He is the rod, righteous policy, silence and the knowledge of the wise."⟩,
  ⟨10, 40, .krishna, "His manifestations have no limit; these were only illustrations."⟩]

end Gita.Ch10
