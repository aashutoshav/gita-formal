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

/-!
# Chapter 12: Bhakti Yoga

Built on `Core.lean` and chapters 2 to 11, none of which is changed by it.

* `DevoteeVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_12_<verse>`.
* `Interp` holds one bridge: the "you" of 12.8–10 is anyone.
* `recorded` lists the verses kept as data. Here that is only Arjuna's question.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Attain", "reach" and "become" are read as
"then or later", as before.

**Words reused, because the Sanskrit is the same.**

* "The most perfect yogis" (*yuktatama*, 12.2) is `BestYogi`, the word of 6.47.
* "Even-minded" (*sama-buddhi*, 12.4) is `SeesSameness`, as in 6.9. "Engaged in the welfare of all beings" (12.4) is
  `DoesGoodToAll`, as in 5.25.
* "The unmanifest, the immutable" (12.1, 12.3) and "the Goal" (*gati*, 12.5) are the words of 8.21. So this is the
  second Unmanifest, `.supreme`, and reaching it is `AtHighestGoal`.
* "Dedicated all actions to Me" (12.6) is `OffersAll`, as in 3.30 and 9.27–28. "Works for Me" (12.10) too.
* "The yoga of practice" (*abhyāsa-yoga*, 12.9) is `Practices`, as in 8.8.
* "Dwell in Me" (12.8) is `AbidesInKrishna`, as in 9.29.
* "Dedicated his mind and intellect to Me" (12.14) is `MindOnKrishna`, as in 8.7.

**The English of the data.** No verse is missing a line. 12.3–4, 12.6–7, 12.13–14 and 12.18–19 are each one sentence
split in two.

* 12.17: "nor fret" is *na dveṣṭi*, "does not *hate*", as all the others have it. With "nor hanker" (*na kāṅkṣati*) it
  repeats 5.3 word for word, which the English hides.
* 12.16: "free from fear" is *gata-vyatha*, "free from *distress*". Fear is *bhaya*, and is in 12.15. "Has no desires" is
  *anapekṣa*, "expecting nothing, depending on nothing"; two of the others have "desires" or "wants".
* 12.10: "[Identify with Brahman.]" is commentary, and probably stands for "[Identity with Brahman.]". "By undertaking
  works for Me *as well*" is *api*, "*even* by".
* 12.1: the bracket on *samādhi* is commentary.
* 12.11: "and afterwards" is *tataḥ*, here "then". See `RenouncesResults`.
* 12.20: "which is indistinguishable from the virtues as stated above" is just *yathoktam*, "as stated".
* 12.18: "to all" in "attachment to all" is not in the Sanskrit.
* 12.2: "with steadfast devotion" is *nitya-yukta*, the word behind "constant steadfastness" in 7.17.
-/

namespace Gita.Ch12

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

/-! ## Vocabulary -/

/-- What 12.12 ranks. They are ways of practice, not persons; see
`the_knowledge_of_12_12_is_not_ranked_by_persons`.

**Accepted by the project author.** -/
inductive Rung | practice | knowledge | meditation | renunciationOfResults
  deriving DecidableEq, Repr

/-- Marks of 12.13–19 for which no earlier chapter has a word. The others are found in the structures below. They are
names only: nothing is said about what each amounts to.

**Accepted by the project author.** -/
inductive Trait
  | hatesNone | friendly | compassionate | forgiving | firmConviction             -- 12.13–14
  | disturbsNoOne | undisturbedByTheWorld | noJoy | noImpatience                  -- 12.15, 12.17
  | pure | dexterous | impartial | renouncedUndertakings                          -- 12.16
  | sameInHonor | sameInPraise | silent | contentWithAnything | homeless          -- 12.18–19
  deriving DecidableEq, Repr

class DevoteeVocab [World] where
  /-- Meditates on that Unmanifest (12.1, 12.3). -/
  MeditatesOn : Person → Unmanifest → Time → Prop
  /-- Krishna has become the person's deliverer from the sea of the world, "fraught with death" (12.7). It does not mean
  partiality, nor that he is a real agent; see `delivering_is_not_partiality` and `the_deliverer_is_not_an_agent`.

  **Accepted by the project author.** -/
  DeliveredByKrishna : Person → Time → Prop
  /-- Has attained perfection (*siddhi*, 12.10). What it consists in is not said here. It is not linked to attaining
  Krishna, because 18.50 speaks of one who has *siddhi* and then attains Brahman.

  **Accepted by the project author.** -/
  Perfected : Person → Time → Prop
  /-- `Surpasses x y`: `x` is ranked immediately above `y` (12.12). -/
  Surpasses : Rung → Rung → Prop
  /-- Has that mark (12.13–19). -/
  HasTrait : Person → Trait → Time → Prop
  /-- Seeks, or follows, the "nectar in the form of virtue" that 12.13–19 have described (12.20). It does not mean having
  all the marks already; see `the_marks_are_not_required`.

  **Accepted by the project author.** -/
  FollowsNectar : Person → Time → Prop
  /-- Is very dear to Krishna (12.20). -/
  VeryDear : Person → Time → Prop

export DevoteeVocab (MeditatesOn DeliveredByKrishna Perfected Surpasses HasTrait FollowsNectar VeryDear)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]

/-- 12.3–4: meditates on the immutable Unmanifest, with all the organs controlled, even-minded, engaged in the welfare of
all beings. "*By* fully controlling …" makes these conditions, so all are kept.

**Accepted by the project author.** -/
structure UnmanifestMeditator (p : Person) (t : Time) : Prop where
  meditates : MeditatesOn p .supreme t
  controlled : SensesControlled p t
  even : SeesSameness p t
  good : DoesGoodToAll p t

/-- 12.6–7: has dedicated all actions to Krishna and meditates on him alone, with the mind absorbed in him. "Accepted Me as
the supreme" is not encoded separately.

**Accepted by the project author.** -/
structure AbsorbedInKrishna (p : Person) (t : Time) : Prop where
  dedicated : OffersAll p t
  sole : SoleDevotion p t
  mind : MindOnKrishna p t

/-- 12.11: with the mind controlled, has renounced the results of all works. "Resort to the Yoga for Me and afterwards" is
left out. In the Sanskrit "resorting to My yoga" is a participle: it can belong to the advice (as three others have it),
or to what one is unable to do ("even this—that is, take refuge in My Yoga", Adidevananda). Only the data's English makes
it a separate first step. 12.12 ascribes the peace to the renunciation alone.

**Accepted by the project author.** -/
structure RenouncesResults (p : Person) (t : Time) : Prop where
  controlled : MindControlled p t
  no_result : ∀ a, ¬ SeeksResult p a t

/-- 12.13–14. "No concept of 'mine' and no sense of egoism" are the words of 2.71. "Ever content" is read as content in the
Self, as in 4.20; "self-control" as in 5.25. "A yogi" is read as one who practices, as in 8.25; that he also has yoga follows,
see `bg_12_14`.

**Accepted by the project author.** -/
structure FriendOfAll (p : Person) (t : Time) : Prop where
  hates_none : HasTrait p .hatesNone t
  friendly : HasTrait p .friendly t
  compassionate : HasTrait p .compassionate t
  no_mine : ¬ MeAndMine p t
  no_egoism : ¬ Proud p t
  same : EvenIn p .happinessSorrow t
  forgiving : HasTrait p .forgiving t
  content : ContentInSelf p t
  yogi : Practices p t
  controlled : SensesControlled p t
  firm : HasTrait p .firmConviction t
  mind : MindOnKrishna p t
  devoted : DevotionVocab.Devoted p t

/-- 12.15. "Anxiety" (*udvega*) is the perturbation of 2.56. This is the one sentence that does not mention devotion.

**Accepted by the project author.** -/
structure Untroubled (p : Person) (t : Time) : Prop where
  disturbs_no_one : HasTrait p .disturbsNoOne t
  undisturbed : HasTrait p .undisturbedByTheWorld t
  no_joy : HasTrait p .noJoy t
  no_impatience : HasTrait p .noImpatience t
  fearless : ¬ Fearful p t
  no_anxiety : ¬ Perturbed p t

/-- 12.16. "Has no desires" follows the English. "Free from fear" is *gata-vyatha*, and is read as not being tormented, which
is the same root in 2.15.

**Accepted by the project author.** -/
structure Detached (p : Person) (t : Time) : Prop where
  no_desire : ∀ o, ¬ Desires p o t
  pure : HasTrait p .pure t
  dexterous : HasTrait p .dexterous t
  impartial : HasTrait p .impartial t
  no_distress : ∀ c, ¬ Tormented p c t
  renounced : HasTrait p .renouncedUndertakings t
  devoted : DevotionVocab.Devoted p t

/-- 12.17. "Nor fret … nor hanker" is *na dveṣṭi … na kāṅkṣati*, "neither hates nor craves", which 5.3 calls constant
renunciation, so `ConstantRenouncer` is reused. "Gives up both good and bad" has the words of 2.57, neither welcoming the one
nor rejecting the other.

**Accepted by the project author.** -/
structure BeyondGoodAndBad (p : Person) (t : Time) : Prop where
  no_joy : HasTrait p .noJoy t
  no_hate_no_craving : ConstantRenouncer p t
  no_grief : ∀ e, ¬ Grieves p e t
  gives_up : EvenIn p .goodBad t
  devoted : DevotionVocab.Devoted p t

/-- 12.18–19. "The same towards friend and foe" is the sameness of 6.9, whose list has both. Cold, heat, happiness and sorrow
are read as in 6.7, which has the same phrase. "Steadfast-minded" (*sthira-mati*) is the steady wisdom of 2.54–72.

**Accepted by the project author.** -/
structure SameToAll (p : Person) (t : Time) : Prop where
  friend_and_foe : SeesSameness p t
  honor : HasTrait p .sameInHonor t
  cold_and_heat : ∀ c, ¬ Tormented p c t
  joy_and_sorrow : EvenIn p .happinessSorrow t
  unattached : ∀ o, ¬ AttachedTo p o t
  praise : HasTrait p .sameInPraise t
  silent : HasTrait p .silent t
  content : HasTrait p .contentWithAnything t
  homeless : HasTrait p .homeless t
  steady : Steady p t
  devoted : DevotionVocab.Devoted p t

/-! ## Textual premises -/

class Textual : Prop where
  -- Two kinds of worshippers
  /-- 12.2: those who meditate on Me, their minds fixed on Me, devoted and with supreme faith, are the most perfect yogis.
  6.47 said it of those who have yoga; here that is not required. "With steadfast devotion" (*nitya-yukta*) follows the
  English, as in 9.14. That faith is "supreme" is not encoded.

  **Accepted by the project author.** -/
  bg_12_2 : ∀ p t, MindOnKrishna p t → DevotionVocab.Devoted p t → Faithful p t → BestYogi p t
  /-- 12.3–4: those who meditate on the Unmanifest, controlled, even-minded and doing good to all, attain Me. ("Me *alone*"
  is not encoded.)

  **Accepted by the project author.** -/
  bg_12_4 : ∀ p t, UnmanifestMeditator p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  /-- 12.5: the Goal, which is the Unmanifest, is attained by them. "With difficulty" and "greater struggle" are not encoded;
  see `desire_bars_the_unmanifest` for what can be shown. The conditions are those of 12.3–4.

  **Accepted by the project author.** -/
  bg_12_5 : ∀ p t, UnmanifestMeditator p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'
  /-- 12.6–7: for those absorbed in Me, who dedicate all actions to Me, I become the deliverer from the sea of the world.
  To be delivered from it is to be released. "Without delay" is read as "then or later", like "soon" in 9.31 and "without
  delay" in 5.6; see `bg_12_7_if_without_rebirth`.

  **Accepted by the project author.** -/
  bg_12_7 : ∀ p t, AbsorbedInKrishna p t → ∃ t', t ≼ t' ∧ DeliveredByKrishna p t' ∧ Released p t'
  -- The ladder. Said to Arjuna
  /-- 12.8: fix the mind on Me alone, and hereafter you will dwell in Me alone. Read as: with the mind on him constantly
  (12.9, "steadily"), he comes to dwell in him, and for good.

  **Accepted by the project author.** -/
  bg_12_8 : ∀ t, (∀ t', t ≼ t' → MindOnKrishna arjuna t') →
    ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → AbidesInKrishna arjuna u
  /-- 12.10: if you cannot practice, be intent on works for Me; by them you will attain perfection.

  **Accepted by the project author.** -/
  bg_12_10 : ∀ t, OffersAll arjuna t → ∃ t', t ≼ t' ∧ Perfected arjuna t'
  -- 12.12, which states no addressee
  /-- 12.12: Knowledge is superior to practice.

  **Accepted by the project author.** -/
  bg_12_12_knowledge : Surpasses .knowledge .practice
  /-- 12.12: meditation surpasses knowledge.

  **Accepted by the project author.** -/
  bg_12_12_meditation : Surpasses .meditation .knowledge
  /-- 12.12: the renunciation of the results of works surpasses meditation.

  **Accepted by the project author.** -/
  bg_12_12_renunciation : Surpasses .renunciationOfResults .meditation
  /-- 12.12: from renunciation, peace follows *immediately*. "Renunciation" is that of 12.11, with the mind controlled.
  "Immediately" is read as: at once.

  **Accepted by the project author.** -/
  bg_12_12_peace : ∀ p t, RenouncesResults p t → Peaceful p t
  -- Those dear to Krishna
  /-- 12.13–14: he who has these marks is dear to Me.

  **Accepted by the project author.** -/
  bg_12_14 : ∀ p t, FriendOfAll p t → DearToKrishna p t
  /-- 12.15: he, too, is dear. The verse does not mention devotion, so none is required.

  **Accepted by the project author.** -/
  bg_12_15 : ∀ p t, Untroubled p t → DearToKrishna p t
  /-- 12.16: such a devotee is dear to Me.

  **Accepted by the project author.** -/
  bg_12_16 : ∀ p t, Detached p t → DearToKrishna p t
  /-- 12.17: he is dear to Me.

  **Accepted by the project author.** -/
  bg_12_17 : ∀ p t, BeyondGoodAndBad p t → DearToKrishna p t
  /-- 12.18–19: he is dear to Me.

  **Accepted by the project author.** -/
  bg_12_19 : ∀ p t, SameToAll p t → DearToKrishna p t
  /-- 12.20: those devotees who with faith seek this nectar are *very* dear to Me. "Accept Me as the supreme Goal" is read as
  describing them. Very dear is also dear.

  **Accepted by the project author.** -/
  bg_12_20 : ∀ p t, DevotionVocab.Devoted p t → Faithful p t → FollowsNectar p t →
    VeryDear p t ∧ DearToKrishna p t

/-- What 12.8 and 12.10 promise, as a statement about one person. 12.9 is advice and promises nothing; see `bg_12_9`. -/
structure Ladder (p : Person) : Prop where
  mind : ∀ t, (∀ t', t ≼ t' → MindOnKrishna p t') → ∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → AbidesInKrishna p u
  works : ∀ t, OffersAll p t → ∃ t', t ≼ t' ∧ Perfected p t'

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- 12.8 and 12.10 say "you", to Arjuna. For him the end is certain anyway (`Ch07.arjuna_will_be_released`), so a ladder for those
  who are "unable" says little unless it is meant for others too. This reads "you" as anyone, as
  `interp_2_47_universal` did for 2.47.

  **Accepted by the project author.** -/
  interp_bg_12_you_is_anyone : Ladder arjuna → ∀ p, Ladder p

open Ch02.Textual Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Ch11.Textual Textual

/-! ## Block 1: Krishna or the Unmanifest (12.1–12.5) -/

/-- 12.2, "the most perfect yogis" (*yuktatama*, "most *yukta*"). If this meant that they already have yoga (*yukta*), whoever
meditates on Krishna with faith would be free of desire and released at once, and 12.7 would leave nothing to deliver them
from. Not a contradiction. So `BestYogi` is not said to imply `Disciplined`. Uses `Ch06.yogi_is_released`. -/
theorem bg_12_2_if_already_yogis [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual]
    (stronger : ∀ p t, BestYogi p t → Disciplined p t) (p : Person) (t : Time) (m : MindOnKrishna p t)
    (d : DevotionVocab.Devoted p t) (f : Faithful p t) : (∀ o, ¬ Desires p o t) ∧ Released p t :=
  let ⟨n, _, _, r, _⟩ := yogi_is_released p t (stronger p t (bg_12_2 p t m d f))
  ⟨n, r⟩

/-- 12.3 describes the Unmanifest as all-pervasive, unmanifest, constant, immovable and unchanging. 2.24–25 use the same words
of the Self. So these marks fit every Self, and 12.3 does not say *which* Reality is meant. Compare
`Ch08.bg_8_20_fits_every_self`. Uses `bg_2_24_omnipresent`, `bg_2_25_unmanifest`, `bg_2_23` and `Ch02.bg_2_20_eternal`.
Bridge: `interp_2_12_generalizes`. -/
theorem bg_12_3 [Ch02.Textual] [Ch02.Interp] (a : Atman) :
    Omnipresent a ∧ (∀ t, ¬ ManifestAt (.atman a) t) ∧ Eternal (.atman a) ∧ ∀ i, ¬ Affects i (.atman a) :=
  ⟨bg_2_24_omnipresent a, bg_2_25_unmanifest a, bg_2_20_eternal a, fun i => bg_2_23 i a⟩

/-- 12.4–5: those who meditate on the Unmanifest attain Krishna, and reach the supreme Goal. They are in fact released already,
since they are even-minded (5.19). That reaching the Goal *is* attaining Krishna is still not said; see
`Ch08.highest_goal_if_krishnas_abode`. Uses `Ch05.bg_5_19`. -/
theorem bg_12_4 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (h : UnmanifestMeditator p t) :
    Released p t ∧ (∃ t', t ≼ t' ∧ AttainsKrishna p t') ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' :=
  ⟨(Ch05.bg_5_19 p t h.even).1, Textual.bg_12_4 p t h, bg_12_5 p t h⟩

/-- 12.5, "the struggle is greater": the logic has no degrees of difficulty, but the two paths do not ask for the same. Nobody
who still desires anything can meet the conditions of 12.4, because its control of the organs excludes desire. The
conditions of 12.6–7 can be met by someone who still desires; see `Model.deliverance_model`. Uses `Ch03.bg_3_41`. -/
theorem desire_bars_the_unmanifest [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time)
    (d : ∃ o, Desires p o t) : ¬ UnmanifestMeditator p t :=
  fun h => let ⟨o, w⟩ := d
  (bg_3_41 p t h.controlled).1 o w

/-- 12.1 asks which of two groups is better, but they are not closed to each other: one who meditates on the Unmanifest as in
12.4, and is of virtuous deeds, adores Krishna as well (7.28). So 12.2 does not rank such a person below the devotees.
Uses `bg_5_19` and `Ch07.brahman_brings_devotion`. Bridge: `interp_disciplined_is_yoga`. -/
theorem the_two_groups_meet [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual] [Ch07.Textual] (p : Person) (t : Time)
    (h : UnmanifestMeditator p t) (v : VirtuousDeeds p t) : DevotionVocab.Devoted p t :=
  (brahman_brings_devotion p t v (Ch05.Textual.bg_5_19 p t h.even)).1

/-! ## Block 2: the deliverer (12.6–12.8) -/

/-- 12.6–7: Krishna delivers those absorbed in him. That they attain him and are released was known from 7.23, for every
devotee. New is that *he* delivers them, and that this release needs no bridge. Uses `bg_7_23_devotees`. -/
theorem bg_12_7 [Ch07.Textual] [Textual] (p : Person) (t : Time) (h : AbsorbedInKrishna p t) :
    (∃ t', t ≼ t' ∧ DeliveredByKrishna p t' ∧ Released p t') ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  ⟨Textual.bg_12_7 p t h, bg_7_23_devotees p t h.sole.devoted⟩

/-- What a stronger reading of "without delay" would give: no birth in between. Then whoever dies absorbed in Krishna is
released there and then. Not adopted; compare the same question at 8.5, `Ch08.bg_8_5_if_straight`. Uses
`Ch08.no_return_is_release`. -/
theorem bg_12_7_if_without_rebirth [Ch02.Textual] [Ch08.Textual]
    (stronger : ∀ p t, AbsorbedInKrishna p t → ¬ Returns p t) (p : Person) (t : Time)
    (h : AbsorbedInKrishna p t) (e : AtLifesEnd p t) : Released p t :=
  (no_return_is_release p t (.inl e)).2 (stronger p t h)

/-- 12.7, "I become the deliverer", against 9.29, "I am impartial": delivering them is not partiality. Uses
`bg_9_29_impartial`. Compare `Ch10.grace_is_not_partiality`. -/
theorem delivering_is_not_partiality [Ch09.Textual] [Textual]
    (misreading : ∀ p t, DeliveredByKrishna p t → Favored p t) : ¬ ∃ p t, AbsorbedInKrishna p t :=
  fun ⟨p, t, h⟩ => let ⟨t', _, d, _⟩ := Textual.bg_12_7 p t h
  (bg_9_29_impartial p t').2 (misreading p t' d)

/-- 12.7 against 4.13, "know Me to be non-agentive": Krishna delivers without being a real agent. Uses
`bg_4_13_non_agent`. Compare `Ch07.origin_is_not_agency`. -/
theorem the_deliverer_is_not_an_agent [Ch04.Textual] [Textual]
    (misreading : ∀ p t, DeliveredByKrishna p t → ∃ a, ReallyDoes krishna a t) :
    ¬ ∃ p t, AbsorbedInKrishna p t :=
  fun ⟨p, t, h⟩ => let ⟨t', _, d, _⟩ := Textual.bg_12_7 p t h
  let ⟨a, r⟩ := misreading p t' d
  bg_4_13_non_agent a t' r

/-- 12.8, "you will dwell in Me", against 9.5, "neither do the beings dwell in Me". 9.5 is about beings, read as bodies; this
is about the person. If a person's dwelling in Krishna made the body dwell in him, no one with a body could. Uses
`bg_9_5_dwell`. Compare `Ch09.being_in_krishna_is_not_dwelling_there`. -/
theorem dwelling_in_me_is_not_9_5 [Ch09.Textual]
    (misreading : ∀ p b t, AbidesInKrishna p t → Wears p b t → DwellsInKrishna (.body b)) :
    ¬ ∃ p b t, AbidesInKrishna p t ∧ Wears p b t :=
  fun ⟨p, b, t, a, w⟩ => bg_9_5_dwell b (misreading p b t a w)

/-! ## Block 3: the ladder (12.8–12.12) -/

/-- 12.8 and 12.10 for anyone. Bridge: `interp_bg_12_you_is_anyone`. -/
theorem ladder [Textual] [Interp] (p : Person) : Ladder p :=
  Interp.interp_bg_12_you_is_anyone ⟨bg_12_8, bg_12_10⟩ p

/-- 12.8, for anyone: with the mind constantly on Krishna one comes to dwell in him for good, and is released after death.
9.29 gave the dwelling to devotees, for as long as they adore him; here it lasts. Uses `Ch08.bg_8_5`.
Bridges: `interp_bg_12_you_is_anyone`, `interp_bg_4_attaining_releases`. -/
theorem bg_12_8 [Ch04.Interp] [Ch08.Textual] [Textual] [Interp] (p : Person) (t : Time)
    (m : ∀ t', t ≼ t' → MindOnKrishna p t') :
    (∃ t', t ≼ t' ∧ ∀ u, t' ≼ u → AbidesInKrishna p u) ∧
      ∀ t', t ≼ t' → AtLifesEnd p t' → ∃ u, t' ≼ u ∧ AttainsKrishna p u ∧ Released p u :=
  ⟨(ladder p).mind t m, fun t' l e => bg_8_5 p t' e (m t' l)⟩

/-- 12.9: whoever cannot yet keep the mind on Krishna should *seek* to attain him through the yoga of practice. That is advice,
and the verse does not say that practice alone gets there. What is proved is 8.8 with a delayed start: *if* whoever practices
constantly comes to a time from which the mind no longer strays from Krishna, he attains him, and by the bridge is released. That
practice brings that steadiness is not claimed. An earlier version had a premise that constant practice always attains him. Corrected at the project
author's decision, after the comparison with the seven translators. Uses `bg_8_8`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_12_9 [Ch04.Interp] [Ch08.Textual] (p : Person) (t : Time)
    (h : ∀ t', t ≼ t' → Practices p t') (s : ∃ u, t ≼ u ∧ ∀ v, u ≼ v → MindOnKrishna p v) :
    ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  let ⟨u, l, m⟩ := s
  let ⟨t', l', a⟩ := bg_8_8 p u fun v lv => ⟨h v (Sorts.le_trans l lv), m v lv⟩
  ⟨t', Sorts.le_trans l l', a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩

/-- 12.10, for Arjuna: working for Krishna brings perfection, and by 9.28 also brings him to Krishna and to release. For others
only the perfection is claimed. Uses `Ch09.bg_9_28`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_12_10 [Ch04.Interp] [Ch09.Textual] [Textual] (t : Time) (o : OffersAll arjuna t) :
    (∃ t', t ≼ t' ∧ Perfected arjuna t') ∧ ∃ t', t ≼ t' ∧ AttainsKrishna arjuna t' ∧ Released arjuna t' :=
  let ⟨_, l, _, u, l', a, r⟩ := Ch09.bg_9_28 t o
  ⟨Textual.bg_12_10 t o, u, Sorts.le_trans l l', a, r⟩

/-- 12.11–12: the last rung is not the lowest. Whoever renounces the results with a controlled mind is at peace at once, and
so by 2.66 meditative and disciplined, without desire, and released. This agrees with 6.1–2 (`Ch06.bg_6_1`), and with 12.12's
ranking. Uses `bg_2_66_peace`, `bg_2_66_meditation` and `Ch06.yogi_is_released`. -/
theorem bg_12_12 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time)
    (r : RenouncesResults p t) :
    Peaceful p t ∧ Meditative p t ∧ Disciplined p t ∧ (∀ o, ¬ Desires p o t) ∧ Released p t :=
  have q := bg_12_12_peace p t r
  have m := Classical.byContradiction fun n => bg_2_66_peace p t n q
  have d := Classical.byContradiction fun n => bg_2_66_meditation p t n m
  let ⟨n, _, _, l, _⟩ := yogi_is_released p t d
  ⟨q, m, d, n, l⟩

/-- `Outranks x y`: `x` is above `y`, by one or more steps of 12.12. -/
inductive Outranks : Rung → Rung → Prop
  | direct {x y} : Surpasses x y → Outranks x y
  | step {x y z} : Surpasses x y → Outranks y z → Outranks x z

/-- 12.12: the renunciation of results is above meditation, knowledge and practice. -/
theorem bg_12_12_ranking [Textual] (x : Rung) (n : x ≠ .renunciationOfResults) :
    Outranks .renunciationOfResults x := by
  have m : Outranks .renunciationOfResults .meditation := .direct bg_12_12_renunciation
  have k : Outranks .renunciationOfResults .knowledge :=
    .step bg_12_12_renunciation (.direct bg_12_12_meditation)
  cases x
  · exact .step bg_12_12_renunciation (.step bg_12_12_meditation (.direct bg_12_12_knowledge))
  · exact k
  · exact m
  · exact absurd rfl n

/-- 12.12 against 4.33 and 4.38, "nothing purifying here comparable to Knowledge". They fit: ranking the renunciation of results first
does not set it against Knowledge, for it is karma-yoga, provided one is not inclined to inaction; and *if* karma-yoga kept up
perfects one in yoga (`perfects`, which no verse here says), then by 4.38 it brings Knowledge. Uses `bg_4_38`. -/
theorem renouncing_results_brings_knowledge_if [Ch02.Textual] [Ch02.Interp] [Ch04.Textual] [Textual] (p : Person)
    (t : Time) (r : ∀ t', t ≼ t' → RenouncesResults p t') (n : ∀ t', t ≼ t' → ¬ InclinedToInaction p t')
    (perfects : (∀ t', t ≼ t' → KarmaYoga p t') → ∃ t', t ≼ t' ∧ PerfectedInYoga p t') :
    ∃ t', t ≼ t' ∧ HasKnowledge p t' :=
  have ⟨v, m, q⟩ := perfects fun u l =>
    have q := bg_12_12_peace p u (r u l)
    have d : Disciplined p u := Classical.byContradiction fun n => bg_2_66_peace p u (bg_2_66_meditation p u n) q
    ⟨Ch02.Interp.interp_disciplined_is_yoga p u d, (r u l).no_result, n u l⟩
  let ⟨t', l, h⟩ := bg_4_38 p v q
  ⟨t', Sorts.le_trans m l, h⟩

/-- 12.12 ranks ways of practice, not persons. Suppose "renunciation of results surpasses knowledge" meant that whoever seeks no
results is above whoever has the Knowledge of 4.34–39. The devoted man of Knowledge himself seeks no results (7.17, 6.2), so
he would be above himself. Uses `Ch07.bg_7_17` and `Ch06.yogi_is_released`. Compare
`Ch07.those_of_knowledge_are_not_the_knowers`. -/
theorem the_knowledge_of_12_12_is_not_ranked_by_persons [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual]
    [Ch06.Textual] [Ch06.Interp] [Ch07.Textual] [Textual]
    (Above : Person → Person → Prop) (irreflexive : ∀ p, ¬ Above p p)
    (misreading : Outranks .renunciationOfResults .knowledge → ∀ p q t, (∀ a, ¬ SeeksResult p a t) →
      HasKnowledge q t → Above p q) : ¬ ∃ p t, DevotionVocab.Devoted p t ∧ HasKnowledge p t :=
  fun ⟨p, t, d, k⟩ =>
    have y := (Ch07.bg_7_17 p t d k).2.1
    irreflexive p (misreading (bg_12_12_ranking _ nofun) p p t (yogi_is_released p t y).2.1 k)

/-! ## Block 4: those dear to Krishna (12.13–12.20) -/

/-- 12.13–14: he is dear to Krishna, and already has yoga and is released, since his senses are controlled. Uses
`Ch06.bg_6_8` and `Ch06.yogi_is_released`. -/
theorem bg_12_14 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time)
    (h : FriendOfAll p t) : DearToKrishna p t ∧ Disciplined p t ∧ Released p t :=
  have d := (bg_6_8 p t h.controlled).1
  ⟨Textual.bg_12_14 p t h, d, (yogi_is_released p t d).2.2.2.1⟩

/-- 12.17: he is dear to Krishna, and as one who "neither hates nor craves" (5.3) he is released already. Uses
`Ch06.constant_renouncer_is_released`. -/
theorem bg_12_17 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time)
    (h : BeyondGoodAndBad p t) : DearToKrishna p t ∧ Released p t :=
  ⟨Textual.bg_12_17 p t h, (constant_renouncer_is_released p t h.no_hate_no_craving).2.1⟩

/-- 12.18–19: he is dear to Krishna, and as one of steady wisdom he is released already. Uses `Ch03.steady_is_released`. -/
theorem bg_12_19 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (p : Person) (t : Time)
    (h : SameToAll p t) : DearToKrishna p t ∧ Released p t :=
  ⟨Textual.bg_12_19 p t h, (steady_is_released p t h.steady).2⟩

/-- 12.13, "not hateful towards any creature", and 11.34, "Fight!". Hating no one does not forbid fighting. More than that: if
the battle falls to Arjuna and he has the marks of 12.13–14, he *does* fight, because refusing would come from desire. Uses
`Ch03.refusal_is_desire` and `Ch06.bg_6_8`. -/
theorem hating_none_he_fights [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (t : Time)
    (oc : Occasion arjuna battle t) (h : FriendOfAll arjuna t) :
    HasTrait arjuna .hatesNone t ∧ Performs arjuna battle t :=
  ⟨h.hates_none, Classical.byContradiction fun n =>
    let ⟨o, w⟩ := refusal_is_desire t oc n
    (bg_6_8 arjuna t h.controlled).2 o w⟩

/-- 12.16, "has renounced every undertaking": so has Arjuna, if he has these marks, and yet he fights. Uses
`Ch03.refusal_is_desire`. -/
theorem undertakings_renounced_he_fights [Ch02.Textual] [Ch03.Textual] [Textual] (t : Time)
    (oc : Occasion arjuna battle t) (h : Detached arjuna t) :
    DearToKrishna arjuna t ∧ HasTrait arjuna .renouncedUndertakings t ∧ Performs arjuna battle t :=
  ⟨bg_12_16 arjuna t h, h.renounced, Classical.byContradiction fun n =>
    let ⟨o, w⟩ := refusal_is_desire t oc n
    h.no_desire o w⟩

/-- 12.16 against 3.5: if renouncing every undertaking meant performing no act, nobody could do it. Uses `bg_3_5`. Compare
`Ch05.renunciation_is_not_inaction`. What it does mean is left open; 14.25 repeats the phrase. -/
theorem renouncing_undertakings_is_not_inaction [Ch03.Textual]
    (misreading : ∀ p t, HasTrait p .renouncedUndertakings t → ∀ a, ¬ Performs p a t) :
    ¬ ∃ p t, HasTrait p .renouncedUndertakings t :=
  fun ⟨p, t, h⟩ => let ⟨a, d⟩ := bg_3_5 p t
  misreading p t h a d

/-- 12.18–19: with the battle before him, an Arjuna of these marks fights, wins, and enjoys the earth (11.33). So "homeless"
cannot mean, for him, having no realm, or he could never have these marks when the battle comes. Uses
`Ch03.refusal_is_desire` and `Ch11.bg_11_33`. Bridge: `interp_2_55_marks`. -/
theorem homeless_is_not_without_a_kingdom [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch11.Textual]
    (misreading : ∀ p t, HasTrait p .homeless t → ¬ EnjoysEarth p) :
    ¬ ∃ t, Occasion arjuna battle t ∧ SameToAll arjuna t :=
  fun ⟨t, oc, h⟩ =>
    have f : Performs arjuna battle t := Classical.byContradiction fun n =>
      let ⟨o, w⟩ := refusal_is_desire t oc n
      (Ch02.Interp.interp_2_55_marks arjuna t h.steady).1 o w
    misreading arjuna t h.homeless (Ch11.bg_11_33 t f).2

/-- 12.13–19 say who *is* dear, not that nobody else is. If being dear required such marks, and so freedom from desire, then the
faithful devotees of 12.20, who still *seek* this nectar, would be free of desire already. Not a contradiction, but it would
leave them nothing to seek; `Model.seeker_is_very_dear_model` has one who still desires. -/
theorem the_marks_are_not_required [Textual]
    (stronger : ∀ p t, DearToKrishna p t → ∀ o, ¬ Desires p o t) (p : Person) (t : Time)
    (d : DevotionVocab.Devoted p t) (f : Faithful p t) (h : FollowsNectar p t) : ∀ o, ¬ Desires p o t :=
  stronger p t (bg_12_20 p t d f h).2

/-- 12.15 and 12.20, "dear" and "very dear", against 9.29, "none dear": neither is partiality. Whoever has the marks is dear,
whoever it may be. Uses `bg_9_29_impartial`. Compare `Ch09.none_dear_is_not_7_17`. -/
theorem very_dear_is_not_partiality [Ch09.Textual] [Textual]
    (misreading : ∀ p t, DearToKrishna p t ∨ VeryDear p t → Favored p t) :
    ¬ ∃ p t, Untroubled p t ∨ (DevotionVocab.Devoted p t ∧ Faithful p t ∧ FollowsNectar p t) := by
  rintro ⟨p, t, h | ⟨d, f, h⟩⟩
  · exact (bg_9_29_impartial p t).2 (misreading p t (.inl (bg_12_15 p t h)))
  · exact (bg_9_29_impartial p t).2 (misreading p t (.inr (bg_12_20 p t d f h).1))

/-! ## Verses recorded as data -/

/-- 12.3: how the Unmanifest is described. -/
def bg_12_3_marks : List String := [
  "the immutable", "the indefinable", "the unmanifest", "all-pervasive", "incomprehensible", "unchanging", "immovable",
  "constant"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨12, 1, .arjuna, "Who are the best knowers of yoga: your devotees, or those who meditate on the Unmanifest?"⟩]

end Gita.Ch12
