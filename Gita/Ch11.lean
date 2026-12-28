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

/-!
# Chapter 11: Viśvarūpa-Darśana Yoga

Built on `Core.lean` and chapters 2 to 10, none of which is changed by it. Like chapters 9 and 10 it needs
no interpretive bridge:

* `VisionVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_11_<verse>`.
* `recorded` lists the verses kept as data. Most of the chapter tells what Arjuna saw and how he felt.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Can be known and seen", "will cease to
exist" and "will conquer" are read as "then or later" or "at some time", as before.

**Words reused.** "Single-minded devotion" (*bhaktyā ananyayā*, 11.54) is `SoleDevotion`, as in 9.22 and 9.30.
"Known … in reality" (*tattvena*, 11.54) is `KnowsKrishna`, the knowing "in truth" of 7.3. "Entered into"
(11.54) and "attains Me" (11.55) are `AttainsKrishna`. "Peace" (*śama*, 11.24) is `Peaceful`.

**Flaws in the source.**

* 11.30: the second half has run into the first. The Sanskrit has: You lick up all creatures, devouring them
  with flaming mouths; *Your fierce rays*, filling the whole world with brilliance, *scorch it, O Vishnu*.
* 11.43: "to You, the Teacher, are they worthy of worship" is scrambled. The Sanskrit has: You are the father
  of the world, worthy of its worship, and its greatest teacher.
* 11.48: "who has not received My grace" is not in the Sanskrit, nor in any other translator. It is a gloss.
* 11.40: "in the East" is *purastāt*, "in front", as all the others have it.
* 11.41 is half of a sentence that 11.42 completes.

**Wording that matters.**

* 11.32: "will cease to exist" is *na bhaviṣyanti*. 2.12 denies the same verb of "all of us", the rulers on the
  field among them; see `ceasing_to_exist_is_not_of_the_self`.
* 11.32: "even without you" is *ṛte 'pi tvām*. Three of the other four agree; one has "in spite of your efforts".
* 11.38: "supreme Abode" is *paraṁ dhāma* again, as in 8.21 and 10.12.
* 11.4: "Your eternal Self" is *ātmānam avyayam*, which can also mean just "yourself, the undecaying".
* 11.47: "through the power of My own Yoga" is *ātma-yogāt*. One translator has "through My own free will", and
  one "as a result of *your* concentration on the Self".
-/

namespace Gita.Ch11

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

/-! ## Vocabulary -/

class VisionVocab [World] where
  /-- Sees Krishna in the cosmic form, "as you have seen Me" (11.8, 11.53–54). It does not mean that his Self
  becomes manifest; see `showing_himself_is_not_manifesting_the_self`. What sort of thing the form is, is not
  said; see `no_body_is_always_there`.

  **Accepted by the project author.** -/
  SeesCosmicForm : Person → Time → Prop
  /-- Has the divine eye that Krishna grants (11.8). -/
  HasDivineEye : Person → Time → Prop
  /-- One of the warriors "killed by Me even earlier" (11.33–34). It does not mean that he is dead already, nor
  that Krishna's Self kills; see `already_killed_is_not_yet_dead` and `killed_by_me_is_not_by_his_self`.

  **Accepted by the project author.** -/
  SlainByKrishna : Person → Prop

export VisionVocab (SeesCosmicForm HasDivineEye SlainByKrishna)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab]

/-! ## Textual premises -/

class Textual : Prop where
  -- The vision
  /-- 11.8: you cannot see Me with this eye of yours; I grant you the divine eye. Read as: whoever sees the
  form has that eye.

  **Accepted by the project author.** -/
  bg_11_8 : ∀ p t, SeesCosmicForm p t → HasDivineEye p t
  /-- 11.24, with 11.23, 11.25 and 11.45: seeing the form, Arjuna is afraid, and does not find peace. This is an
  event of the story. It is a premise because it shows what seeing the form does not bring.

  **Accepted by the project author.** -/
  bg_11_24 : ∃ t, SeesCosmicForm arjuna t ∧ Fearful arjuna t ∧ ¬ Peaceful arjuna t
  -- Time, the destroyer
  /-- 11.32: even without you, the warriors will cease to exist. Read as: those whom Krishna has "killed" fall in
  this battle, with no condition that Arjuna fights. "All the warriors" is narrowed to them. The Sanskrit has
  *pratyanīkeṣu*, "in the opposing ranks", which four translators read as the enemy's, and on that reading Arjuna is not among
  them. That all the warriors in the opposing ranks fall in this battle is not claimed, so this says less than the verse.

  **Accepted by the project author.** -/
  bg_11_32 : ∀ p, SlainByKrishna p → ∃ t, SlainIn p battle t
  /-- 11.34: there are such warriors: Drona, Bhishma, Jayadratha, Karna and others.

  **Accepted by the project author.** -/
  bg_11_34_slain : ∃ p, SlainByKrishna p
  /-- 11.34: "Fight! You will conquer the enemies in battle." Read as: if he fights, he wins, then or later.

  **Accepted by the project author.** -/
  bg_11_34_conquers : ∀ t, Performs arjuna battle t → ∃ t', t ≼ t' ∧ WinsIn arjuna battle t'
  -- Devotion
  /-- 11.53–54: not through the Vedas, austerity, gifts or sacrifice, but by single-minded devotion can I be seen
  in this form. Read as: whoever sees the form is, or was before, devoted to Krishna alone.

  **Accepted by the project author.** -/
  bg_11_53 : ∀ p t, SeesCosmicForm p t → ∃ t', t' ≼ t ∧ SoleDevotion p t'
  /-- 11.54: by single-minded devotion I can be known in reality. "Can" is read as "then or later is". 18.55 bears this out:
  "through devotion he *knows* Me in reality". That he can be *seen* by it is proved in `bg_11_54_seen`, and only of someone.

  **Accepted by the project author.** -/
  bg_11_54_known : ∀ p t, SoleDevotion p t → ∃ t', t ≼ t' ∧ KnowsKrishna p t'

open Ch02.Textual Ch03.Textual Ch04.Textual Ch07.Textual Ch09.Textual Ch10.Textual Textual

/-! ## Block 1: the vision, and what it is not (11.1–11.25, 11.45–11.51) -/

/-- What a stronger reading of 11.1 would give. "This delusion of mine has departed": if *all* delusion had, then
by 3.39–40 Arjuna would desire nothing and be past sin, before the vision and before the fear of 11.24. He says
"this" delusion, and says again in 18.73 that his delusion is destroyed. So 11.1 is not a premise. Uses
`bg_3_39`, `bg_3_40` and `Ch03.no_desire_no_sin`. -/
theorem bg_11_1_if_all_delusion [Ch03.Textual] (t : Time) (stronger : ¬ Deluded arjuna t) :
    (∀ o, ¬ Desires arjuna o t) ∧ ¬ IncursSin arjuna t :=
  have n : ∀ o, ¬ Desires arjuna o t := fun o h => stronger (bg_3_40 _ t (bg_3_39 _ o t h))
  ⟨n, no_desire_no_sin _ t n⟩

/-- 11.8: Arjuna saw the form, with the divine eye. -/
theorem bg_11_8 [Textual] : ∃ t, HasDivineEye arjuna t ∧ SeesCosmicForm arjuna t :=
  let ⟨t, s, _⟩ := Textual.bg_11_24
  ⟨t, Textual.bg_11_8 _ t s, s⟩

/-- 11.4, "show me Your eternal Self", against 2.25: what Arjuna sees is a form. If seeing it made Krishna's Self
manifest, a Self would be manifest, which 2.25 denies. Uses `bg_2_25_unmanifest`. Compare `Ch07.bg_7_24`. -/
theorem showing_himself_is_not_manifesting_the_self [Ch02.Textual] [Textual] :
    ¬ ∀ p t, SeesCosmicForm p t → ManifestAt (.atman (selfOf krishna)) t :=
  fun misreading => let ⟨t, s, _⟩ := Textual.bg_11_24
  bg_2_25_unmanifest _ t (misreading _ t s)

/-- 11.47, "infinite, primeval": no body of 2.28 can be that, since every one of them is unmanifest at some time.
So the cosmic form is not such a body, or it is not always there; the chapter does not say which. Uses
`bg_2_28`. -/
theorem no_body_is_always_there [Ch02.Textual] (b : Body) : ¬ ∀ t, ManifestAt (.body b) t :=
  fun always => let ⟨t, _, _, _, _, n, _⟩ := bg_2_28 b
  n (always t)

/-- 11.7, 11.13: the entire universe is in Krishna, "in My body", and yet no being contains him. No new premise is
needed: these are 7.7 and 9.4. Uses `bg_7_7_strung` and `bg_9_4`. -/
theorem bg_11_13 [Ch07.Textual] [Ch09.Textual] :
    (∀ e, InKrishna e) ∧ ∀ b, ¬ ContainsKrishna (.body b) :=
  ⟨bg_7_7_strung, Ch09.Textual.bg_9_4⟩

/-- 11.24: seeing the form is not yet the goal. At that moment Arjuna has not relinquished desire, longing, "mine"
and pride, or he would be at peace (2.71); and his delight (11.45) is not the happiness of 2.66, which needs
peace. Uses `bg_2_71` and `bg_2_66_happiness`. -/
theorem bg_11_24 [Ch02.Textual] [Textual] :
    ∃ t, SeesCosmicForm arjuna t ∧ Fearful arjuna t ∧ ¬ Relinquished arjuna t ∧ ¬ Happy arjuna t :=
  let ⟨t, s, f, n⟩ := Textual.bg_11_24
  ⟨t, s, f, fun r => n (bg_2_71 _ t r), bg_2_66_happiness _ t n⟩

/-- 11.47, "out of grace … no one other than you", against 9.29, "I am impartial": showing the form is not
partiality. Uses `bg_9_29_impartial`. Compare `Ch10.grace_is_not_partiality`. -/
theorem showing_the_form_is_not_partiality [Ch09.Textual] [Textual] :
    ¬ ∀ p t, SeesCosmicForm p t → Favored p t :=
  fun misreading => let ⟨t, s, _⟩ := Textual.bg_11_24
  (bg_9_29_impartial _ t).2 (misreading _ t s)

/-! ## Block 2: who Krishna is (11.18, 11.20, 11.37–11.43) -/

/-- 11.18, 11.20, 11.38: "eternal", "pervaded by You alone", "You pervade the Universe", "the supreme Refuge of
this world". Said of Krishna's Self these are 2.12 and 2.24, and the last is 7.7 with 7.6. The other titles are in
`bg_11_18_titles`. Uses `bg_2_12`, `bg_2_24_omnipresent`, `bg_7_6_origin` and `bg_7_7_strung`. -/
theorem bg_11_38 [Ch02.Textual] [Ch07.Textual] :
    Eternal (.atman (selfOf krishna)) ∧ Omnipresent (selfOf krishna) ∧ (∀ e, InKrishna e) ∧
      ∀ e t, ManifestAt e t → EndsInKrishna e :=
  ⟨bg_2_12 _ (.inl rfl), bg_2_24_omnipresent _, bg_7_7_strung, fun e t m => (bg_7_6_origin e t m).2⟩

/-- 11.40, "You pervade everything; thus You are all". Being all cannot mean being the same thing as each thing
pervaded: a Self pervades bodies, which are manifest, and a Self never is. Uses `bg_2_24_omnipresent`,
`bg_2_25_unmanifest` and `Ch07.something_is_manifest`. -/
theorem bg_11_40 [Ch02.Textual] : ¬ ∀ a e, Pervades a e → e = .atman a :=
  fun misreading => let ⟨e, t, m⟩ := something_is_manifest
  have h := misreading (selfOf krishna) e (bg_2_24_omnipresent _ e)
  bg_2_25_unmanifest _ t (h ▸ m)

/-- What a narrower form of the same step would decide. Suppose a Self that pervades another Self *is* it. By 2.24
every Self pervades everything, so there would be one Self. The project leaves that open until chapter 13, so
"thus You are all" is not a premise. Uses `bg_2_24_omnipresent`. Compare `Ch10.bg_10_20_one_self`.

**Leaving it open is accepted by the project author.** -/
theorem bg_11_40_one_self [Ch02.Textual] (stronger : ∀ a b, Pervades a (.atman b) → a = b)
    (p q : Person) : selfOf p = selfOf q :=
  stronger _ _ (bg_2_24_omnipresent _ _)

/-- 11.43: nothing is greater than Krishna (7.7), and no one is his equal, at least in this: nobody else comprehends
him (10.2, 7.26). In what other respects he has no equal is not encoded. Uses `bg_7_7_highest` and `bg_10_2_alone`. -/
theorem bg_11_43 [Ch07.Textual] [Ch10.Textual] :
    (∀ e, ¬ HigherThanKrishna e) ∧ ∀ p t, p ≠ krishna → ¬ Comprehends p t :=
  ⟨bg_7_7_highest, fun p t n c => n (bg_10_2_alone p t c)⟩

/-! ## Block 3: Time, the warriors and the instrument (11.32–11.34) -/

/-- 11.32 against 2.12. The same verb is used: "it is not that we all *shall cease to exist*", said of the rulers on
the field, and "all the warriors … *will cease to exist*". Both hold only if the second is not about the Self. Uses
`Ch02.bg_2_20_eternal`. Bridge: `interp_2_12_generalizes`. -/
theorem ceasing_to_exist_is_not_of_the_self [Ch02.Textual] [Ch02.Interp] [Textual] :
    ¬ ∀ p t, SlainIn p battle t → ∃ t', t ≼ t' ∧ ¬ HasBeing (.atman (selfOf p)) t' :=
  fun misreading => let ⟨p, h⟩ := bg_11_34_slain
  let ⟨t, s⟩ := Textual.bg_11_32 p h
  let ⟨t', _, n⟩ := misreading p t s
  n (bg_2_20_eternal _ t')

/-- 11.33, "killed by Me even earlier", against 11.34, "destroy" them: if they were dead already, nobody could still
fall in the battle. So it says that their death is settled, not that it has happened. -/
theorem already_killed_is_not_yet_dead [Textual] :
    ¬ ∀ p, SlainByKrishna p → ∀ t, ¬ SlainIn p battle t :=
  fun misreading => let ⟨p, h⟩ := bg_11_34_slain
  let ⟨t, s⟩ := Textual.bg_11_32 p h
  misreading p h t s

/-- 11.33, "killed by Me", against 2.19, "this One does not kill": it is not his Self that kills them. Uses
`bg_2_19_not_killer`. -/
theorem killed_by_me_is_not_by_his_self [Ch02.Textual] [Textual] :
    ¬ ∀ p, SlainByKrishna p → ∃ b t, Destroys (.atman (selfOf krishna)) (.body b) t :=
  fun misreading => let ⟨p, h⟩ := bg_11_34_slain
  let ⟨_, t, d⟩ := misreading p h
  bg_2_19_not_killer _ _ t d

/-- 11.32–33, "therefore, rise up": that the warriors fall in any case does not free Arjuna from his duty. He ought to
fight whenever the battle falls to him, and sins if he does not (2.33). Uses `bg_2_33_sin` and
`Ch02.bg_2_37_therefore_fight`. Bridges: `interp_ought`, `interp_arjuna_kshatriya`. -/
theorem settled_death_leaves_the_duty [Ch02.Textual] [Ch02.Interp] [Textual] (t : Time)
    (o : Occasion arjuna battle t) :
    (∀ p, SlainByKrishna p → ∃ u, SlainIn p battle u) ∧ Ought arjuna battle t ∧
      (¬ Performs arjuna battle t → IncursSin arjuna t) :=
  ⟨Textual.bg_11_32, bg_2_37_therefore_fight t o, bg_2_33_sin t o⟩

/-- 11.33: "defeating the enemies, enjoy a prosperous kingdom". If Arjuna fights he wins, and by 2.37 enjoys the
earth. Uses `bg_2_37_wins`. -/
theorem bg_11_33 [Ch02.Textual] [Textual] (t : Time) (f : Performs arjuna battle t) :
    (∃ t', t ≼ t' ∧ WinsIn arjuna battle t') ∧ EnjoysEarth arjuna :=
  let ⟨t', l, w⟩ := bg_11_34_conquers t f
  ⟨⟨t', l, w⟩, bg_2_37_wins t t' f l w⟩

/-- 11.34 settles what 2.37 left open. The bridge `interp_battle_two_outcomes` of chapter 2, that a fighting Arjuna is
either killed or victorious, now follows from the text. -/
theorem two_outcomes_from_11_34 [Textual] (t : Time) (f : Performs arjuna battle t) :
    ∃ t', t ≼ t' ∧ (SlainIn arjuna battle t' ∨ WinsIn arjuna battle t') :=
  let ⟨t', l, w⟩ := bg_11_34_conquers t f
  ⟨t', l, .inr w⟩

/-- 11.33, "be you merely an instrument": this is 4.20 in the battle. If Arjuna fights seeking no result and content in
the Self, he fights and wins, and yet does not really do anything. The verse itself states no condition. Uses
`bg_4_20`. -/
theorem bg_11_33_instrument [Ch04.Textual] [Textual] (t : Time) (f : Performs arjuna battle t)
    (n : ∀ a, ¬ SeeksResult arjuna a t) (c : ContentInSelf arjuna t) :
    ¬ ReallyDoes arjuna battle t ∧ ∃ t', t ≼ t' ∧ WinsIn arjuna battle t' :=
  ⟨bg_4_20 _ t n c battle, bg_11_34_conquers t f⟩

/-! ## Block 4: by devotion alone (11.47–11.55) -/

/-- 11.54: by single-minded devotion he *can* be seen in this form (*śakyaḥ … draṣṭum*). "Can" needs one case, and Arjuna is
it: he was so devoted (11.53–54) and saw it (11.24). That he saw it *by* devotion is not encoded,
only that it followed. "In this form" is read as the cosmic form; one translator takes it as the four-armed one. An earlier version had a premise that everyone so devoted will see it,
which the verse does not promise. Corrected at the project author's decision, after the comparison with the seven translators. -/
theorem bg_11_54_seen [Textual] : ∃ p t t', SoleDevotion p t ∧ t ≼ t' ∧ SeesCosmicForm p t' :=
  let ⟨t, s, _⟩ := Textual.bg_11_24
  let ⟨t', l, d⟩ := bg_11_53 _ t s
  ⟨arjuna, t', t, d, l, s⟩

/-- 11.54: whoever is devoted to Krishna alone comes to know him in truth and to enter into
him, and is released. The order is not claimed. For "seen" see `bg_11_54_seen`. "Entered into" is read as attaining him, and was already
known from 7.23. Uses `Ch07.devotee_is_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_11_54 [Ch04.Interp] [Ch07.Textual] [Textual] (p : Person) (t : Time) (d : SoleDevotion p t) :
    (∃ t', t ≼ t' ∧ KnowsKrishna p t') ∧
      ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  ⟨bg_11_54_known p t d, devotee_is_released p t d.devoted⟩

/-- 11.54 with chapter 4: single-minded devotion brings Knowledge, then or later, and with it the end of delusion. This
does not say that release comes *by way of* that Knowledge. Uses `bg_4_35_undeluded`.
Bridge: `interp_bg_7_knowing_krishna_is_knowledge`. -/
theorem sole_devotion_brings_knowledge [Ch04.Textual] [Ch07.Interp] [Textual] (p : Person) (t : Time)
    (d : SoleDevotion p t) : ∃ t', t ≼ t' ∧ HasKnowledge p t' ∧ ∀ u, t' ≼ u → ¬ Deluded p u :=
  let ⟨t', l, k⟩ := bg_11_54_known p t d
  have h := Ch07.Interp.interp_bg_7_knowing_krishna_is_knowledge p t' k
  ⟨t', l, h, bg_4_35_undeluded p t' h⟩

/-- 11.54, "known in reality", against 10.15, "You alone know Yourself": being known by devotion is not being
comprehended as Krishna comprehends himself. Arjuna saw the form, so he was devoted to Krishna alone, and will know
him; and Arjuna is not Krishna. Uses `bg_10_2_alone` and `Ch04.krishna_is_not_arjuna`. Compare
`Ch10.knowing_in_truth_is_not_comprehending`. -/
theorem arjuna_will_know_but_not_comprehend [Ch04.Textual] [Ch10.Textual] [Textual] :
    ∃ t, KnowsKrishna arjuna t ∧ ¬ Comprehends arjuna t :=
  let ⟨t, s, _⟩ := Textual.bg_11_24
  let ⟨t', _, d⟩ := bg_11_53 _ t s
  let ⟨u, _, k⟩ := bg_11_54_known _ t' d
  ⟨u, k, fun c => krishna_is_not_arjuna (bg_10_2_alone _ u c).symm⟩

/-- 11.20–23 against 11.53: in the vision the three worlds, demons among them, gaze at the form. If every creature
really saw it in the sense of 11.53, every one would have been devoted to Krishna alone, and so all would be released
at some time. This is not a contradiction, but nothing in the text promises it; see `Model.never_freed_model`. So their
gazing is recorded as part of what Arjuna saw. Uses `Ch07.devotee_is_released`.
Bridge: `interp_bg_4_attaining_releases`. -/
theorem if_all_creatures_saw_the_form [Ch04.Interp] [Ch07.Textual] [Textual]
    (stronger : ∀ p, ∃ t, SeesCosmicForm p t) (p : Person) : ∃ t, Released p t :=
  let ⟨t, s⟩ := stronger p
  let ⟨t', _, d⟩ := bg_11_53 p t s
  let ⟨u, _, _, r⟩ := devotee_is_released p t' d.devoted
  ⟨u, r⟩

/-- 11.55: he who works for Me, holds Me supreme, is devoted to Me, without attachment and without enmity toward any
being, attains Me. This is 7.23, and devotion alone suffices for the proof, as in 9.34; the other marks describe such a
person. Uses `Ch07.devotee_is_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_11_55 [Ch04.Interp] [Ch07.Textual] (p : Person) (t : Time) (d : DevotionVocab.Devoted p t) :
    ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  devotee_is_released p t d

/-! ## Verses recorded as data -/

/-- 11.10–12, 11.16–17, 11.19, 11.23–24: what the form is like. -/
def bg_11_10_form : List String := [
  "many faces and eyes", "many wondrous sights", "celestial ornaments", "uplifted heavenly weapons",
  "heavenly garlands and apparel", "heavenly scents", "faces on all sides",
  "radiance as of a thousand suns at once", "numerous arms and bellies", "no limit, middle or beginning",
  "a diadem, a mace and a disc", "hard to look at from all sides", "the sun and moon as eyes",
  "a mouth like a blazing fire", "many thighs and feet", "terrible with many teeth", "touching the heavens",
  "many colors"]

/-- 11.6, 11.15, 11.21–22: who is seen in it, or gazing at it. -/
def bg_11_22_hosts : List String := [
  "the Adityas", "the Vasus", "the Rudras", "the two Ashvins", "the Maruts", "Brahma on a lotus seat",
  "the sages", "the celestial serpents", "the Sadhyas", "the Vishvedevas", "the Ushmapas", "the Gandharvas",
  "the Yakshas", "the demons", "the Siddhas"]

/-- 11.18, 11.37–40, 11.43: what Arjuna calls him. "Being and non-being" would need care beside 2.16, like 9.19.
"Supreme Abode" is *paraṁ dhāma*, as in 8.21 and 10.12; see `Ch08.highest_goal_if_krishnas_abode`. -/
def bg_11_18_titles : List String := [
  "the Unchanging", "the supreme One to be known", "the most perfect repository of this universe",
  "the Imperishable", "the Protector of the ever-existing religion", "the eternal Person",
  "the first Creator, even of Brahma", "the infinite One", "God of gods", "Abode of the universe",
  "the Immutable", "being and non-being, and what is beyond them", "the primal Deity", "the ancient Person",
  "the knower and the object of knowledge", "the supreme Abode",
  "air", "death", "fire", "the god of the waters", "the moon", "the Lord of creatures",
  "the great-grandfather", "All", "the Father of all beings", "the greatest Teacher"]

/-- 11.26, 11.34: those seen entering his mouths, and those "killed by Me". -/
def bg_11_26_warriors : List String := [
  "the sons of Dhritarashtra", "multitudes of rulers", "Bhishma", "Drona", "Karna", "our prominent warriors",
  "Jayadratha"]

/-- 11.48, 11.53: what does not show the form. -/
def bg_11_48_insufficient : List String := [
  "the Vedas and their study", "sacrifice", "gifts", "rituals", "severe austerities"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨11, 2, .arjuna, "I have heard from you of the origin and dissolution of beings, and of your glory."⟩,
  ⟨11, 3, .arjuna, "You are as you say; I wish to see your divine form."⟩,
  ⟨11, 5, .krishna, "Behold my forms by hundreds and thousands."⟩,
  ⟨11, 6, .krishna, "Behold the gods, and wonders never seen before."⟩,
  ⟨11, 9, .sanjaya, "Hari then showed Arjuna the supreme divine form."⟩,
  ⟨11, 10, .sanjaya, "It had many faces and eyes, ornaments and uplifted weapons."⟩,
  ⟨11, 11, .sanjaya, "It wore heavenly garlands, was infinite and had faces on all sides."⟩,
  ⟨11, 12, .sanjaya, "A thousand suns at once might be like its radiance."⟩,
  ⟨11, 14, .sanjaya, "Arjuna, filled with wonder, bowed and spoke."⟩,
  ⟨11, 15, .arjuna, "I see in your body the gods, the beings, Brahma, the sages and serpents."⟩,
  ⟨11, 16, .arjuna, "I see you with forms everywhere, without limit, middle or beginning."⟩,
  ⟨11, 17, .arjuna, "I see you crowned, with mace and disc, a mass of brilliance."⟩,
  ⟨11, 19, .arjuna, "The sun and moon are your eyes, and your brilliance heats the universe."⟩,
  ⟨11, 21, .arjuna, "Hosts of gods enter you, some in fear, and sages praise you."⟩,
  ⟨11, 22, .arjuna, "Gods, demons and perfected ones gaze at you in wonder."⟩,
  ⟨11, 23, .arjuna, "Seeing your immense form the creatures are terrified, and so am I."⟩,
  ⟨11, 25, .arjuna, "Seeing your terrible mouths I have lost my bearings; be gracious."⟩,
  ⟨11, 26, .arjuna, "Into you enter the sons of Dhritarashtra, the rulers and our warriors."⟩,
  ⟨11, 27, .arjuna, "They rush into your mouths, and some are caught between the teeth."⟩,
  ⟨11, 28, .arjuna, "As rivers run to the sea, these heroes enter your mouths."⟩,
  ⟨11, 29, .arjuna, "As moths fly into fire, creatures rush into your mouths."⟩,
  ⟨11, 30, .arjuna, "You devour all creatures, and your fierce rays scorch the world."⟩,
  ⟨11, 31, .arjuna, "Tell me who you are, so fierce; I do not understand your actions."⟩,
  ⟨11, 35, .sanjaya, "Trembling and afraid, Arjuna bowed and spoke again."⟩,
  ⟨11, 36, .arjuna, "Rightly the world delights in your praise, and demons flee."⟩,
  ⟨11, 37, .arjuna, "Why should they not bow to you, who are greater than all?"⟩,
  ⟨11, 39, .arjuna, "You are air, death, fire and the moon; salutations a thousand times."⟩,
  ⟨11, 41, .arjuna, "Not knowing your greatness, I called you friend."⟩,
  ⟨11, 42, .arjuna, "For every discourtesy, alone or before others, I beg pardon."⟩,
  ⟨11, 44, .arjuna, "Forgive me as a father a son, a friend a friend, a lover a beloved."⟩,
  ⟨11, 45, .arjuna, "I am delighted and afraid; show me your earlier form."⟩,
  ⟨11, 46, .arjuna, "I want to see you as before, crowned and with four hands."⟩,
  ⟨11, 49, .krishna, "Do not be afraid or bewildered; behold my earlier form again."⟩,
  ⟨11, 50, .sanjaya, "He showed his own form again and reassured the terrified one."⟩,
  ⟨11, 51, .arjuna, "Seeing your serene human form, I am calm and myself again."⟩,
  ⟨11, 52, .krishna, "This form is hard to see; even the gods always long to see it."⟩]

end Gita.Ch11
