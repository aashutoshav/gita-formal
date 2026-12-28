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

/-!
# Chapter 16: Daivāsura-Sampad-Vibhāga Yoga

Built on `Core.lean` and chapters 2 to 15, none of which is changed by it.

* `NatureVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_16_<verse>`.
* `Interp` holds one bridge: the demoniac are the evildoers of 7.15.
* `recorded` lists the verses kept as data. What the demoniac *say* (16.8, 16.13–15) is data, and never a premise.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Reach" and "arise" are read as "then or later", as before.

**Are the demoniac lost forever? (16.19–20)** The project author decided to leave it open. *Ajasram* (16.19) is "unceasingly", and *mām aprāpyaiva* (16.20)
is "not having reached Me at all". Neither says "never". So demoniac births, not reaching Krishna *while one is so*, and going lower are encoded, and no
premise says "never" or "someday". `if_lost_forever` shows what "never" would add, and `Model.demoniac_later_freed_model` and
`Model.lost_forever_model` show that both readings fit the premises. The schools differ here; see `COVERAGE.md`.

**Being born to a nature, and having it.** *Abhijāta* (16.3–5) is "born to". It is kept apart from having the nature now (`HasNature`). No verse says that
what one is born to settles one's end, and none is encoded so.

**Words reused, because the Sanskrit is the same or its plain negation.**

* "Non-injury", "rectitude" (*ahiṁsā*, *ārjava*) are the marks `nonInjury` and `sincere` of 13.8; "forgiveness", "purity" (*kṣamā*, *śauca*) are
  `forgiving` and `pure`, as in chapters 12 and 13. "Peace" (*śānti*, 16.2) is `Peaceful`. Compassion is *dayā* here and *karuṇa* in 12.13, the same thing in two words.
* "Hypocrisy" (*dambha*) is the lack of *adambhitva* (13.8, `unpretentious`), and "self-conceit" (*abhimāna*, *māna*) that of *amānitva* (13.8, `humble`).
* "Ignorance" (*ajñāna*, 16.4, 16.15) is `Ignorant`, the word of 5.15.
* "Malicious" (*abhyasūyaka*, 16.18) is `FaultFinder`, as *abhyasūyantaḥ* in 3.32.
* "Engrossed in enjoyment" (*prasaktāḥ kāma-bhogeṣu*, 16.16) is `DelightsInEnjoyment`, as *bhoga … prasaktānām* in 2.44.
* "Under the impulse of desire" (*kāma-kārataḥ*, 16.23) is desiring, as *kāma-kāreṇa* in 5.12. "Perfection" (*siddhi*) is `Perfected`, as in 12.10.

**The English of the data.**

* 16.2: "control of the inner self" is *śānti*, "*peace*". 16.3–5: "destined" is *abhijāta*, "*born* to".
* 16.4: "pride, haughtiness, self-conceit" are two in the Sanskrit, *darpa* and *abhimāna*. The list has six items, not seven.
* 16.5: "the divine nature *is* Liberation" is *vimokṣāya*, "is *for* liberation"; "an *inevitable* bondage" is *nibandhāya*, "*for* bondage".
* 16.9: "depraved character" is *naṣṭātman*, "of *lost* self"; "wax strong" is *prabhavanti*, "*come forth*", as enemies (*ahitāḥ*) of the world.
* 16.10: "bad adjectives" is *asad-grāhān*, "*false notions*". 16.8: "unreal" is *asatya*, "without *truth*".
* 16.14: "firmly established" is *siddha*, "*successful, perfect*". 16.15: "lack of discernment in diverse ways" is *ajñāna*, "*ignorance*".
* 16.18: "envious by nature" is *abhyasūyakāḥ*, "*malicious, fault-finding*".
* 16.19: "forever" is *ajasram*, "*unceasingly*"; "in the worlds" is *saṁsāreṣu*, "in the *cycles of birth*"; "classes" is *yoniṣu*, "*wombs*"; "evil-doers" is
  *aśubhān*, "*inauspicious*". 16.20: "the souls" is *mūḍhāḥ*, "the *deluded*"; "without *ever* reaching Me" is "not having reached Me at all".
* 16.21: "destroys the soul" is *nāśanam ātmanaḥ*, "*ruinous to oneself*". The Self cannot be destroyed (2.17–20).
-/

namespace Gita.Ch16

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

/-! ## Vocabulary -/

/-- The two natures, or endowments (*sampad*, 16.3–6). -/
inductive Nature | divine | demoniac
  deriving DecidableEq, Repr

/-- What a nature is for (16.5). -/
inductive Outcome | liberation | bondage
  deriving DecidableEq, Repr

/-- The twenty-six qualities of 16.1–3. -/
inductive DivineQuality
  | fearless | pureMind | steadyInKnowledgeAndYoga | charity | selfControl | sacrifice | study | austerity | rectitude   -- 16.1
  | nonInjury | truthful | angerless | renunciation | peace | noSlander | compassion | uncovetous | gentle | modest
  | notFickle                                                                                                           -- 16.2
  | vigor | forgiveness | fortitude | purity | noMalice | notHaughty                                                    -- 16.3
  deriving DecidableEq, Repr

/-- The six qualities of 16.4. The English of the data has seven. -/
inductive DemoniacQuality | hypocrisy | arrogance | selfConceit | anger | harshness | ignorance
  deriving DecidableEq, Repr

/-- The three gates of hell (16.21). -/
inductive Gate | desire | anger | greed
  deriving DecidableEq, Repr

class NatureVocab [World] where
  /-- Is born to that nature (*abhijāta*, 16.3–5), in the birth the person has at that time.

  **Accepted by the project author.** -/
  BornTo : Nature → Person → Time → Prop
  /-- Has that nature now. `HasNature .demoniac` is said of "the demoniacal persons" of 16.7–18. -/
  HasNature : Nature → Person → Time → Prop
  /-- The nature is held to be for that (*vimokṣāya*, *nibandhāya … matā*, 16.5). It says what the nature tends to, not that everyone who
  has it gets there. -/
  MeantFor : Nature → Outcome → Prop
  /-- Has that quality of 16.1–3. Used through `ShowsDivine`, and only where no earlier word fits. -/
  HasQuality : Person → DivineQuality → Time → Prop
  /-- Has that quality of 16.4. Used through `ShowsDemoniac`, and only where no earlier word fits. -/
  HasVice : Person → DemoniacQuality → Time → Prop
  /-- Understands what is to be done and what is not (*pravṛtti*, *nivṛtti*, 16.7). -/
  KnowsWhatToDo : Person → Time → Prop
  /-- Is of good conduct (*ācāra*, 16.7). Not identified with lacking `BadConduct` (9.30). -/
  GoodConduct : Person → Time → Prop
  /-- Holds false notions (*asad-grāha*, 16.10). -/
  HoldsFalseNotions : Person → Time → Prop
  /-- Hates Krishna (16.18). -/
  HatesKrishna : Person → Time → Prop
  /-- Falls into hell from there (*naraka*, 16.16, 16.21). Not identified with `DeplorableEnd` (6.40). How long it lasts is not said.

  **Accepted by the project author.** -/
  EntersHell : Person → Time → Prop
  /-- Is cast by Krishna into demoniac wombs, from the life then ending (16.19). No act of his in the sense of 4.13; see `casting_is_not_hating`.

  **Accepted by the project author.** -/
  CastByKrishna : Person → Time → Prop
  /-- Is born of a demoniac womb (*āsurī yoni*, 16.19–20). Not identified with the wombs of the deluded (14.15). -/
  InDemoniacWomb : Person → Time → Prop
  /-- Has gone to a state lower than that (16.20). Not identified with `DeplorableEnd` (6.40). How long it lasts is not said. -/
  InLowerState : Person → Time → Prop
  /-- Is greedy (*lobha*, 16.21). Distinct from `Sign.avarice` (14.12), which also appears in one beyond the qualities. -/
  Greedy : Person → Time → Prop
  /-- Should forsake that gate (16.21). An ought, so it does not say that the person forsakes it. -/
  OughtToForsake : Person → Gate → Time → Prop
  /-- Practices what is good for oneself (*ātmanaḥ śreyas*, 16.22). -/
  PracticesOwnGood : Person → Time → Prop
  /-- Has cast aside the injunctions of scripture (16.23). -/
  CastsAsideScripture : Person → Time → Prop
  /-- Scripture enjoins that act on the person (16.24). Which acts, the chapter does not say. -/
  ScriptureEnjoins : Person → Act → Prop
  /-- By scripture that act is not to be done by the person (*akārya*, 16.24). -/
  ScriptureForbids : Person → Act → Prop

export NatureVocab (BornTo HasNature MeantFor HasQuality HasVice KnowsWhatToDo GoodConduct HoldsFalseNotions HatesKrishna EntersHell
  CastByKrishna InDemoniacWomb InLowerState Greedy  OughtToForsake PracticesOwnGood CastsAsideScripture ScriptureEnjoins ScriptureForbids)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab] [SupremeVocab] [NatureVocab]

/-- What it is to show a quality of 16.1–3, in earlier words where there are any. -/
def ShowsDivine (p : Person) (t : Time) : DivineQuality → Prop
  | .fearless => ¬ Fearful p t
  | .selfControl => SensesControlled p t
  | .rectitude => HasMark p .sincere t
  | .nonInjury => HasMark p .nonInjury t
  | .angerless => ¬ Angry p t
  | .peace => Peaceful p t
  | .compassion => HasTrait p .compassionate t
  | .forgiveness => HasTrait p .forgiving t
  | .purity => HasTrait p .pure t
  | q => HasQuality p q t

/-- What it is to show a quality of 16.4, in earlier words where there are any. -/
def ShowsDemoniac (p : Person) (t : Time) : DemoniacQuality → Prop
  | .hypocrisy => ¬ HasMark p .unpretentious t
  | .selfConceit => ¬ HasMark p .humble t
  | .anger => Angry p t
  | .ignorance => Ignorant p t
  | v => HasVice p v t

/-- That gate of hell stands open for the person (16.21). -/
def GateOpen (p : Person) (t : Time) : Gate → Prop
  | .desire => ∃ o, Desires p o t
  | .anger => Angry p t
  | .greed => Greedy p t

/-- 16.22, "freed from these three gates" (*vimukta*). Read as: from now on none of them is open. A single moment without desire is not enough, since
one may have that by dying in sattva and still be born again (14.14).

**Accepted by the project author.** -/
def FreedFromGates (p : Person) (t : Time) : Prop := ∀ t', t ≼ t' → ∀ g, ¬ GateOpen p t' g

/-! ## Textual premises -/

class Textual : Prop where
  -- The two natures
  /-- 16.1–3: these arise in one born to the divine nature. Read of each quality by itself, then or later. The verse does not say that one must have
  them all, or all at once.

  **Accepted by the project author.** -/
  bg_16_3 : ∀ p t, BornTo .divine p t → ∀ q, ∃ t', t ≼ t' ∧ ShowsDivine p t' q
  /-- 16.4: and these in one born to the demoniac nature.

  **Accepted by the project author.** -/
  bg_16_4 : ∀ p t, BornTo .demoniac p t → ∀ v, ∃ t', t ≼ t' ∧ ShowsDemoniac p t' v
  /-- 16.5: the divine nature is held to be *for* liberation (*vimokṣāya*).

  An earlier version said that whoever has it will be released. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_16_5 : MeantFor .divine .liberation
  /-- 16.5: the demoniac, for bondage. What this comes to while one has it is proved in `bg_16_5_bondage`.

  **Accepted by the project author.** -/
  bg_16_5_demoniac : MeantFor .demoniac .bondage
  /-- 16.5: "you are born to the divine nature". -/
  bg_16_5_arjuna : BornTo .divine arjuna now
  -- The demoniac, as long as they are so
  /-- 16.7: they do not understand what should be done and what should not. -/
  bg_16_7_knows : ∀ p t, HasNature .demoniac p t → ¬ KnowsWhatToDo p t
  /-- 16.7: neither purity, nor good conduct, nor truth is found in them.

  **Accepted by the project author.** -/
  bg_16_7_lacks : ∀ p t, HasNature .demoniac p t → ¬ ShowsDivine p t .purity ∧ ¬ GoodConduct p t ∧ ¬ ShowsDivine p t .truthful
  /-- 16.10: they give themselves up to insatiable desire. -/
  bg_16_10_desire : ∀ p t, HasNature .demoniac p t → ∃ o, Desires p o t
  /-- 16.10: they are filled with hypocrisy and conceit, and out of delusion hold false notions. -/
  bg_16_10_notions : ∀ p t, HasNature .demoniac p t →
    ShowsDemoniac p t .hypocrisy ∧ ShowsDemoniac p t .selfConceit ∧ HoldsFalseNotions p t
  /-- 16.15: they are deluded by ignorance. -/
  bg_16_15 : ∀ p t, HasNature .demoniac p t → ShowsDemoniac p t .ignorance
  /-- 16.16: they are engrossed in enjoyments. -/
  bg_16_16_engrossed : ∀ p t, HasNature .demoniac p t → DelightsInEnjoyment p t
  /-- 16.16: they fall into a foul hell. Read of life's end.

  **Accepted by the project author.** -/
  bg_16_16_hell : ∀ p t, AtLifesEnd p t → HasNature .demoniac p t → EntersHell p t
  /-- 16.18: they resort to arrogance and anger. -/
  bg_16_18_resort : ∀ p t, HasNature .demoniac p t → ShowsDemoniac p t .arrogance ∧ ShowsDemoniac p t .anger
  /-- 16.18: they hate Me in their own and others' bodies, and find fault. Whose Self he is there is not said.

  **Accepted by the project author.** -/
  bg_16_18_hate : ∀ p t, HasNature .demoniac p t → HatesKrishna p t ∧ FaultFinder p t
  /-- 16.19: those hateful, cruel ones I unceasingly cast, in the cycles of birth, into demoniac wombs. Read of life's end: at *every* such death of one who is
  then demoniac (that is "unceasingly"), another birth follows, of a demoniac womb. It does not say that one stays demoniac.

  **Accepted by the project author.** -/
  bg_16_19 : ∀ p t, AtLifesEnd p t → HasNature .demoniac p t →
    CastByKrishna p t ∧ ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ InDemoniacWomb p t'
  /-- 16.20: born of a demoniac womb, deluded, and not having reached Me, they go from there to a state lower still. Read of the end of such a life. It does
  not say that they never will reach him.

  **Accepted by the project author.** -/
  bg_16_20 : ∀ p t, AtLifesEnd p t → InDemoniacWomb p t → Deluded p t → ¬ AttainsKrishna p t → ∃ t', t ≼ t' ∧ InLowerState p t'
  -- The three gates
  /-- 16.21: the gate of hell is threefold: desire, anger, greed. Read as: whoever falls into hell does so through one of them. It does not say that
  everyone in whom one of them is found falls into hell.

  **Accepted by the project author.** -/
  bg_16_21_gate : ∀ p t, EntersHell p t → ∃ g, GateOpen p t g
  /-- 16.21: it is ruinous to oneself. For desire and anger this is 2.62–63; what is new is greed. -/
  bg_16_21_greed : ∀ p t, Greedy p t → ∃ t', t ≼ t' ∧ Ruined p t'
  /-- 16.21: therefore one should forsake these three. Said of everyone but Krishna, the demoniac included.

  **Accepted by the project author.** -/
  bg_16_21_ought : ∀ p t g, p ≠ krishna → OughtToForsake p g t
  /-- 16.22: one freed from these practices what is good for oneself.

  **Accepted by the project author.** -/
  bg_16_22_good : ∀ p t, FreedFromGates p t → PracticesOwnGood p t
  /-- 16.22: and thereby reaches the highest Goal.

  **Accepted by the project author.** -/
  bg_16_22_goal : ∀ p t, FreedFromGates p t → PracticesOwnGood p t → ∃ t', t ≼ t' ∧ AtHighestGoal p t'
  -- Scripture
  /-- 16.23: whoever casts aside the injunctions of scripture and acts from desire does not attain perfection. Read as: not while doing so. (That happiness
  and the highest Goal are not attained either is proved in `bg_16_23`.)

  **Accepted by the project author.** -/
  bg_16_23 : ∀ p t, CastsAsideScripture p t → (∃ o, Desires p o t) → ¬ Perfected p t
  /-- 16.24: scripture is your authority; what it enjoins you ought to do. Said to Arjuna, of acts that fall to him.

  **Accepted by the project author.** -/
  bg_16_24_enjoined : ∀ a t, ScriptureEnjoins arjuna a → Occasion arjuna a t → Ought arjuna a t
  /-- 16.24: scripture is your authority also for what is not to be done. -/
  bg_16_24_forbidden : ∀ a t, ScriptureForbids arjuna a → ¬ Ought arjuna a t

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- The demoniac of this chapter are the evildoers of 7.15. 7.15 says that those have "resorted to the demoniac disposition" (*āsuraṁ bhāvam*) and calls them
  "the vilest of men" (*narādhama*) and "deluded" (*mūḍha*), the words of 16.19–20. No verse says outright that the two are the same people. Without it chapter
  7's "they do not take refuge in Me" would not be known of the demoniac.

  **Accepted by the project author.** -/
  interp_bg_16_demoniac_is_evildoer : ∀ p t, HasNature .demoniac p t ↔ EvilDoer p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Ch10.Textual Ch13.Textual Ch14.Textual Ch15.Textual Textual Interp

/-! ## Block 1: the two natures (16.1–16.6) -/

/-- 16.3 and 16.5: each of the divine qualities comes to Arjuna, and he will be released. That he will be released is 7.23 with 4.3, and needs nothing from
this chapter. Uses `Ch07.arjuna_will_be_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_16_5_arjuna_need_not_grieve [Ch04.Textual] [Ch04.Interp] [Ch07.Textual] [Textual] :
    (∀ q, ∃ t, now ≼ t ∧ ShowsDivine arjuna t q) ∧ ∃ t, now ≼ t ∧ AttainsKrishna arjuna t ∧ Released arjuna t :=
  ⟨Textual.bg_16_3 arjuna now Textual.bg_16_5_arjuna, arjuna_will_be_released⟩

/-- 16.1–3 do not excuse Arjuna. With non-injury, peace and freedom from anger, he fights when the battle falls to him, because refusing would come from
desire. Uses `Ch03.refusal_is_desire`. Bridge: `interp_2_55_marks`. Compare `Ch13.harming_none_he_fights`. -/
theorem with_the_divine_qualities_he_fights [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (t : Time)
    (oc : Occasion arjuna battle t) (h : ∀ q, ShowsDivine arjuna t q) :
    HasMark arjuna .nonInjury t ∧ ¬ Angry arjuna t ∧ Peaceful arjuna t ∧ Performs arjuna battle t :=
  ⟨h .nonInjury, h .angerless, h .peace, Classical.byContradiction fun n =>
    let ⟨o, d⟩ := refusal_is_desire t oc n
    (interp_2_55_marks arjuna t (bg_2_61 arjuna t (h .selfControl))).1 o d⟩

/-- 16.5, "the demoniac is for bondage": as long as one is demoniac, one is bound by action and not released. It speaks of the time one is so, and says nothing
of later. Uses 3.39–40 and `Ch05.delusion_binds`.
Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`. -/
theorem bg_16_5_bondage [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (p : Person) (t : Time)
    (h : HasNature .demoniac p t) : BoundByAction p t ∧ ¬ Released p t :=
  let ⟨o, d⟩ := bg_16_10_desire p t h
  delusion_binds p t (bg_3_40 p t (bg_3_39 p o t d))

/-- 16.5, the misreading "the divine nature *is* Liberation": then whoever has it would be free of desire and sin at once, and there would be nothing for the nature
to lead to, though the verse says what it is *for* (`bg_16_5`). Not a contradiction. Uses `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem if_the_divine_nature_were_liberation [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    (misreading : ∀ p t, HasNature .divine p t → Released p t) (p : Person) (t : Time) (h : HasNature .divine p t) :
    ¬ IncursSin p t ∧ ∀ o, ¬ Desires p o t :=
  have r := misreading p t h
  ⟨fun s => desire_excludes_release p t (.inl s) r, fun o d => desire_excludes_release p t (.inr ⟨o, d⟩) r⟩

/-- 16.3–6, the stronger reading that being *born* to the demoniac nature settles one's end. Then nobody so born could ever be devoted, take refuge or gain
Knowledge afterwards, against 9.32, "whoever takes refuge in Me". Not a contradiction, so it is a choice, and the verse does not make it. Uses `bg_7_19`,
`bg_7_23_devotees` and `Ch09.Textual.bg_9_32`. Bridges: `interp_bg_4_attaining_releases`, `interp_bg_6_highest_goal_releases`. -/
theorem if_birth_settled_the_end [Ch04.Interp] [Ch06.Interp] [Ch07.Textual] [Ch09.Textual]
    (stronger : ∀ p t, BornTo .demoniac p t → ∀ t', t ≼ t' → ¬ Released p t') (p : Person) (t : Time) (h : BornTo .demoniac p t)
    (t' : Time) (l : t ≼ t') : ¬ DevotionVocab.Devoted p t' ∧ ¬ TakesRefuge p t' ∧ ¬ HasKnowledge p t' :=
  ⟨fun d => let ⟨u, lu, a⟩ := bg_7_23_devotees p t' d
      stronger p t h u (Sorts.le_trans l lu) (Ch04.Interp.interp_bg_4_attaining_releases p u a),
    fun d => let ⟨u, lu, g⟩ := Ch09.Textual.bg_9_32 p t' d
      stronger p t h u (Sorts.le_trans l lu) (Ch06.Interp.interp_bg_6_highest_goal_releases p u g),
    fun d => let ⟨u, lu, a, _⟩ := bg_7_19 p t' d
      stronger p t h u (Sorts.le_trans l lu) (Ch04.Interp.interp_bg_4_attaining_releases p u a)⟩

/-! ## Block 2: the demoniac (16.7–16.18) -/

/-- 16.7 with 7.15: while they are so, the demoniac are deluded, do not know Krishna, take no refuge in him, and do not show the purity and truthfulness of 16.1–3.
Uses `Ch07.bg_7_15`. Bridge: `interp_bg_16_demoniac_is_evildoer`. -/
theorem bg_16_7 [Ch03.Textual] [Ch07.Textual] [Textual] [Interp] (p : Person) (t : Time) (h : HasNature .demoniac p t) :
    Deluded p t ∧ ¬ KnowsKrishna p t ∧ ¬ TakesRefuge p t ∧ ¬ ∀ q, ShowsDivine p t q :=
  let ⟨d, k, r⟩ := Ch07.bg_7_15 p t ((interp_bg_16_demoniac_is_evildoer p t).1 h)
  ⟨d, k, r, fun s => (bg_16_7_lacks p t h).1 (s .purity)⟩

/-- 16.8: they say that the world is without foundation and without a God. The poem says the reverse: Krishna sustains every body, whatever is manifest comes from
him, and nothing is higher than he. Uses `bg_9_5_sustain`, `bg_7_6_origin` and `bg_7_7_highest`. -/
theorem bg_16_8_what_they_deny [Ch07.Textual] [Ch09.Textual] :
    (∀ b, SustainedByKrishna (.body b)) ∧ (∀ e t, ManifestAt e t → FromKrishna e ∧ EndsInKrishna e) ∧ ∀ e, ¬ HigherThanKrishna e :=
  ⟨bg_9_5_sustain, bg_7_6_origin, bg_7_7_highest⟩

/-- 16.9, "of lost self" (*naṣṭātman*), is about the person. Finding fault with the teaching, the demoniac are "lost" (*naṣṭa*) in the sense of 3.32; their Self does
not cease and nothing destroys it. Uses `bg_3_32` and `Ch02.bg_2_18_self`. -/
theorem bg_16_9 [Ch02.Textual] [Ch03.Textual] [Textual] (p : Person) (t : Time) (h : HasNature .demoniac p t) :
    Ruined p t ∧ Indestructible (.atman (selfOf p)) :=
  ⟨(bg_3_32 p t (bg_16_18_hate p t h).2).2, bg_2_18_self _⟩

/-- 16.10–18 beside 16.4: the demoniac show five of the six qualities of 16.4. The sixth, harshness (*pāruṣya*), is not among the words of 16.7–18. -/
theorem the_demoniac_show_16_4 [Textual] (p : Person) (t : Time) (h : HasNature .demoniac p t) :
    ∀ v, v ≠ .harshness → ShowsDemoniac p t v
  | .hypocrisy, _ => (bg_16_10_notions p t h).1
  | .arrogance, _ => (bg_16_18_resort p t h).1
  | .selfConceit, _ => (bg_16_10_notions p t h).2.1
  | .anger, _ => (bg_16_18_resort p t h).2
  | .harshness, n => absurd rfl n
  | .ignorance, _ => bg_16_15 p t h

/-- 16.16 with 2.44: engrossed in enjoyments, the demoniac have no one-pointed conviction, if they are also carried away by the speech of
2.42–43. Uses `bg_2_44`. -/
theorem bg_16_16 [Ch02.Textual] [Textual] (p : Person) (t : Time) (h : HasNature .demoniac p t) (c : CarriedAway p t) :
    ¬ OnePointed p t :=
  bg_2_44 p t (bg_16_16_engrossed p t h) c

/-- 16.18: they hate Krishna, "in their own and others' bodies". In every one of those bodies he is indeed the knower, and he hates none of them. That he is
there does not say whose Self he is; for what would decide that, see `Ch13.bg_13_3_exactly_what_is_missing`. Uses `bg_13_3` and `bg_9_29_impartial`. -/
theorem bg_16_18 [Ch09.Textual] [Ch13.Textual] [Textual] (p : Person) (t : Time) (h : HasNature .demoniac p t) :
    HatesKrishna p t ∧ (∀ b, FieldVocab.KnowerOf (selfOf krishna) b) ∧ ¬ Detested p t :=
  ⟨(bg_16_18_hate p t h).1, bg_13_3, (bg_9_29_impartial p t).1⟩

/-! ## Block 3: are the demoniac lost forever? (16.19–16.20) -/

/-- 16.19, "I cast", is not real agency (4.13), hatred or partiality (9.29), nor the assigning of results (5.14). They hate him; he hates none. What binds them is
their own desire. Uses `bg_4_13_non_agent`, `bg_9_29_impartial` and `Ch05.Textual.bg_5_14`. -/
theorem casting_is_not_hating [Ch04.Textual] [Ch05.Textual] [Ch09.Textual] [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (h : HasNature .demoniac p t) :
    CastByKrishna p t ∧ (∃ o, Desires p o t) ∧ (∀ a u, ¬ ReallyDoes krishna a u) ∧ (¬ Detested p t ∧ ¬ Favored p t) ∧
      ¬ CreatesFor (selfOf krishna) .results p :=
  ⟨(Textual.bg_16_19 p t e h).1, bg_16_10_desire p t h, bg_4_13_non_agent, bg_9_29_impartial p t, Ch05.Textual.bg_5_14 _ _ _⟩

/-- 16.16 and 16.19: whoever dies demoniac falls into hell, through a gate that stood open, and is then born in a new body of a demoniac womb. So this hell is
followed by a birth. Uses only premises of this chapter. -/
theorem bg_16_19 [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t) (h : HasNature .demoniac p t) :
    (EntersHell p t ∧ ∃ g, GateOpen p t g) ∧ ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ InDemoniacWomb p t' :=
  have x := bg_16_16_hell p t e h
  ⟨⟨x, bg_16_21_gate p t x⟩, (Textual.bg_16_19 p t e h).2⟩

/-- 16.20, "birth after birth": whoever, born of a demoniac womb, dies demoniac *again* goes to a state lower still. Uses `bg_16_7` and `bg_16_5_bondage`. Bridges:
`interp_bg_3_clinging_binds`, `interp_bg_16_demoniac_is_evildoer`, `interp_action_bondage_is_rebirth`, `interp_bg_4_attaining_releases`. -/
theorem bg_16_20 [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch04.Interp] [Ch07.Textual] [Textual] [Interp]
    (p : Person) (t : Time) (e : AtLifesEnd p t) (w : InDemoniacWomb p t) (h : HasNature .demoniac p t) :
    ∃ t', t ≼ t' ∧ InLowerState p t' :=
  Textual.bg_16_20 p t e w (bg_16_7 p t h).1 fun a => (bg_16_5_bondage p t h).2 (Ch04.Interp.interp_bg_4_attaining_releases p t a)

/-- 16.20, "not having reached Me": as long as one is demoniac, one has not attained Krishna or the highest Goal. Uses `bg_16_5_bondage`. Bridges:
`interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`, `interp_bg_4_attaining_releases`, `interp_bg_6_highest_goal_releases`. -/
theorem bg_16_20_not_reaching [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch04.Interp] [Ch06.Interp] [Textual]
    (p : Person) (t : Time) (h : HasNature .demoniac p t) : ¬ AttainsKrishna p t ∧ ¬ AtHighestGoal p t :=
  have n := (bg_16_5_bondage p t h).2
  ⟨fun a => n (Ch04.Interp.interp_bg_4_attaining_releases p t a), fun g => n (Ch06.Interp.interp_bg_6_highest_goal_releases p t g)⟩

/-- 16.19–20 with 9.32: *if* one who was demoniac later takes refuge in Krishna, one is then demoniac no more, and reaches the highest Goal and release. Whether that
ever happens is not said. Uses `bg_7_15_no_refuge` and `Ch09.Textual.bg_9_32`. Bridges: `interp_bg_16_demoniac_is_evildoer`,
`interp_bg_6_highest_goal_releases`. -/
theorem if_one_turns [Ch06.Interp] [Ch07.Textual] [Ch09.Textual] [Interp] (p : Person) (s t : Time) (_ : s ≼ t)
    (_ : HasNature .demoniac p s) (r : TakesRefuge p t) :
    ¬ HasNature .demoniac p t ∧ ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t r
  ⟨fun h => bg_7_15_no_refuge p t ((interp_bg_16_demoniac_is_evildoer p t).1 h) r, t', l, g,
    Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 16.19–20, the stronger reading "lost forever", and what it costs: whoever was once demoniac could never again be devoted, take refuge, gain Knowledge, keep striving, or be
freed from the three gates. Not a contradiction (`Model.lost_forever_model`), and not said by the verses. Uses `bg_6_45`, `bg_7_19`, `bg_7_23_devotees` and
`Ch09.Textual.bg_9_32`. Bridge: `interp_bg_15_goal_is_attaining_krishna`.

**Accepted by the project author:** the question stays open. -/
theorem if_lost_forever [Ch06.Textual] [Ch07.Textual] [Ch09.Textual] [Ch15.Interp] [Textual]
    (forever : ∀ p t, HasNature .demoniac p t → ∀ t', t ≼ t' → ¬ AttainsKrishna p t') (p : Person) (t : Time)
    (h : HasNature .demoniac p t) (t' : Time) (l : t ≼ t') :
    ¬ DevotionVocab.Devoted p t' ∧ ¬ TakesRefuge p t' ∧ ¬ HasKnowledge p t' ∧ ¬ (∀ u, t' ≼ u → Strives p u) ∧ ¬ FreedFromGates p t' := by
  have k : ∀ u, t' ≼ u → ¬ AtHighestGoal p u := fun u lu g =>
    forever p t h u (Sorts.le_trans l lu) ((Ch15.Interp.interp_bg_15_goal_is_attaining_krishna p u).1 g)
  refine ⟨fun d => ?_, fun d => ?_, fun d => ?_, fun d => ?_, fun d => ?_⟩
  · obtain ⟨u, lu, a⟩ := bg_7_23_devotees p t' d; exact forever p t h u (Sorts.le_trans l lu) a
  · obtain ⟨u, lu, a⟩ := Ch09.Textual.bg_9_32 p t' d; exact k u lu a
  · obtain ⟨u, lu, a, _⟩ := bg_7_19 p t' d; exact forever p t h u (Sorts.le_trans l lu) a
  · obtain ⟨u, lu, _, a⟩ := bg_6_45 p t' d; exact k u lu a
  · obtain ⟨u, lu, a⟩ := bg_16_22_goal p t' d (bg_16_22_good p t' d); exact k u lu a

/-! ## Block 4: the three gates (16.21–16.22) -/

/-- 16.21, "ruinous to oneself": each gate leads to the ruin of 2.63, which is the person's. The Self is not destroyed. Uses `bg_2_62_anger`, `Ch02.anger_ruins` and
`Ch02.bg_2_18_self`. -/
theorem bg_16_21 [Ch02.Textual] [Textual] (p : Person) (t : Time) (g : Gate) (h : GateOpen p t g) :
    (∃ t', t ≼ t' ∧ Ruined p t') ∧ Indestructible (.atman (selfOf p)) := by
  refine ⟨?_, bg_2_18_self _⟩
  cases g with
  | desire =>
    obtain ⟨o, d⟩ := h
    obtain ⟨u, l, a⟩ := bg_2_62_anger p o t d
    obtain ⟨v, l', r⟩ := anger_ruins p u a
    exact ⟨v, Sorts.le_trans l l', r⟩
  | anger => exact anger_ruins p t h
  | greed => exact bg_16_21_greed p t h

/-- 16.21, the misreading that whoever dies with a gate open falls into hell, and that hell is the deplorable end of 6.40 and 9.31. Then no devotee could die
desiring anything, while 7.16 counts seekers of wealth among them. Not a contradiction. Uses `bg_9_31_devotee`. -/
theorem an_open_gate_is_not_yet_hell [Ch09.Textual] (misreading : ∀ p t, AtLifesEnd p t → (∃ g, GateOpen p t g) → EntersHell p t)
    (stronger : ∀ p t, EntersHell p t → DeplorableEnd p t) :
    ¬ ∃ p o t, DevotionVocab.Devoted p t ∧ AtLifesEnd p t ∧ Desires p o t :=
  fun ⟨p, o, t, d, e, w⟩ => bg_9_31_devotee p t d t (Sorts.le_refl t) (stronger p t (misreading p t e ⟨.desire, o, w⟩))

/-- 16.22: whoever is freed from the three gates no longer desires, sins or falls into hell, and reaches the highest Goal, which is attaining Krishna, and
release. Uses `Ch03.no_desire_no_sin`. Bridges: `interp_bg_6_highest_goal_releases`, `interp_bg_15_goal_is_attaining_krishna`. -/
theorem bg_16_22 [Ch03.Textual] [Ch06.Interp] [Ch15.Interp] [Textual] (p : Person) (t : Time) (h : FreedFromGates p t) :
    (∀ t', t ≼ t' → (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' ∧ ¬ EntersHell p t') ∧
      ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ AttainsKrishna p t' ∧ Released p t' := by
  constructor
  · intro t' l
    have n : ∀ o, ¬ Desires p o t' := fun o d => h t' l .desire ⟨o, d⟩
    exact ⟨n, no_desire_no_sin p t' n, fun x => let ⟨g, y⟩ := bg_16_21_gate p t' x; h t' l g y⟩
  · obtain ⟨t', l, g⟩ := bg_16_22_goal p t h (bg_16_22_good p t h)
    exact ⟨t', l, g, (Ch15.Interp.interp_bg_15_goal_is_attaining_krishna p t').1 g,
      Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 16.22 does not excuse Arjuna either: freed from the gates, he fights when the battle falls to him. Uses `Ch03.refusal_is_desire`. -/
theorem freed_from_the_gates_he_fights [Ch02.Textual] [Ch03.Textual] (t : Time) (oc : Occasion arjuna battle t)
    (h : FreedFromGates arjuna t) : Performs arjuna battle t :=
  Classical.byContradiction fun n => let ⟨o, d⟩ := refusal_is_desire t oc n
    h t (Sorts.le_refl t) .desire ⟨o, d⟩

/-! ## Block 5: scripture (16.23–16.24) -/

/-- 16.23 in full: whoever casts scripture aside and acts from desire has, while doing so, neither perfection, nor happiness, nor the highest Goal. The last two are
already so for anyone who desires. Uses `Ch02.bg_2_70_happy` and `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`, `interp_action_bondage_is_rebirth`,
`interp_bg_6_highest_goal_releases`. -/
theorem bg_16_23 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch06.Interp] [Textual] (p : Person)
    (t : Time) (c : CastsAsideScripture p t) (h : ∃ o, Desires p o t) : ¬ Perfected p t ∧ ¬ Happy p t ∧ ¬ AtHighestGoal p t :=
  ⟨Textual.bg_16_23 p t c h, fun y => let ⟨o, d⟩ := h; bg_2_70_happy p t y o d,
    fun g => desire_excludes_release p t (.inr h) (Ch06.Interp.interp_bg_6_highest_goal_releases p t g)⟩

/-- 16.24 and the battle. The chapter does not say that scripture enjoins the battle. *If* it does, Arjuna ought to fight when the battle falls to him; and even then
he has no right to the results (2.47). Uses `bg_2_47_result`. -/
theorem bg_16_24 [Ch02.Textual] [Textual] (t : Time) (oc : Occasion arjuna battle t) (h : ScriptureEnjoins arjuna battle) :
    Ought arjuna battle t ∧ ¬ HasRight arjuna .result :=
  ⟨bg_16_24_enjoined battle t h oc, bg_2_47_result⟩

/-- 16.24: what *can* be shown is that scripture does not forbid it. If the battle ever falls to Arjuna, he ought to fight (3.8), and he never ought to do what
scripture forbids. Uses `Ch03.bg_3_8_fight`. Bridges: `interp_arjuna_kshatriya`, `interp_bg_3_own_duty_obligatory`. -/
theorem scripture_does_not_forbid_the_battle [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (t : Time)
    (oc : Occasion arjuna battle t) : ¬ ScriptureForbids arjuna battle :=
  fun f => bg_16_24_forbidden battle t f (bg_3_8_fight t oc)

/-! ## Verses recorded as data -/

/-- 16.8 and 16.13–15: what the demoniac say. None of it is a premise. -/
def what_the_demoniac_say : List (Nat × String) := [
  (8, "The world is without truth, without foundation, without a God, born of mutual union, with desire as its cause; what else?"),
  (13, "This I have gained today, that desire I shall obtain; this is mine, and that wealth too will be mine"),
  (14, "I have slain that enemy, and I shall slay others too; I am the lord, the enjoyer, successful, powerful and happy"),
  (15, "I am rich and well-born; who else is like me? I shall sacrifice, I shall give, I shall rejoice")]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨16, 6, .krishna, "There are two creations of beings in this world, the divine and the demoniac; the divine has been told at length, now hear of the other"⟩,
  ⟨16, 8, .krishna, "They say that the world is without truth, without foundation and without a God"⟩,
  ⟨16, 9, .krishna, "Holding this view, of small understanding and fierce deeds, they come forth as enemies for the ruin of the world"⟩,
  ⟨16, 11, .krishna, "Beset with measureless cares that end only with death, they hold the enjoyment of desires to be the highest, sure that this is all"⟩,
  ⟨16, 12, .krishna, "Bound by hundreds of cords of hope, they strive to amass wealth by unjust means"⟩,
  ⟨16, 13, .krishna, "They say: this I have gained today"⟩,
  ⟨16, 14, .krishna, "They say: I have slain that enemy, I am the lord"⟩,
  ⟨16, 15, .krishna, "They say: who else is like me?"⟩,
  ⟨16, 17, .krishna, "Conceited and proud of wealth, they offer sacrifices in name only, for show and against the rule"⟩]

end Gita.Ch16
