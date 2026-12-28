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
import Gita.Ch15
import Gita.Ch16

/-!
# Chapter 17: Śraddhā-Traya-Vibhāga Yoga

Built on `Core.lean` and chapters 2 to 16, none of which is changed by it.

* `FaithVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_17_<verse>`. This chapter needs no interpretive bridge.
* What makes a sacrifice, an austerity or a gift sattvic, rajasic or tamasic (17.11–13, 17.17–22) is a *definition*, not a premise: the verses say what the
  three names mean. A list is read whole, so a mixed case falls under none of the three. **Accepted by the project author.**
* `recorded` lists the verses kept as data. The foods of 17.8–10 are data too (`foods`).

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Then or later" is read as before.

**17.1 stays open, by decision of the project author.** Arjuna asks about those who have cast scripture aside (*śāstra-vidhim utsṛjya*, the very words of 16.23) but sacrifice with faith. This file
encodes only what the verses say. Of those among them who desire nothing it says nothing. See Block 1, and `Model.scripture_question_is_open`.

**The faith of 17.2–3 is not the faith of chapter 4.** By 17.3 *everyone* has the faith that goes with his nature. But 4.40, 17.13 and 17.28 speak of people without
faith. So `FaithOf` is a word of its own, and `Faithful` keeps its meaning: having faith, rather than having a faith. See `if_every_faith_were_faithful`.

**Words reused, because the Sanskrit is the same.**

* Purity (*śauca*), rectitude (*ārjava*), non-injury (*ahiṁsā*), truth (*satya*), study (*svādhyāya*), silence (*mauna*, as *maunin* in 12.19) are the traits, marks and
  qualities of 12.13–19, 13.8 and 16.1–2. Self-restraint (*ātma-vinigraha*) is `SensesControlled`, as in 13.8. Serenity of mind (*manaḥ-prasāda*) is `Serene`, the
  *prasāda* of 2.64–65.
* Ostentation (*dambha*) is the lack of the mark `unpretentious`, as in 16.4. Egoism (*ahaṁkāra*) is `Proud`, as in 2.71 and 13.9.
* "Not seeking the result" (*aphalākāṅkṣin*, *anabhisandhāya phalam*) is the lack of `SeeksResult`, of that one act. "Om" is `UttersOm` (8.13).
* A deluded notion (*mūḍha-grāha*, 17.19) is a false notion (*asad-grāha*) held in delusion, as in 16.10.

**The English of the data.**

* 17.1: "ignoring" is *utsṛjya*, "having *cast aside*", as in 16.23; "distribute wealth, etc. in honour of gods and others" is added.
* 17.3: "as the dominant factor" is added.
* 17.5: "passion, attachment, and strength" is *kāma-rāga-bala*, better "the *force* of *desire* and attachment"; "pride" is *ahaṁkāra*, "*egoism*".
* 17.6: "all the organs" is *bhūta-grāma*, "the aggregate of the *elements*"; "non-discriminating" is *acetasaḥ*, "*senseless*"; "conviction" is *niścaya*, "*resolve*".
* 17.7: "Food, which is dear to all, is of three kinds" is "the food *dear to each* is threefold".
* 17.10: "not properly cooked" is *yāta-yāma*, "*past its time*"; *ucchiṣṭa*, "*left over by others*", is missing.
* 17.17: "self-controlled" is *yukta*, here "*steadfast, collected*". 17.18: "earning a name" is *satkāra*, "being *received with respect*"; "belonging to this world" is
  *iha*, "*here*".
* 17.19: "with a foolish intent" is *mūḍha-grāheṇa*, "out of a *deluded notion*".
* 17.26: "something coming into being and someone becoming good" is *sad-bhāve sādhu-bhāve ca*, "in the sense of *being real* and of *being good*". See `bg_17_26`.
* 17.28: "of no avail" is *asat*, "*not sat*", the plain denial of the word explained in 17.26–27.
-/

namespace Gita.Ch17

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
open Gita.Ch15 hiding Textual Interp recorded
open Gita.Ch16 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- Those to whom people sacrifice (17.4). Krishna is not in the list. -/
inductive Recipient | gods | yakshas | rakshasas | ghosts | spirits
  deriving DecidableEq, Repr

/-- Whose sacrifice that is: the sattvic to the gods, the rajasic to yakshas and rakshasas, the tamasic to ghosts and hosts of spirits (17.4). -/
def kindOf : Recipient → Guna
  | .gods => .sattva
  | .yakshas | .rakshasas => .rajas
  | .ghosts | .spirits => .tamas

/-- The fourteen parts of the threefold austerity. -/
inductive AusterityPart
  | honoring | purity | rectitude | continence | nonInjury                    -- of the body, 17.14
  | inoffensiveSpeech | truthfulSpeech | pleasantAndGoodSpeech | study        -- of speech, 17.15
  | serenity | gentleness | silence | selfRestraint | pureHeart               -- of the mind, 17.16
  deriving DecidableEq, Repr

/-- What a tamasic sacrifice lacks besides the injunction and faith (17.13). -/
inductive RitePart | foodGiven | mantras | priestsGift
  deriving DecidableEq, Repr

/-- "Neither after death nor here" (17.28). -/
inductive Side | here | hereafter
  deriving DecidableEq, Repr

class FaithVocab [World] where
  /-- Has faith of that kind, the faith "born of one's own nature" (17.2–3). Distinct from `Faithful`, and not linked to which quality predominates at that moment
  (14.10). Whether it can change is not said.

  **Accepted by the project author.** -/
  FaithOf : Person → Guna → Time → Prop
  /-- Sacrifices to those (*yajante*, 17.1, 17.4). Distinct from `ResortsToOthers`, which 7.20 says of people driven by desires.

  **Accepted by the project author.** -/
  SacrificesTo : Person → Recipient → Time → Prop
  /-- Undertakes a terrible austerity that scripture does not enjoin (17.5). -/
  TerribleAusterity : Person → Time → Prop
  /-- Torments the elements that make up the body (17.6). -/
  TormentsBody : Person → Time → Prop
  /-- Torments "Me, who am in the body" (17.6). Said of what the person does, not of anything the Self feels; see `tormenting_does_not_touch_the_self`.

  **Accepted by the project author.** -/
  TormentsKrishna : Person → Time → Prop
  /-- Is of demoniac resolve (*āsura-niścaya*, 17.6). Not identified with having the demoniac nature; see `if_the_resolve_were_the_nature`.

  **Accepted by the project author.** -/
  DemoniacResolve : Person → Time → Prop
  /-- The foods of that kind (17.8–10) are dear to the person. -/
  FoodDear : Person → Guna → Time → Prop
  /-- The act is a sacrifice (*yajña*). -/
  IsSacrifice : Act → Prop
  /-- The act is a gift (*dāna*). -/
  IsGift : Act → Prop
  /-- Practicing that part of austerity, counted as an act, since results are sought of acts. -/
  austerity : AusterityPart → Act
  /-- Keeps that part of austerity. Used through `Practises`, and only where no earlier word fits. -/
  Keeps : Person → AusterityPart → Time → Prop
  /-- Thinks of the act "it is simply to be done", or "to be given" (17.11, 17.20). A thought, so it does not say that the act really is a duty. -/
  HoldsAsDuty : Person → Act → Time → Prop
  /-- The act is done with that part of the rite (17.13). -/
  DoneWith : Person → Act → RitePart → Time → Prop
  /-- Is steadfast in the act (*yukta*, 17.17; *sthiti*, 17.27). Not `Disciplined`; see `if_steadfast_meant_disciplined`.

  **Accepted by the project author.** -/
  SteadfastIn : Person → Act → Time → Prop
  /-- Does the act to be received with respect, honored and worshipped (17.18). -/
  ForHonor : Person → Act → Time → Prop
  /-- Does the act by tormenting oneself (17.19). -/
  TormentsSelf : Person → Act → Time → Prop
  /-- Does the act to destroy another (17.19). -/
  ToDestroyAnother : Person → Act → Time → Prop
  /-- Gives to one who does nothing in return (17.20). -/
  ToNonReturner : Person → Act → Time → Prop
  /-- Gives at the right place and time, and to a worthy person (17.20). -/
  RightlyPlaced : Person → Act → Time → Prop
  /-- Gives to get something back (17.21). -/
  ForReturn : Person → Act → Time → Prop
  /-- Gives grudgingly (17.21). -/
  Grudging : Person → Act → Time → Prop
  /-- Gives without respect and with contempt (17.22). -/
  Contemptuous : Person → Act → Time → Prop
  /-- Expounds the Vedas (*brahma-vādin*, 17.24). -/
  ExpoundsVeda : Person → Time → Prop
  /-- Utters "Tat" (17.25). For "Om" there is `UttersOm`. -/
  UttersTat : Person → Time → Prop
  /-- Aspires to liberation (*mokṣa-kāṅkṣin*, 17.25). Neither `Desires` nor `SeeksResult`; see `aspiring_is_not_seeking_a_result` and `if_aspiring_were_desire`.

  **Accepted by the project author.** -/
  AspiresToLiberation : Person → Time → Prop
  /-- The act is "meant for these" (*tad-arthīya*, 17.27), that is, for sacrifice, austerity and gift. Some read "meant for That", for God.

  **Accepted by the project author.** -/
  MeantForThese : Person → Act → Time → Prop
  /-- The act, as the person does it, is called *sat*, good (17.26–28). Said of deeds, and so not the `Real` of 2.16, which is said of entities. -/
  IsSat : Person → Act → Time → Prop
  /-- The act is of use to the person, here or after death (17.28). -/
  Avails : Person → Act → Side → Time → Prop

export FaithVocab (FaithOf SacrificesTo TerribleAusterity TormentsBody TormentsKrishna DemoniacResolve FoodDear IsSacrifice IsGift austerity Keeps
  HoldsAsDuty DoneWith SteadfastIn ForHonor TormentsSelf ToDestroyAnother ToNonReturner RightlyPlaced ForReturn Grudging Contemptuous ExpoundsVeda
  UttersTat AspiresToLiberation MeantForThese IsSat Avails)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab] [SupremeVocab] [NatureVocab] [FaithVocab]

/-- 17.1: those Arjuna asks about. They have cast scripture aside, and sacrifice, with faith. -/
structure AskedAbout (p : Person) (t : Time) : Prop where
  casts_aside : CastsAsideScripture p t
  faithful : Faithful p t
  sacrifices : ∃ r, SacrificesTo p r t

/-- 17.5: those who undertake terrible austerities that scripture does not enjoin, given to ostentation and egoism, and driven by the force of desire and attachment. -/
structure HarshAscetic (p : Person) (t : Time) : Prop where
  austerity : TerribleAusterity p t
  ostentation : ShowsDemoniac p t .hypocrisy
  egoism : Proud p t
  desire : ∃ o, Desires p o t
  attachment : ∃ o, AttachedTo p o t

/-- What it is to practice a part of the austerity of 17.14–16, in earlier words where there are any.

**Accepted by the project author.** -/
def Practises (p : Person) (t : Time) : AusterityPart → Prop
  | .purity => HasTrait p .pure t
  | .rectitude => HasMark p .sincere t
  | .nonInjury => HasMark p .nonInjury t
  | .truthfulSpeech => HasQuality p .truthful t
  | .study => HasQuality p .study t
  | .serenity => Serene p t
  | .silence => HasTrait p .silent t
  | .selfRestraint => SensesControlled p t
  | q => Keeps p q t

/-- Sacrifice, gift or austerity: the acts of 17.24–25 and 17.27. -/
def IsPractice (a : Act) : Prop := IsSacrifice a ∨ IsGift a ∨ ∃ q, a = austerity q

/-! ### Sacrifice (17.11–13) -/

/-- 17.11: sattvic sacrifice. Enjoined by scripture, offered by one who does not seek its result, with the thought "it is simply to be offered". -/
structure SattvicSacrifice (p : Person) (a : Act) (t : Time) : Prop where
  sacrifice : IsSacrifice a
  performs : Performs p a t
  enjoined : ScriptureEnjoins p a
  no_result : ¬ SeeksResult p a t
  duty : HoldsAsDuty p a t

/-- 17.12: rajasic sacrifice. Offered for its result, and for show. -/
structure RajasicSacrifice (p : Person) (a : Act) (t : Time) : Prop where
  sacrifice : IsSacrifice a
  performs : Performs p a t
  result : SeeksResult p a t
  show_ : ShowsDemoniac p t .hypocrisy

/-- 17.13: tamasic sacrifice. Without the injunction, without food given, mantras or gifts to the priests, and without faith. -/
structure TamasicSacrifice (p : Person) (a : Act) (t : Time) : Prop where
  sacrifice : IsSacrifice a
  performs : Performs p a t
  unenjoined : ¬ ScriptureEnjoins p a
  bare : ∀ x, ¬ DoneWith p a x t
  faithless : ¬ Faithful p t

/-! ### Austerity (17.17–19)

Read of each part of 17.14–16 by itself, so that no one need practice all fourteen at once. -/

/-- 17.17: sattvic austerity. Practiced with (supreme) faith, by one who does not seek its result and is steadfast in it. "Supreme" is dropped, as in 12.2. -/
structure SattvicAusterity (p : Person) (q : AusterityPart) (t : Time) : Prop where
  practises : Practises p t q
  faithful : Faithful p t
  no_result : ¬ SeeksResult p (austerity q) t
  steadfast : SteadfastIn p (austerity q) t

/-- 17.18: rajasic austerity. Practiced to be respected, honored and worshipped, and with ostentation. -/
structure RajasicAusterity (p : Person) (q : AusterityPart) (t : Time) : Prop where
  practises : Practises p t q
  for_honor : ForHonor p (austerity q) t
  show_ : ShowsDemoniac p t .hypocrisy

/-- 17.19: tamasic austerity. Undertaken out of a deluded notion, by tormenting oneself or to destroy another. -/
structure TamasicAusterity (p : Person) (q : AusterityPart) (t : Time) : Prop where
  practises : Practises p t q
  deluded : Deluded p t
  notion : HoldsFalseNotions p t
  harm : TormentsSelf p (austerity q) t ∨ ToDestroyAnother p (austerity q) t

/-! ### Gifts (17.20–22) -/

/-- 17.20: sattvic gift. Given with the thought "it is to be given", to one who does nothing in return, at the right place and time and to a worthy person. -/
structure SattvicGift (p : Person) (a : Act) (t : Time) : Prop where
  gift : IsGift a
  performs : Performs p a t
  duty : HoldsAsDuty p a t
  non_returner : ToNonReturner p a t
  rightly : RightlyPlaced p a t

/-- 17.21: rajasic gift. Given to get something back, or for its result, and grudgingly. -/
structure RajasicGift (p : Person) (a : Act) (t : Time) : Prop where
  gift : IsGift a
  performs : Performs p a t
  aim : ForReturn p a t ∨ SeeksResult p a t
  grudging : Grudging p a t

/-- 17.22: tamasic gift. Given at the wrong place and time to the unworthy, without respect and with contempt. -/
structure TamasicGift (p : Person) (a : Act) (t : Time) : Prop where
  gift : IsGift a
  performs : Performs p a t
  misplaced : ¬ RightlyPlaced p a t
  contempt : Contemptuous p a t

/-! ## Textual premises -/

class Textual : Prop where
  -- Faith
  /-- 17.2–3: the faith of the embodied, born of their own nature, is threefold, and everyone has it. Read as: whoever has a body has at least one of the three. That
  nobody has two, or that it never changes, is not said.

  **Accepted by the project author.** -/
  bg_17_2 : ∀ p b t, Wears p b t → ∃ g, FaithOf p g t
  /-- 17.4: the sattvic sacrifice to the gods, the rajasic to yakshas and rakshasas, the tamasic to ghosts and spirits. "The sattvic" are those whose faith is sattvic,
  since one "is what his faith is" (17.3). Read as: *if* one sacrifices to any of these, it is to those of his own kind. "To no other kind" is drawn from the contrast of the three; it is not a word of the verse. That everyone does sacrifice to them is not said;
  see `if_everyone_sacrificed_by_his_faith`. An earlier version had only the sign, now proved in `worship_shows_faith`.

  **Accepted by the project author.** -/
  bg_17_4 : ∀ p g r t, FaithOf p g t → SacrificesTo p r t → kindOf r = g
  /-- 17.6: the harsh ascetics torment the elements in the body, and Krishna who is in the body.

  **Accepted by the project author.** -/
  bg_17_6_torments : ∀ p t, HarshAscetic p t → TormentsBody p t ∧ TormentsKrishna p t
  /-- 17.6: know them to be of demoniac resolve.

  **Accepted by the project author.** -/
  bg_17_6_resolve : ∀ p t, HarshAscetic p t → DemoniacResolve p t
  /-- 17.7–10: the foods of each kind are dear to people of that kind. The converse is not encoded: liking a food does not tell what someone is.

  **Accepted by the project author.** -/
  bg_17_7 : ∀ p g t, FaithOf p g t → FoodDear p g t
  /-- 17.18: rajasic austerity is unsteady and does not last.

  **Accepted by the project author.** -/
  bg_17_18 : ∀ p q t, RajasicAusterity p q t → ∃ t', t ≼ t' ∧ ¬ Practises p t' q
  -- Om, Tat, Sat
  /-- 17.24: when the expounders of the Vedas do the sacrifices, gifts and austerities that scripture enjoins, they utter "Om". -/
  bg_17_24 : ∀ p a t, ExpoundsVeda p t → IsPractice a → ScriptureEnjoins p a → Performs p a t → UttersOm p t
  /-- 17.25: when those who aspire to liberation do these, they utter "Tat" and do not seek the result.

  **Accepted by the project author.** -/
  bg_17_25 : ∀ p a t, AspiresToLiberation p t → IsPractice a → Performs p a t → UttersTat p t ∧ ¬ SeeksResult p a t
  /-- 17.27: steadfastness in sacrifice, austerity and gift is called *sat*. Said, with 17.28, of what is done with faith.

  **Accepted by the project author.** -/
  bg_17_27_steadfast : ∀ p a t, IsPractice a → SteadfastIn p a t → Faithful p t → IsSat p a t
  /-- 17.27: and so is action meant for these. Said, with 17.28, of what is done with faith.

  **Accepted by the project author.** -/
  bg_17_27_meant : ∀ p a t, Performs p a t → MeantForThese p a t → Faithful p t → IsSat p a t
  /-- 17.28: whatever is done without faith is called *asat*.

  **Accepted by the project author.** -/
  bg_17_28_asat : ∀ p a t, Performs p a t → ¬ Faithful p t → ¬ IsSat p a t
  /-- 17.28: and it is of no use, neither after death nor here. Said of the act and its fruit; that such a person can never be released is not said. See `bg_17_28`.

  **Accepted by the project author.** -/
  bg_17_28_avail : ∀ p a t, Performs p a t → ¬ Faithful p t → ∀ s, ¬ Avails p a s t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Ch10.Textual Ch13.Textual Ch14.Textual Ch15.Textual Ch16.Textual Textual

/-! ## Block 1: Arjuna's question (17.1) -/

/-- 17.4 with 17.2: to whom an embodied being sacrifices shows what his faith is. -/
theorem worship_shows_faith [Textual] (p : Person) (b : Body) (r : Recipient) (t : Time) (w : Wears p b t) (h : SacrificesTo p r t) :
    FaithOf p (kindOf r) t :=
  let ⟨g, f⟩ := bg_17_2 p b t w
  bg_17_4 p g r t f h ▸ f

/-- 17.1, what the verses do settle. The faith of the people asked about shows in whom they sacrifice to (17.4). And if they desire anything, rajas predominates in them,
and by 16.23 they have neither perfection, nor happiness, nor the highest Goal. What of those among them who desire nothing? That is left open. Uses `Ch16.bg_16_23` and
`bg_3_37_rajas`. Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`, `interp_bg_6_highest_goal_releases`.

**Accepted by the project author:** the question stays open. -/
theorem bg_17_1 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch06.Interp] [Ch16.Textual] [Textual]
    (p : Person) (b : Body) (t : Time) (w : Wears p b t) (h : AskedAbout p t) :
    (∃ r, SacrificesTo p r t ∧ FaithOf p (kindOf r) t) ∧
      ((∃ o, Desires p o t) → GunaVocab.Predominates p .rajas t ∧ ¬ Perfected p t ∧ ¬ Happy p t ∧ ¬ AtHighestGoal p t) :=
  let ⟨r, s⟩ := h.sacrifices
  ⟨⟨r, s, worship_shows_faith p b r t w s⟩, fun d => ⟨let ⟨o, x⟩ := d; bg_3_37_rajas p o t x, Ch16.bg_16_23 p t h.casts_aside d⟩⟩

/-- 17.1 with 17.11–13: a sacrifice that scripture does not enjoin, offered with faith and without seeking its result, is in *none* of the three lists. The sattvic is
enjoined, the rajasic seeks a result, the tamasic is without faith. So a sattvic faith does not make such a sacrifice sattvic. -/
theorem faith_without_scripture_is_in_no_list (p : Person) (a : Act) (t : Time) (u : ¬ ScriptureEnjoins p a) (f : Faithful p t)
    (n : ¬ SeeksResult p a t) : ¬ SattvicSacrifice p a t ∧ ¬ RajasicSacrifice p a t ∧ ¬ TamasicSacrifice p a t :=
  ⟨fun h => u h.enjoined, fun h => n h.result, fun h => h.faithless f⟩

/-- 17.1, the answer "sattvic faith is enough", and what it would add to 16.23: then whoever casts scripture aside with sattvic faith would desire nothing. Not a
contradiction. Uses `Ch16.Textual.bg_16_23`. -/
theorem if_sattvic_faith_were_enough [Ch16.Textual]
    (answer : ∀ p t, AskedAbout p t → FaithOf p .sattva t → Perfected p t) (p : Person) (t : Time) (h : AskedAbout p t) (s : FaithOf p .sattva t) :
    ∀ o, ¬ Desires p o t :=
  fun o d => Ch16.Textual.bg_16_23 p t h.casts_aside ⟨o, d⟩ (answer p t h s)

/-! ## Block 2: the three kinds of faith (17.2–17.4) -/

/-- 17.2–3 against 4.40: if every faith of 17.2 were the faith of chapter 4, no embodied being could be without faith, and 4.40, 17.13 and 17.28 would speak of nobody who
has a body. So the two are kept apart. -/
theorem if_every_faith_were_faithful [Textual] (misreading : ∀ p g t, FaithOf p g t → Faithful p t) :
    ¬ ∃ p b t, Wears p b t ∧ ¬ Faithful p t :=
  fun ⟨p, b, t, w, n⟩ => let ⟨g, f⟩ := bg_17_2 p b t w; n (misreading p g t f)

/-- 17.4 against 7.20: those who resort to other gods because of their desires are not in sattva at that moment, for desire comes of rajas (3.37) and only one quality
predominates (14.10). So "the sattvic sacrifice to the gods" cannot be about the quality of the moment in *those* people. Uses `bg_7_20`, `bg_3_37_rajas`, `bg_14_10`. -/
theorem driven_by_desire_is_not_sattva [Ch03.Textual] [Ch07.Textual] [Ch14.Textual] (p : Person) (t : Time) (h : ResortsToOthers p t) :
    ¬ GunaVocab.Predominates p .sattva t :=
  fun s => let ⟨o, d⟩ := Ch07.Textual.bg_7_20 p t h
    Ch14.Textual.bg_14_10 p .sattva .rajas t s nofun (bg_3_37_rajas p o t d)

/-- And so, if the kind of faith were the quality that predominates at the moment, nobody could sacrifice to the gods out of desire, against 7.20–22. Not a contradiction
by itself. Uses `driven_by_desire_is_not_sattva`. -/
theorem if_faith_were_the_quality_of_the_moment [Ch03.Textual] [Ch07.Textual] [Ch14.Textual] [Textual]
    (misreading : ∀ p g t, FaithOf p g t → GunaVocab.Predominates p g t) : ¬ ∃ p b t, Wears p b t ∧ ResortsToOthers p t ∧ SacrificesTo p .gods t :=
  fun ⟨p, b, t, w, r, s⟩ => driven_by_desire_is_not_sattva p t r (misreading p _ t (worship_shows_faith p b .gods t w s))

/-- 17.4, the converse reading that everyone sacrifices as his faith is. Then every embodied being, at every time, and so every devotee of Krishna too, would sacrifice to
gods, yakshas, rakshasas, ghosts or spirits. The verse is not read so. -/
theorem if_everyone_sacrificed_by_his_faith [Textual]
    (misreading : ∀ p g t, FaithOf p g t → ∃ r, kindOf r = g ∧ SacrificesTo p r t) (p : Person) (b : Body) (t : Time) (w : Wears p b t) :
    ∃ r, SacrificesTo p r t :=
  let ⟨g, f⟩ := bg_17_2 p b t w; let ⟨r, _, s⟩ := misreading p g t f; ⟨r, s⟩

/-- 17.2–4 with 14.26: a devotee of Krishna alone is not *only* sattvic. Whatever his faith is by nature, he comes to be beyond the qualities, fit for Brahman and released.
Uses `Ch14.Textual.bg_14_26`, `bg_14_20_free`. -/
theorem the_devotee_goes_beyond [Ch14.Textual] [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t) (d : SoleDevotion p t) :
    (∃ g, FaithOf p g t) ∧ ∃ t', t ≼ t' ∧ BeyondGunas p t' ∧ Released p t' :=
  let ⟨t', l, h⟩ := Ch14.Textual.bg_14_26 p t d
  ⟨bg_17_2 p b t w, t', l, h.1, bg_14_20_free p t' h.1⟩

/-! ## Block 3: harsh austerity (17.5–17.6) -/

/-- 17.5–6: the harsh ascetics are of demoniac resolve and torment the body and Krishna in it. Driven by desire, they are deluded (*acetasaḥ*, "senseless"), under rajas, and
not released as long as they are so. Uses `bg_3_37_rajas`, `bg_3_39`, `bg_3_40` and `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_17_6 [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (p : Person) (t : Time) (h : HarshAscetic p t) :
    DemoniacResolve p t ∧ TormentsBody p t ∧ TormentsKrishna p t ∧ Deluded p t ∧ GunaVocab.Predominates p .rajas t ∧ ¬ Released p t :=
  let ⟨o, d⟩ := h.desire
  let ⟨x, y⟩ := bg_17_6_torments p t h
  ⟨bg_17_6_resolve p t h, x, y, bg_3_40 p t (bg_3_39 p o t d), bg_3_37_rajas p o t d, desire_excludes_release p t (.inr ⟨o, d⟩)⟩

/-- 17.6, "Me who am in the body": Krishna is the knower in every body (13.3), and yet nothing touches his Self, or anyone's: it is not cut or burned (2.23), not tainted
(13.32), not destroyed (2.17–18). What suffers is the body. Whose Self he is there is not said. Uses `bg_13_3`, `bg_2_23`, `bg_13_32_tainted` and `Ch02.bg_2_18_self`. -/
theorem tormenting_does_not_touch_the_self [Ch02.Textual] [Ch13.Textual] [Textual] (p : Person) (t : Time) (h : HarshAscetic p t) :
    TormentsKrishna p t ∧ (∀ b, FieldVocab.KnowerOf (selfOf krishna) b) ∧
      ∀ a : Atman, (∀ i, ¬ Affects i (.atman a)) ∧ ¬ SelfTainted a t ∧ Indestructible (.atman a) :=
  ⟨(bg_17_6_torments p t h).2, bg_13_3, fun a => ⟨fun i => bg_2_23 i a, bg_13_32_tainted a t, bg_2_18_self a⟩⟩

/-- 17.6, the stronger reading that whoever is of demoniac *resolve* has the demoniac *nature*. Then the harsh ascetics would take no refuge in Krishna while they are so,
and dying so they would enter hell and be born of a demoniac womb. Not a contradiction, and not said here. Uses `Ch16.bg_16_7`, `bg_16_16_hell` and
`Ch16.Textual.bg_16_19`. Bridge: `interp_bg_16_demoniac_is_evildoer`. -/
theorem if_the_resolve_were_the_nature [Ch03.Textual] [Ch07.Textual] [Ch16.Textual] [Ch16.Interp] [Textual]
    (stronger : ∀ p t, DemoniacResolve p t → HasNature .demoniac p t) (p : Person) (t : Time) (h : HarshAscetic p t) :
    ¬ TakesRefuge p t ∧ (AtLifesEnd p t → EntersHell p t ∧ ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ InDemoniacWomb p t') :=
  have d := stronger p t (bg_17_6_resolve p t h)
  ⟨(Ch16.bg_16_7 p t d).2.2.1, fun e => ⟨bg_16_16_hell p t e d, (Ch16.Textual.bg_16_19 p t e d).2⟩⟩

/-! ## Block 4: food (17.7–17.10) -/

/-- The foods of 17.8–10, as data. -/
def foods : Guna → List String
  | .sattva => ["giving long life, vigor, strength, health, happiness and delight", "succulent", "rich in oil", "lasting", "agreeable to the heart"]
  | .rajas => ["pungent, sour, salty, very hot, sharp, dry, burning", "giving pain, sorrow and disease"]
  | .tamas => ["past its time", "without taste", "putrid", "stale", "left over by others", "unfit for sacrifice"]

/-- 17.7–10 with 17.4: whoever sacrifices to the gods likes the foods of 17.8, and so on for the other kinds. -/
theorem bg_17_8 [Textual] (p : Person) (b : Body) (r : Recipient) (t : Time) (w : Wears p b t) (h : SacrificesTo p r t) : FoodDear p (kindOf r) t :=
  bg_17_7 p _ t (worship_shows_faith p b r t w h)

/-! ## Block 5: sacrifice, austerity, gift (17.11–17.22) -/

/-- 17.11 with 6.1: what a sattvic sacrifice still lacks. In it one seeks no result *of that act*. If it is also a duty and one seeks no result of *any* act, one is a monk and
released. Uses `Ch06.bg_6_1`. Bridges: those of `Ch06.yogi_is_released`. For a sattvic deed without release see `Model.sattvic_deed_is_not_release_model`. -/
theorem bg_17_11 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] (p : Person) (a : Act) (t : Time) (s : SattvicSacrifice p a t)
    (o : Obligatory p a) (n : ∀ a', ¬ SeeksResult p a' t) : Monk p t ∧ Released p t :=
  have h := Ch06.bg_6_1 p a t o s.performs n
  ⟨h.1, h.2.2⟩

/-- 17.11–12: the same sacrifice is never both sattvic and rajasic, for the one is offered without seeking its result and the other with it. For austerity (17.17–18) this holds if
whoever wants honor of it seeks its result. -/
theorem sattvic_is_not_rajasic (p : Person) (a : Act) (q : AusterityPart) (t : Time) :
    ¬ (SattvicSacrifice p a t ∧ RajasicSacrifice p a t) ∧
      ((∀ a', ForHonor p a' t → SeeksResult p a' t) → ¬ (SattvicAusterity p q t ∧ RajasicAusterity p q t)) :=
  ⟨fun ⟨s, r⟩ => s.no_result r.result, fun l ⟨s, r⟩ => s.no_result (l _ r.for_honor)⟩

/-- 17.12 and 17.21: rajasic sacrifice, and a gift given for its result, make one pitiable in the sense of 2.49. Uses `bg_2_49`. -/
theorem seeking_the_result_is_pitiable [Ch02.Textual] (p : Person) (a : Act) (t : Time)
    (h : RajasicSacrifice p a t ∨ (RajasicGift p a t ∧ ¬ ForReturn p a t)) : Pitiable p t :=
  bg_2_49 p a t (h.elim (·.result) fun ⟨g, n⟩ => g.aim.resolve_left n)

/-- 17.14–16 do not excuse Arjuna. Practicing every part of the threefold austerity, non-injury included, he fights when the battle falls to him, because refusing would come
from desire. Uses `Ch03.refusal_is_desire` and `bg_2_61`. Bridge: `interp_2_55_marks`. Compare `Ch16.with_the_divine_qualities_he_fights`. -/
theorem with_every_austerity_he_fights [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (t : Time) (oc : Occasion arjuna battle t)
    (h : ∀ q, Practises arjuna t q) : HasMark arjuna .nonInjury t ∧ Performs arjuna battle t :=
  ⟨h .nonInjury, Classical.byContradiction fun n =>
    let ⟨o, d⟩ := refusal_is_desire t oc n
    (interp_2_55_marks arjuna t (bg_2_61 arjuna t (h .selfRestraint))).1 o d⟩

/-- 17.16: two parts of the austerity of the mind are, by chapter 2, much more than steps. Whoever has self-restraint is of steady wisdom (2.61), desires
nothing and is released; whoever has serenity soon is (2.65). The other twelve parts prove nothing of the kind. Uses `bg_2_65_steady`, `bg_2_61`, `bg_2_66_wisdom` and `Ch06.yogi_is_released`. Bridges: `interp_2_55_marks` and those of that
theorem. -/
theorem serenity_and_restraint_steady [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] (p : Person) (t : Time) :
    (Practises p t .selfRestraint → Steady p t ∧ (∀ o, ¬ Desires p o t) ∧ Released p t) ∧
      (Practises p t .serenity → ∃ t', t ≼ t' ∧ Steady p t' ∧ (∀ o, ¬ Desires p o t') ∧ Released p t') :=
  have k : ∀ u, Steady p u → Steady p u ∧ (∀ o, ¬ Desires p o u) ∧ Released p u := fun u s =>
    have d : Disciplined p u := Classical.byContradiction fun n => bg_2_66_wisdom p u n s
    ⟨s, (interp_2_55_marks p u s).1, (yogi_is_released p u d).2.2.2.1⟩
  ⟨fun c => k t (bg_2_61 p t c), fun s => let ⟨t', l, x⟩ := bg_2_65_steady p t s; ⟨t', l, k t' x⟩⟩

/-- 17.17, the misreading of *yukta* as the "disciplined" of chapter 2. Then only the released could practice sattvic austerity, and it would lead nowhere. Not a contradiction.
Uses `Ch06.yogi_is_released`. Bridges: those of that theorem. -/
theorem if_steadfast_meant_disciplined [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp]
    (misreading : ∀ p a t, SteadfastIn p a t → Disciplined p t) (p : Person) (q : AusterityPart) (t : Time) (s : SattvicAusterity p q t) :
    Released p t :=
  (yogi_is_released p t (misreading p _ t s.steadfast)).2.2.2.1

/-- 17.18: whoever practices austerity for honor has at some time both kept it and dropped it. -/
theorem bg_17_18 [Textual] (p : Person) (q : AusterityPart) (t : Time) (h : RajasicAusterity p q t) :
    Practises p t q ∧ ∃ t', t ≼ t' ∧ ¬ Practises p t' q :=
  ⟨h.practises, Textual.bg_17_18 p q t h⟩

/-- 17.7–22 beside 9.27–28: what frees Arjuna is not that his sacrifice, gift or austerity is sattvic, but that he offers to Krishna whatever he does. 9.27 names these same three.
Uses `Ch09.bg_9_28`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem offered_to_krishna_they_free [Ch04.Interp] [Ch09.Textual] (t : Time) (o : OffersAll arjuna t) :
    (∀ a, IsPractice a → Performs arjuna a t → ForGod arjuna a t) ∧ ∃ t', t ≼ t' ∧ AttainsKrishna arjuna t' ∧ Released arjuna t' :=
  let ⟨_, l, _, u, lu, h⟩ := Ch09.bg_9_28 t o
  ⟨fun a _ x => o a x, u, Sorts.le_trans l lu, h⟩

/-! ## Block 6: Om, Tat, Sat (17.23–17.27) -/

/-- 17.24 beside 8.13: "Om" at the beginning of a rite does not by itself free anyone. For that, 8.12–13 ask for the whole departure in yoga: life's end, the senses and the
mind held, and the mind on Krishna. Then it leads to the highest Goal. Uses `Ch08.Textual.bg_8_13`. -/
theorem bg_17_24 [Ch08.Textual] [Textual] (p : Person) (a : Act) (t : Time) (v : ExpoundsVeda p t) (i : IsPractice a) (e : ScriptureEnjoins p a)
    (h : Performs p a t) : UttersOm p t ∧ (AtLifesEnd p t → SensesControlled p t → MindControlled p t → HoldsBreathInYoga p t → MindOnKrishna p t →
      ∃ t', t ≼ t' ∧ AtHighestGoal p t') :=
  have o := Textual.bg_17_24 p a t v i e h
  ⟨o, fun l c m b k => Ch08.Textual.bg_8_13 p t ⟨l, c, m, b, o, k⟩⟩

/-- 17.25, "aspiring to liberation" is not seeking a result (2.47): the same verse says that they do not. If it were one, nobody who aspires to liberation could ever sacrifice,
give or practice austerity. -/
theorem aspiring_is_not_seeking_a_result [Textual] (misreading : ∀ p a t, AspiresToLiberation p t → Performs p a t → SeeksResult p a t) :
    ¬ ∃ p a t, AspiresToLiberation p t ∧ IsPractice a ∧ Performs p a t :=
  fun ⟨p, a, t, m, i, h⟩ => (bg_17_25 p a t m i h).2 (misreading p a t m h)

/-- Nor is it a desire (*kāma*). If it were, rajas would predominate in everyone who aspires to liberation, never sattva, and he would not be released as long as he does. Not a
contradiction. Uses `bg_3_37_rajas`, `bg_14_10` and `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem if_aspiring_were_desire [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch14.Textual]
    (misreading : ∀ p t, AspiresToLiberation p t → ∃ o, Desires p o t) (p : Person) (t : Time) (h : AspiresToLiberation p t) :
    ¬ GunaVocab.Predominates p .sattva t ∧ ¬ Released p t :=
  let ⟨o, d⟩ := misreading p t h
  ⟨fun s => Ch14.Textual.bg_14_10 p .sattva .rajas t s nofun (bg_3_37_rajas p o t d), desire_excludes_release p t (.inr ⟨o, d⟩)⟩

/-- 17.26, *sad-bhāve*: not "something coming into being". By 2.16 nothing ever comes into being, and what is real always is. So the word *sat* is used in the sense of being
real. Uses `Ch02.nothing_comes_to_be` and `bg_2_16_real`. -/
theorem bg_17_26 [Ch02.Textual] : (∀ e, ¬ ComesToBe e) ∧ ∀ e, Real e → Eternal e :=
  ⟨nothing_comes_to_be, bg_2_16_real⟩

/-- 17.27 with 17.17: every sattvic austerity is *sat*, because it is practiced steadfastly and with faith. -/
theorem bg_17_27 [Textual] (p : Person) (q : AusterityPart) (t : Time) (s : SattvicAusterity p q t) : IsSat p (austerity q) t :=
  bg_17_27_steadfast p _ t (.inr (.inr ⟨q, rfl⟩)) s.steadfast s.faithful

/-! ## Block 7: without faith (17.28) -/

/-- 17.28 beside 6.1: what is done without faith is *asat* and of no use, here or hereafter. That is said of the act and its fruit, and it does not undo 6.1: whoever does his duty
without seeking any result is a monk and released, whether or not he has faith. Such a person looks for no use in the act anyway. Uses `Ch06.bg_6_1`. Bridges: those of
`Ch06.yogi_is_released`. -/
theorem bg_17_28 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (a : Act) (t : Time) (h : Performs p a t)
    (n : ¬ Faithful p t) :
    (¬ IsSat p a t ∧ ∀ s, ¬ Avails p a s t) ∧ (Obligatory p a → (∀ a', ¬ SeeksResult p a' t) → Monk p t ∧ Released p t) :=
  ⟨⟨bg_17_28_asat p a t h n, bg_17_28_avail p a t h n⟩, fun o r => have m := Ch06.bg_6_1 p a t o h r; ⟨m.1, m.2.2⟩⟩

/-- 17.28, the stronger reading that nobody who acts without faith is released. With 6.1 it says something about chapter 6: whoever does his duty without seeking any result always
has faith. Not a contradiction. Uses `Ch06.bg_6_1`. Bridges: those of `Ch06.yogi_is_released`. -/
theorem if_nothing_without_faith_freed [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp]
    (stronger : ∀ p a t, Performs p a t → ¬ Faithful p t → ¬ Released p t) (p : Person) (a : Act) (t : Time) (o : Obligatory p a)
    (h : Performs p a t) (r : ∀ a', ¬ SeeksResult p a' t) : Faithful p t :=
  Classical.byContradiction fun n => stronger p a t h n (Ch06.bg_6_1 p a t o h r).2.2

/-- 17.28 beside 4.40: one without Knowledge and faith who also doubts comes to ruin; 17.28 needs neither the ignorance nor the doubt, and says less, only that what he does is of no use.
Uses `bg_4_40_ruin`. -/
theorem bg_17_28_and_4_40 [Ch04.Textual] [Textual] (p : Person) (a : Act) (t : Time) (h : Performs p a t) (n : ¬ Faithful p t) :
    (∀ s, ¬ Avails p a s t) ∧ (¬ HasKnowledge p t → Doubting p t → Ruined p t) :=
  ⟨bg_17_28_avail p a t h n, fun k d => bg_4_40_ruin p t k n d⟩

/-! ## Verses recorded as data -/

/-- Verses kept as data, wholly or in part. -/
def recorded : List RecordedVerse := [
  ⟨17, 1, .arjuna, "Those who cast aside the injunction of scripture and sacrifice with faith, what is their standing: sattva, rajas or tamas?"⟩,
  ⟨17, 3, .krishna, "Everyone's faith accords with his mind; a person is made of faith; he is what his faith is"⟩,
  ⟨17, 7, .krishna, "The food dear to each is threefold, and so are sacrifice, austerity and gift; hear how they differ"⟩,
  ⟨17, 8, .krishna, "The foods dear to the sattvic"⟩,
  ⟨17, 9, .krishna, "The foods dear to the rajasic"⟩,
  ⟨17, 10, .krishna, "The foods dear to the tamasic"⟩,
  ⟨17, 23, .krishna, "Om, Tat, Sat: the threefold designation of Brahman, by which of old the Brahmanas, the Vedas and the sacrifices were ordained"⟩,
  ⟨17, 26, .krishna, "Sat is used of being real and of being good, and also of a praiseworthy act"⟩]

end Gita.Ch17
