import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05
import Gita.Ch06
import Gita.Ch07
import Gita.Ch08

/-!
# Chapter 9: Rāja-Vidyā-Rāja-Guhya Yoga

Built on `Core.lean` and chapters 2 to 8, none of which is changed by it. The layout is the same as
before, except that this chapter needs no interpretive bridge of its own:

* `ImmanenceVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_9_<verse>`.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Attains", "come to" and "reach"
are read as "then or later", as before.

**Words reused.** "Adore Me" and "worship Me with devotion" (9.13–14, 9.29–31, 9.34) are `Devoted`.
"Single-minded" (*ananya*, 9.13, 9.22, 9.30) is `SoleDevotion`, as "one-pointed" in 7.17. "Taking
shelter under Me" (9.32) is `TakesRefuge`. "The highest Goal" (9.32) is `AtHighestGoal`. "Exist in Me"
(9.29) is `AbidesInKrishna`, as in 6.31, where it was already said of a person who adores Krishna.

**Two verses say "worship Me" of people who are not his devotees.** 9.20 says it of those who want
heaven, and 9.23 of those who worship other deities "following the wrong method". Neither is `Devoted`;
see `worship_by_the_wrong_method_is_not_devotion`. The worshippers of 9.15 are.

**Flaws in the source.** No line is missing.

* 9.3: "disregarding this Dharma" is *aśraddadhānāḥ*, "without *faith* in it". The other translators
  have "faith".
* 9.15: the English is scrambled. The Sanskrit names worship as one (*ekatvena*), as distinct
  (*pṛthaktvena*) and as the manifold one facing everywhere. "In many ways" loses "as distinct".
* 9.22: "becoming non-different from Me" is *ananyāḥ*. The other translators have "thinking of no one
  else", and this translator himself has "single-minded" for *ananya* in 9.13 and 9.30.
* 9.25: "the Beings" are *bhūta*, spirits, and not the "beings" of 9.4–8.
* 9.32: the bracketed text is the translator's note, not the verse. "Sin-women" runs two words together.
* 9.33: "devoted, wise sages" is *rājarṣi*, "royal sages".
* 9.34: "who am thus the Self" takes *ātmānam* with "Me". Three of the other four translators take it
  as one's own self or mind, which is to be concentrated.
-/

namespace Gita.Ch09

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded
open Gita.Ch06 hiding Textual Interp recorded
open Gita.Ch07 hiding Textual Interp recorded
open Gita.Ch08 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- The ways of worship by the sacrifice of knowledge (9.15): as one, as distinct, as manifold. -/
inductive Way | oneness | distinct | manifold
  deriving DecidableEq, Repr

/-- Those besides the gods whom some people worship (9.25). `spirits` are "the Beings" (*bhūta*). -/
inductive Lesser | manes | spirits
  deriving DecidableEq, Repr

/-- What may be offered (9.26). -/
inductive Gift | leaf | flower | fruit | water
  deriving DecidableEq, Repr

class ImmanenceVocab [World] where
  /-- Is without faith in this Dharma (9.3). Kept apart from `¬ Faithful`, since 9.23 speaks of people
  who have faith, but in other deities.

  **Accepted by the project author.** -/
  DisregardsDharma : Person → Time → Prop
  /-- Dwells in Krishna in the sense that 9.5 denies. Distinct from `InKrishna`; see
  `being_in_krishna_is_not_dwelling_there`.

  **Accepted by the project author.** -/
  DwellsInKrishna : Entity → Prop
  /-- Krishna is its sustainer (9.5). -/
  SustainedByKrishna : Entity → Prop
  /-- Has gone back to Krishna's Prakrti (9.7). -/
  InPrakriti : Entity → Time → Prop
  /-- Krishna's act of projecting the beings forth (9.7–8).

  **Accepted by the project author.** -/
  projection : Act
  /-- Disregards Krishna, who has taken a human form (9.11). -/
  DisregardsKrishna : Person → Time → Prop
  /-- Is one of the noble ones (*mahātman*), possessed of divine nature (9.13). -/
  Noble : Person → Time → Prop
  /-- Knows Krishna to be the immutable source of all (9.13). Not identified with `KnowsKrishna`. -/
  KnowsAsSource : Person → Time → Prop
  /-- Worships through the sacrifice of knowledge, in that way (9.15). -/
  WorshipsAs : Person → Way → Time → Prop
  /-- Krishna secures what the person lacks and preserves what the person has (9.22). -/
  CaredFor : Person → Time → Prop
  /-- Worships Krishna, but by the wrong method (9.23). Distinct from `Devoted`; see
  `worship_by_the_wrong_method_is_not_devotion`.

  **Accepted by the project author.** -/
  WorshipsWrongly : Person → Time → Prop
  /-- Worships the manes or the spirits (9.25). For the gods this is `ResortsToOthers`. -/
  WorshipsLesser : Person → Lesser → Time → Prop
  /-- Has gone to them (9.25). For the gods this is `WithGods`. -/
  WithLesser : Person → Lesser → Time → Prop
  /-- Offers that gift to Krishna (9.26). -/
  Offers : Person → Gift → Time → Prop
  /-- Krishna accepts it (9.26). -/
  AcceptsGift : Person → Gift → Time → Prop
  /-- Is detestable to Krishna (9.29). -/
  Detested : Person → Time → Prop
  /-- Is dear to Krishna by partiality (9.29). Distinct from `DearToKrishna` (7.17); see
  `none_dear_is_not_7_17`.

  **Accepted by the project author.** -/
  Favored : Person → Time → Prop
  /-- Krishna exists in the person (9.29). Distinct from `ContainsKrishna`; see
  `existing_in_devotees_is_not_containment`.

  **Accepted by the project author.** -/
  KrishnaIn : Person → Time → Prop
  /-- Is of very bad conduct (9.30). Distinct from `EvilDoer` (7.15) and from lacking `VirtuousDeeds`;
  see `bad_conduct_is_not_lack_of_virtuous_deeds`.

  **Accepted by the project author.** -/
  BadConduct : Person → Time → Prop
  /-- Is to be considered good, having rightly resolved (9.30). -/
  HeldGood : Person → Time → Prop
  /-- Is possessed of a virtuous mind (9.31). -/
  VirtuousMind : Person → Time → Prop

export ImmanenceVocab (DisregardsDharma DwellsInKrishna SustainedByKrishna InPrakriti projection
  DisregardsKrishna Noble KnowsAsSource WorshipsAs CaredFor WorshipsWrongly WorshipsLesser WithLesser
  Offers AcceptsGift Detested Favored KrishnaIn BadConduct HeldGood VirtuousMind)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab]

/-- 9.27: offers to Krishna whatever one does. "Offer to Me" reuses `ForGod`, which 3.30 already uses
for "dedicating all actions to Me". -/
def OffersAll (p : Person) (t : Time) : Prop := ∀ a, Performs p a t → ForGod p a t

/-! ## Textual premises -/

class Textual : Prop where
  -- The world and Krishna
  /-- 9.3: those without faith in this Dharma go round on the path of transmigration. Read at life's
  end, like 2.22 and 6.41. "Without reaching Me" is proved in `bg_9_3`.

  **Accepted by the project author.** -/
  bg_9_3 : ∀ p t, AtLifesEnd p t → DisregardsDharma p t → Returns p t
  /-- 9.4: "I am not contained within them." "Beings" (*bhūtāni*) are read as bodies, as in 2.28 and
  7.6. (That all is pervaded by him and exists in him is proved in `bg_9_4`.) -/
  bg_9_4 : ∀ b, ¬ ContainsKrishna (.body b)
  /-- 9.5: "Neither do the beings dwell in Me."

  **Accepted by the project author.** -/
  bg_9_5_dwell : ∀ b, ¬ DwellsInKrishna (.body b)
  /-- 9.5: "I am the sustainer of beings." (Originator is 7.6.) -/
  bg_9_5_sustain : ∀ b, SustainedByKrishna (.body b)
  /-- 9.7: at the end of a cycle all beings go back to My Prakrti. A cycle (*kalpa*) is read as a day
  of Brahma (8.17), so its end is the coming of `Night`.

  **Accepted by the project author.** -/
  bg_9_7_return : ∀ b t, Night t → InPrakriti (.body b) t
  /-- 9.7: at the beginning of a cycle, "I project them forth again". -/
  bg_9_7_project : ∀ t, Night t → ∃ t', t ≼ t' ∧ ¬ Night t' ∧ Performs krishna projection t'
  /-- 9.9: Krishna sits as if unconcerned, *unattached to those actions* (*asaktaṁ teṣu karmasu*). "Those" are the acts of
  9.7–8, so it is said of the projecting. That he is attached to no act at all is proved in `bg_9_9`. Added when 3.29 received
  its own word for attachment to action; before that the verse was proved from 3.22.

  **Accepted by the project author.** -/
  bg_9_9 : ∀ t, ¬ ClingsToAct krishna projection t
  -- Those who disregard him, and those who adore
  /-- 9.11–12: the foolish who disregard Me are possessed of a fiendish, demonic nature. This is the
  description of 7.15, "foolish", of "demonic ways", so `EvilDoer` is reused. Their vain hopes, actions
  and knowledge are not encoded.

  **Accepted by the project author.** -/
  bg_9_12 : ∀ p t, DisregardsKrishna p t → EvilDoer p t
  /-- 9.13: the noble ones adore Me with single-mindedness, knowing Me as the immutable source. -/
  bg_9_13 : ∀ p t, Noble p t → SoleDevotion p t ∧ KnowsAsSource p t
  /-- 9.14: and they strive. "Strive" is the verb of 6.45 and 7.29. The glorifying and bowing are not
  encoded. "Ever endowed with devotion" is *nitya-yukta*, which was `Disciplined` in 7.17; here we
  follow the English and do not say that they already have yoga.

  **Accepted by the project author.** -/
  bg_9_14 : ∀ p t, Noble p t → Strives p t
  /-- 9.15: others worship Me through the sacrifice of knowledge, as one, as distinct, or as manifold.
  All three count as adoring him; the verse prefers none.

  **Accepted by the project author.** -/
  bg_9_15 : ∀ p w t, WorshipsAs p w t → DevotionVocab.Devoted p t
  -- Heaven, and other deities
  /-- 9.20–21: those who follow the Vedic rites, desiring pleasures, reach the world of the king of the
  gods, and then enter the human world again. They are the `Ritualist`s of 2.42–43. That sacrifices
  are a way of worshipping Krishna is 9.23–24; it is not read as devotion. The exhaustion of merit is
  not encoded.

  **Accepted by the project author.** -/
  bg_9_21 : ∀ p t, AtLifesEnd p t → Ritualist p t →
    ∃ u t', t ≼ u ∧ u ≼ t' ∧ WithGods p u ∧ NewBodyAt p t t'
  /-- 9.22: for those who worship Me with single-mindedness, thinking of Me, and always so, I secure
  what they lack and preserve what they have. *Ananya* is read as in 9.13; see `bg_9_22_one_self`.

  **Accepted by the project author.** -/
  bg_9_22 : ∀ p t, (∀ t', t ≼ t' → SoleDevotion p t' ∧ MindOnKrishna p t') →
    ∀ t', t ≼ t' → CaredFor p t'
  /-- 9.23: those who worship other deities with faith also worship Me, by the wrong method.

  **Accepted by the project author.** -/
  bg_9_23 : ∀ p t, ResortsToOthers p t → Faithful p t → WorshipsWrongly p t
  /-- 9.25: the worshippers of the manes go to the manes, those of the spirits to the spirits. (For the
  gods and for Krishna this is 7.23.) -/
  bg_9_25 : ∀ p k t, WorshipsLesser p k t → ∃ t', t ≼ t' ∧ WithLesser p k t'
  -- Offering
  /-- 9.26: whoever offers Me a leaf, a flower, a fruit or water with devotion, I accept it. "Of the
  pure-hearted" is read as describing the giver, not as a further condition.

  **Accepted by the project author.** -/
  bg_9_26 : ∀ p g t, Offers p g t → DevotionVocab.Devoted p t → AcceptsGift p g t
  /-- 9.27–28: offering all he does, Arjuna will become free from the bondage of actions, and, being
  free, will attain Krishna. -/
  bg_9_28 : ∀ t, OffersAll arjuna t →
    ∃ t', t ≼ t' ∧ ¬ BoundByAction arjuna t' ∧ ∃ u, t' ≼ u ∧ AttainsKrishna arjuna u
  -- Impartial, and open to all
  /-- 9.29: "I am impartial … none detestable or none dear."

  **Accepted by the project author.** -/
  bg_9_29_impartial : ∀ p t, ¬ Detested p t ∧ ¬ Favored p t
  /-- 9.29: those who worship Me with devotion exist in Me, and I in them.

  **Accepted by the project author.** -/
  bg_9_29_mutual : ∀ p t, DevotionVocab.Devoted p t → AbidesInKrishna p t ∧ KrishnaIn p t
  /-- 9.30: even a man of very bad conduct who worships Me single-mindedly is to be considered good.

  **Accepted by the project author.** -/
  bg_9_30 : ∀ p t, BadConduct p t → SoleDevotion p t → HeldGood p t
  /-- 9.31: he comes to have a virtuous mind and everlasting peace: peace that, once there, lasts.
  "Soon" is not encoded.

  **Accepted by the project author.** -/
  bg_9_31_peace : ∀ p t, BadConduct p t → SoleDevotion p t →
    ∃ t', t ≼ t' ∧ VirtuousMind p t' ∧ ∀ u, t' ≼ u → Peaceful p u
  /-- 9.31: "My devotee will not be ruined." This is the ruin of 6.40, and not that of 2.63; see
  `not_ruined_is_not_2_63`.

  **Accepted by the project author.** -/
  bg_9_31_devotee : ∀ p t, DevotionVocab.Devoted p t → ∀ t', t ≼ t' → ¬ DeplorableEnd p t'
  /-- 9.32: whoever takes shelter under Me reaches the highest Goal. The verse says this of "even"
  those whom its society ranked lowest, and 9.33 adds "what of" the highest. So it is read as holding
  for everyone, whatever the birth. The groups named are in `bg_9_32_even_they`.

  **Accepted by the project author.** -/
  bg_9_32 : ∀ p t, TakesRefuge p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch07.Textual Ch08.Textual Textual

/-! ## Block 1: the secret, and those who reject it (9.1–9.3) -/

/-- 9.1: "by realizing which you shall be free from evil". "This knowledge" is read as knowing Krishna,
as in 7.1–2, and "evil" as sin and rebirth. Then nothing new is needed: with it Arjuna never again
desires or sins, and he will be released. Uses `Ch04.knowledge_ends_desire` and `bg_7_19`.
Bridges: `interp_bg_7_knowing_krishna_is_knowledge`, `interp_bg_4_attaining_releases`. -/
theorem bg_9_1 [Ch03.Textual] [Ch04.Textual] [Ch04.Interp] [Ch07.Textual] [Ch07.Interp] (t : Time)
    (k : KnowsKrishna arjuna t) :
    (∀ t', t ≼ t' → (∀ o, ¬ Desires arjuna o t') ∧ ¬ IncursSin arjuna t') ∧
      ∃ t', t ≼ t' ∧ Released arjuna t' :=
  have h := Ch07.Interp.interp_bg_7_knowing_krishna_is_knowledge _ t k
  let ⟨t', l, a, _⟩ := bg_7_19 _ t h
  ⟨knowledge_ends_desire _ t h, t', l, Ch04.Interp.interp_bg_4_attaining_releases _ t' a⟩

/-- 9.3: they go round "without reaching Me", and are not released. Both follow, since neither the
released nor those who have reached Krishna return. Uses `Textual.bg_8_16` of chapter 8 and
`Ch08.released_do_not_return`. -/
theorem bg_9_3 [Ch02.Textual] [Ch08.Textual] [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (d : DisregardsDharma p t) : Returns p t ∧ ¬ AttainsKrishna p t ∧ ¬ Released p t :=
  have r := Textual.bg_9_3 p t e d
  ⟨r, fun a => Ch08.Textual.bg_8_16 p t a r, fun a => released_do_not_return p t a r⟩

/-! ## Block 2: all in him, and not in him (9.4–9.6) -/

/-- 9.4, 9.6: Krishna's Self, itself never manifest, pervades everything; all beings are in him; and he
is not contained in them. Uses `bg_2_24_omnipresent`, `bg_2_25_unmanifest` and `bg_7_7_strung`. -/
theorem bg_9_4 [Ch02.Textual] [Ch07.Textual] [Textual] (b : Body) (t : Time) :
    Pervades (selfOf krishna) (.body b) ∧ ¬ ManifestAt (.atman (selfOf krishna)) t ∧
      InKrishna (.body b) ∧ ¬ ContainsKrishna (.body b) :=
  ⟨bg_2_24_omnipresent _ _, bg_2_25_unmanifest _ t, bg_7_7_strung _, Textual.bg_9_4 b⟩

/-- 9.4 against 9.5: "all beings exist in Me" and, one verse later, "neither do the beings dwell in
Me". In one sense of "in" this is a contradiction, so there are two. 9.6 gives the picture: the wind is
always in space, and does not touch or change it. Uses `bg_7_7_strung`. -/
theorem being_in_krishna_is_not_dwelling_there [Ch07.Textual] [Textual] (b : Body) :
    ¬ ∀ e, InKrishna e → DwellsInKrishna e :=
  fun misreading => bg_9_5_dwell b (misreading _ (bg_7_7_strung _))

/-- 9.5: Krishna is originator and sustainer of the beings, though they do not dwell in him. Uses
`bg_2_28` and `bg_7_6_origin`. -/
theorem bg_9_5 [Ch02.Textual] [Ch07.Textual] [Textual] (b : Body) :
    FromKrishna (.body b) ∧ SustainedByKrishna (.body b) ∧ ¬ DwellsInKrishna (.body b) :=
  let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_28 b
  ⟨(bg_7_6_origin _ t m).1, bg_9_5_sustain b, bg_9_5_dwell b⟩

/-! ## Block 3: the cycles (9.7–9.10) -/

/-- 9.7 with 8.18–19: at the end of a cycle the beings are in Krishna's Prakrti, and what was manifest
is dissolved in the first Unmanifest. Whoever is not released lives again in a later day. Whether that
Unmanifest *is* the Prakrti is not said. Uses `bg_8_18_dissolve` and `bg_8_19`. -/
theorem bg_9_7 [Ch08.Textual] [Textual] (t : Time) (n : Night t) :
    (∀ b, InPrakriti (.body b) t) ∧
      (∀ e u, ManifestAt e u → DissolvedIn e .source t) ∧
      ∀ p, ¬ Released p t → ∃ t', t ≼ t' ∧ ¬ Night t' ∧ ∃ b, Wears p b t' :=
  ⟨fun b => bg_9_7_return b t n, fun e u m => (bg_8_18_dissolve e u t m n).1, fun p => bg_8_19 p t⟩

/-- 9.8: "again and again". However late it is, another projection lies ahead. Uses `bg_8_17`. -/
theorem bg_9_8 [Ch08.Textual] [Textual] (t : Time) :
    ∃ t', t ≼ t' ∧ ¬ Night t' ∧ Performs krishna projection t' :=
  let ⟨_, l, n⟩ := (bg_8_17 t).1
  let ⟨u, l', h⟩ := bg_9_7_project _ n
  ⟨u, Sorts.le_trans l l', h⟩

/-- 9.9: "those actions do not bind Me, for I remain unconcerned and unattached". That he is unattached to the
projecting is a premise; here it is proved of every act, since attachment to an act binds, and by 4.14 nothing binds him. That he is
unattached to objects is proved too: by 2.62–63 attachment would end in delusion, and by 3.29 the deluded are attached to some act.
Uses `bg_2_62_desire`, `bg_2_62_anger`, `bg_2_63_delusion`, `bg_3_22_nothing_sought`, `bg_3_29` and `bg_4_14_untainted`.
Bridge: `interp_bg_3_clinging_binds`. -/
theorem bg_9_9 [Ch02.Textual] [Ch03.Textual] [Ch03.Interp] [Ch04.Textual] (t : Time) :
    ¬ BoundByAction krishna t ∧ Unattached krishna t :=
  have free : ∀ a t, ¬ ClingsToAct krishna a t := fun a t c =>
    bg_4_14_untainted t (Ch03.Interp.interp_bg_3_clinging_binds _ a t c)
  ⟨bg_4_14_untainted t, fun o h =>
    let ⟨t₁, _, d⟩ := bg_2_62_desire _ o t h
    let ⟨t₂, _, a⟩ := bg_2_62_anger _ o t₁ d
    let ⟨t₃, _, x⟩ := bg_2_63_delusion _ t₂ a
    let ⟨a, s⟩ := bg_3_29 _ t₃ x
    free a t₃ s, (bg_3_22_nothing_sought · t), (free · t)⟩

/-- 9.10 against 9.7–8: is it Krishna who projects the world, or the Prakrti that produces it? Both. The
act goes on through him, the gunas do the work, and he is not its real agent, as chapters 3 and 4
said of every act and of him. "As the supervisor" is not encoded further. Uses `bg_3_5_gunas`,
`bg_4_13_non_agent` and `bg_7_6_source`. -/
theorem bg_9_10 [Ch03.Textual] [Ch04.Textual] [Ch07.Textual] [Ch08.Textual] [Textual] (t : Time) :
    ∃ t', t ≼ t' ∧ Performs krishna projection t' ∧ (∃ g, Impels g krishna projection t') ∧
      ¬ ReallyDoes krishna projection t' ∧ ∀ b, SourceOf .lower (.body b) :=
  let ⟨t', l, _, h⟩ := bg_9_8 t
  ⟨t', l, h, bg_3_5_gunas _ _ t' h, bg_4_13_non_agent _ t', fun b => bg_7_6_source _ b⟩

/-! ## Block 4: those who disregard, and those who adore (9.11–9.15) -/

/-- 9.11–12 with 7.15: those who disregard Krishna are "foolish", that is deluded; they do not know his
supreme nature, and take no refuge in him. Uses `Ch07.bg_7_15`. -/
theorem bg_9_11 [Ch03.Textual] [Ch07.Textual] [Textual] (p : Person) (t : Time)
    (d : DisregardsKrishna p t) : Deluded p t ∧ ¬ KnowsKrishna p t ∧ ¬ TakesRefuge p t :=
  Ch07.bg_7_15 p t (bg_9_12 p t d)

/-- 9.13–14: the noble ones adore Krishna alone and strive. So they attain him (7.23), and those who stay so come to
the highest Goal (6.45). Uses `bg_7_23_devotees` and `bg_6_45`. -/
theorem bg_9_13 [Ch06.Textual] [Ch07.Textual] [Textual] (p : Person) (t : Time) (n : Noble p t) :
    ¬ ResortsToOthers p t ∧ (∃ t', t ≼ t' ∧ AttainsKrishna p t') ∧
      ((∀ u, t ≼ u → Noble p u) → ∃ t', t ≼ t' ∧ AtHighestGoal p t') :=
  have d := (Textual.bg_9_13 p t n).1
  ⟨d.no_other, bg_7_23_devotees p t d.devoted, fun m =>
    let ⟨t', l, _, g⟩ := Ch06.Textual.bg_6_45 p t fun u lu => bg_9_14 p u (m u lu)
    ⟨t', l, g⟩⟩

/-- 9.15: whether one worships him as one, as distinct or as manifold, one attains him and is released.
So the verse does not decide between the schools. Uses `Ch07.devotee_is_released`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_9_15 [Ch04.Interp] [Ch07.Textual] [Textual] (p : Person) (w : Way) (t : Time)
    (h : WorshipsAs p w t) : ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  devotee_is_released p t (Textual.bg_9_15 p w t h)

/-! ## Block 5: heaven and other deities (9.20–9.25) -/

/-- 9.21 with 2.42–43: that the seekers of heaven return follows already from the earlier chapters,
because they desire something. New in 9.20–21 is only that heaven comes first. Uses
`bg_2_43_desire`, `Ch08.desire_excludes_release` and `Ch08.no_return_is_release`.
Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem seekers_of_heaven_return [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    [Ch08.Textual] (p : Person) (t : Time) (e : AtLifesEnd p t) (r : Ritualist p t) :
    Returns p t :=
  Classical.byContradiction fun n => desire_excludes_release p t (.inr (bg_2_43_desire p t r))
    ((no_return_is_release p t (.inl e)).2 n)

/-- What a stronger reading of 9.22 would decide. The data has "becoming non-different from Me". If that
meant having the same Self as Krishna, any two such worshippers would share one Self, and, as `selfOf`
does not change with time, would have shared it before they worshipped. The project leaves the question
open until chapter 13, so this is not a premise. Compare `Ch07.bg_7_18_one_self`. -/
theorem bg_9_22_one_self
    (stronger : ∀ p t, SoleDevotion p t → MindOnKrishna p t → selfOf p = selfOf krishna)
    (p q : Person) (t u : Time) (dp : SoleDevotion p t) (mp : MindOnKrishna p t)
    (dq : SoleDevotion q u) (mq : MindOnKrishna q u) : selfOf p = selfOf q :=
  (stronger p t dp mp).trans (stronger q u dq mq).symm

/-- 9.23 with 9.24–25: worshipping Krishna "by the wrong method" is not being his devotee. If it were,
every faithful worshipper of other deities would attain Krishna by 7.23 and be released, and "those who
worship the gods reach the gods, … those who worship Me come to Me" would draw no line. The two are
not contradictory, since "attains" means "then or later". Uses `Ch07.devotee_is_released`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem worship_by_the_wrong_method_is_not_devotion [Ch04.Interp] [Ch07.Textual] [Textual]
    (misreading : ∀ p t, WorshipsWrongly p t → DevotionVocab.Devoted p t) (p : Person) (t : Time)
    (r : ResortsToOthers p t) (f : Faithful p t) :
    ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  devotee_is_released p t (misreading p t (bg_9_23 p t r f))

/-- 9.24: "they do not know Me truly. Therefore, they fall." Nothing new is needed: by 7.20 it is some
desire that moves them, so they do not know him, and at life's end they return. Uses `bg_7_20`,
`Ch07.bg_7_20`, `Ch08.desire_excludes_release` and `Ch08.no_return_is_release`.
Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_9_24 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    [Ch07.Textual] [Ch08.Textual] (p : Person) (t : Time) (r : ResortsToOthers p t) :
    ¬ KnowsKrishna p t ∧ (AtLifesEnd p t → Returns p t) :=
  ⟨(Ch07.bg_7_20 p t r).2.2, fun e => Classical.byContradiction fun n =>
    desire_excludes_release p t (.inr (Ch07.Textual.bg_7_20 p t r))
      ((no_return_is_release p t (.inl e)).2 n)⟩

/-- 9.25: everyone goes to those whom he worships. Uses `bg_7_23_gods` and `bg_7_23_devotees`. -/
theorem bg_9_25 [Ch07.Textual] [Textual] (p : Person) (t : Time) :
    (ResortsToOthers p t → ∃ t', t ≼ t' ∧ WithGods p t') ∧
      (∀ k, WorshipsLesser p k t → ∃ t', t ≼ t' ∧ WithLesser p k t') ∧
      (DevotionVocab.Devoted p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t') :=
  ⟨bg_7_23_gods p t, fun k => Textual.bg_9_25 p k t, bg_7_23_devotees p t⟩

/-! ## Block 6: offering (9.26–9.28) -/

/-- 9.26 against 5.15: Krishna accepts a devotee's gift, while the Omnipresent accepts nobody's virtue.
So accepting the gift is not accepting the merit of it; otherwise no devotee could ever offer
anything. Uses `bg_2_24_omnipresent` and `bg_5_15_virtue`. -/
theorem accepting_a_gift_is_not_accepting_virtue [Ch02.Textual] [Ch05.Textual] [Textual]
    (misreading : ∀ p g t, AcceptsGift p g t → AcceptsVirtue (selfOf krishna) p) :
    ¬ ∃ p g t, Offers p g t ∧ DevotionVocab.Devoted p t :=
  fun ⟨p, g, t, o, d⟩ => bg_5_15_virtue _ p (bg_2_24_omnipresent _)
    (misreading p g t (bg_9_26 p g t o d))

/-- 9.27–28: by offering all he does Arjuna is freed from bondage, attains Krishna and is released.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_9_28 [Ch04.Interp] [Textual] (t : Time) (o : OffersAll arjuna t) :
    ∃ t', t ≼ t' ∧ ¬ BoundByAction arjuna t' ∧
      ∃ u, t' ≼ u ∧ AttainsKrishna arjuna u ∧ Released arjuna u :=
  let ⟨t', l, n, u, lu, a⟩ := Textual.bg_9_28 t o
  ⟨t', l, n, u, lu, a, Ch04.Interp.interp_bg_4_attaining_releases _ u a⟩

/-- 9.27 with 3.9: why everything might have to be offered. An act that is not done for sacrifice binds. *If* whatever is
done for sacrifice is done for Krishna, whom 9.24 calls the enjoyer of all sacrifices, then at any time when one is unbound,
one is offering him all. The link is not a premise, because no verse states it of every act done for sacrifice.
Uses `Ch03.freedom_is_through_action`. -/
theorem unbound_offers_all [Ch03.Textual] (link : ∀ p a t, ForSacrifice p a t → ForGod p a t)
    (p : Person) (t : Time) (n : ¬ BoundByAction p t) : OffersAll p t :=
  fun a h => link p a t ((freedom_is_through_action p t n).2 a h)

/-! ## Block 7: impartial, and open to all (9.29–9.34) -/

/-- 9.29 against 7.17: "to Me there is none dear" cannot use the "dear" of 7.17, or there would be no man
of Knowledge who adores Krishna. What 9.29 denies is partiality. Uses `bg_7_17_dear`. -/
theorem none_dear_is_not_7_17 [Ch07.Textual]
    (misreading : ∀ p t, ¬ DearToKrishna p t) :
    ¬ ∃ p t, DevotionVocab.Devoted p t ∧ HasKnowledge p t :=
  fun ⟨p, t, d, k⟩ => misreading p t (bg_7_17_dear p t d k)

/-- 9.29 against 9.4: "I too exist in them" is said of devotees, "I am not contained within them" of
beings. Existing in a person is not being contained in the person's body; otherwise nobody who has a
body could be a devotee. -/
theorem existing_in_devotees_is_not_containment [Textual]
    (misreading : ∀ p b t, KrishnaIn p t → Wears p b t → ContainsKrishna (.body b)) :
    ¬ ∃ p b t, DevotionVocab.Devoted p t ∧ Wears p b t :=
  fun ⟨p, b, t, d, w⟩ => Textual.bg_9_4 b (misreading p b t (bg_9_29_mutual p t d).2 w)

/-- 9.30 against 7.16: whoever adores Krishna is "of virtuous deeds", so a devotee "of very bad conduct"
must be both. Bad conduct is therefore not the lack of virtuous deeds, or 9.30 would speak of
nobody. Uses `bg_7_16`. -/
theorem bad_conduct_is_not_lack_of_virtuous_deeds [Ch07.Textual]
    (misreading : ∀ p t, BadConduct p t → ¬ VirtuousDeeds p t) :
    ¬ ∃ p t, BadConduct p t ∧ SoleDevotion p t :=
  fun ⟨p, t, b, d⟩ => misreading p t b (bg_7_16 p t d.devoted).1

/-- 9.30–31 followed through: the man of very bad conduct who worships Krishna alone is to be considered
good at once. In time he has a virtuous mind and lasting peace, and from then on neither desires nor
sins. So it is not a licence to go on as before. He is released in the end. Uses `bg_2_70`,
`Ch03.no_desire_no_sin` and `Ch07.devotee_is_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_9_31 [Ch02.Textual] [Ch03.Textual] [Ch04.Interp] [Ch07.Textual] [Textual] (p : Person)
    (t : Time) (b : BadConduct p t) (d : SoleDevotion p t) :
    HeldGood p t ∧
      (∃ t', t ≼ t' ∧ VirtuousMind p t' ∧
        ∀ u, t' ≼ u → Peaceful p u ∧ (∀ o, ¬ Desires p o u) ∧ ¬ IncursSin p u) ∧
      ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨t', l, v, h⟩ := bg_9_31_peace p t b d
  let ⟨u, lu, _, r⟩ := devotee_is_released p t d.devoted
  ⟨bg_9_30 p t b d, ⟨t', l, v, fun u lu =>
    have n : ∀ o, ¬ Desires p o u := fun o x => bg_2_70 p o u x (h u lu)
    ⟨h u lu, n, no_desire_no_sin p u n⟩⟩, u, lu, r⟩

/-- 9.31 against 2.62–63: "My devotee will not be ruined" is not about the loss of understanding that
desire leads to. If it were, no devotee could desire anything, while 7.16 counts seekers of wealth
among them. It is the same distinction as in 6.40 (`Ch06.deplorable_end_is_not_ruin`). Uses
`bg_2_62_anger` and `Ch02.anger_ruins`. -/
theorem not_ruined_is_not_2_63 [Ch02.Textual]
    (misreading : ∀ p t, DevotionVocab.Devoted p t → ∀ t', t ≼ t' → ¬ Ruined p t') :
    ¬ ∃ p o t, DevotionVocab.Devoted p t ∧ Desires p o t :=
  fun ⟨p, o, t, d, h⟩ =>
    let ⟨t₁, l₁, a⟩ := bg_2_62_anger p o t h
    let ⟨t₂, l₂, r⟩ := anger_ruins p t₁ a
    misreading p t d t₂ (Sorts.le_trans l₁ l₂) r

/-- 9.32–33: of whatever order one is, taking refuge in Krishna leads to the highest Goal and to
release. The order plays no part in the proof. Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_9_32 [Ch06.Interp] [Textual] (p : Person) (v : Varna) (_ : OfVarna p v) (t : Time)
    (r : TakesRefuge p t) : ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  let ⟨t', l, g⟩ := Textual.bg_9_32 p t r
  ⟨t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 9.34: "be devoted to Me … you shall surely attain Me". This is 7.23 for Arjuna, and devotion alone
suffices for the proof. With 9.29 he also exists in Krishna, and Krishna in him, meanwhile. Uses
`bg_7_23_devotees`. Compare 18.65. -/
theorem bg_9_34 [Ch07.Textual] [Textual] (t : Time) (d : DevotionVocab.Devoted arjuna t) :
    (∃ t', t ≼ t' ∧ AttainsKrishna arjuna t') ∧ AbidesInKrishna arjuna t ∧ KrishnaIn arjuna t :=
  ⟨bg_7_23_devotees _ t d, bg_9_29_mutual _ t d⟩

/-! ## Verses recorded as data -/

/-- 9.2: what this knowledge is. -/
def bg_9_2_praise : List String := [
  "the sovereign knowledge", "the sovereign profundity", "the best sanctifier", "directly realizable",
  "righteous", "very easy to practice", "imperishable"]

/-- 9.16–19: what Krishna says he is. It continues `Ch07.bg_7_8_manifestations`. Taken as statements,
"existence and non-existence" (9.19) would need care beside 2.16. -/
def bg_9_16_manifestations : List String := [
  "the ritual", "the sacrifice", "the oblation", "the medicinal herb", "the mantra",
  "the clarified butter", "the fire", "the act of offering", "the father of this world", "its mother",
  "its ordainer", "its grandfather", "the knowable", "the sanctifier", "Om",
  "the Rk, Sama and Yajus", "the fruit of actions", "the nourisher", "the Lord", "the witness",
  "the abode", "the refuge", "the friend", "the origin", "the end", "the foundation", "the store",
  "the imperishable seed", "the giver of heat", "the withholder and giver of rain", "nectar",
  "death", "existence and non-existence"]

/-- 9.27: what is to be offered. -/
def bg_9_27_offerings : List String := [
  "whatever you do", "whatever you eat", "whatever you offer as a sacrifice", "whatever you give",
  "whatever austerities you undertake"]

/-- 9.32: those of whom the verse says that "even they" reach the highest Goal. It reports how that
society ranked people. No premise uses this list, and `bg_9_32` makes no distinction of birth. -/
def bg_9_32_even_they : List String := ["those born of sin", "women", "Vaisyas", "Sudras"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨9, 2, .krishna, "It is the sovereign knowledge, directly realizable and easy to practice."⟩,
  ⟨9, 16, .krishna, "He is the ritual, the sacrifice, the mantra, the butter and the fire."⟩,
  ⟨9, 17, .krishna, "He is father, mother and grandfather of the world, Om, and the Vedas."⟩,
  ⟨9, 18, .krishna, "He is the nourisher, Lord, witness, refuge, friend, origin and end."⟩,
  ⟨9, 19, .krishna, "He gives heat and rain; he is nectar and death, existence and its absence."⟩]

end Gita.Ch09
