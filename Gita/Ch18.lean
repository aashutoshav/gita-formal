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
import Gita.Ch17
import Gita.Ch01

/-!
# Chapter 18: Mokṣa-Sannyāsa Yoga

Built on `Core.lean` and all the other chapters, none of which is changed by it. It is the only chapter that uses chapter 1.

* `RenounceVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_18_<verse>`. `Interp` holds the one interpretive bridge.
* The threefold lists (18.7–9, 18.20–39) are *definitions*, as in chapter 17. A list is read whole, so a mixed case has no name.
* `recorded` lists the verses kept as data.
* The last block says what has become of Arjuna's argument of chapter 1.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Then or later" is read as before.

**Whose words count.** By decision of the project author, Krishna's words can be premises about how things are. Arjuna's words tell us only about Arjuna, whether he speaks before
the teaching or after it. So 18.73 is an event, and nothing is taught by it.

**Four readings decided by the project author.** Where a verse can be read in more than one way, the reading is taken that fits the rest. This is a choice, and it means that the fit is no evidence that
the poem agrees with itself. What the other readings would bring is shown in theorems.

* 18.47: one's own duty is never the *source* of a sin. The verse states no condition, and neither do we. Whoever does his duty out of greed can still sin, through the greed.
  See `bg_18_47` and `if_18_47_excused_everything`.
* 18.66: what "having given up all *dharmas*" means stays open. It is not refusing the battle (`giving_up_dharmas_is_not_refusing`).
* 18.2: *sannyāsa* and *tyāga* are two definitions, and are not said to be one.
* 18.73: at that moment Arjuna's delusion and doubt are gone, and he fights. That it lasts is not said (`if_it_lasted`).

**Kept open.** Whether there is one Self or many (18.20–21, see `bg_18_20_one_or_many`).

**The English of the data.**

* 18.7, 18.23: "*daily*" is added. *Niyata* is "obligatory, prescribed", as in 3.8.
* 18.13: "in the Vedanta, in which actions terminate" is *sāṅkhye kṛtānte*, "in the *Sankhya*, in its settled conclusion".
* 18.16: "the *Absolute Self*" is *ātmānaṁ kevalam*, "the Self *alone*" or "the *pure* Self". A choice of reading, not a flaw; four of the seven translators take it the second way.
* 18.17: "these creatures" is *imān lokān*, "these people".
* 18.21: "[as possessing distinct selves]" is the translator's note. So are the brackets of 18.26, 18.36, 18.42 and 18.51.
* 18.22: "one *form*" is *kārya*, "one *effect*".
* 18.28: "naive" is *prākṛta*, "*vulgar*".
* 18.35: "sensuality" is *mada*, "*conceit*".
* 18.37: "the purity of one's intellect" is *prasāda*, "the *serenity*"; *ātma-buddhi* can also be "the understanding of the Self".
* 18.40: "entity" is *sattva*, "*being*".
* 18.41: "born from *Nature*" is *svabhāva*, "one's *own nature*", not the *prakṛti* of 18.40.
* 18.45–46, 18.50: "success" is *siddhi*, the "*perfection*" of 12.10.
* 18.49: "through *monasticism*" is *sannyāsena*, "through *renunciation*"; "the state of one free from *duties*" is *naiṣkarmya*, "*actionlessness*", the word of 3.4.
* 18.54: "has attained the blissful Self" is *prasannātmā*, "is *serene*".
* 18.60: "duty" is *karma*, "*action*"; "indiscretion" is *moha*, "*delusion*".
* 18.66: "all forms of *rites and duties*" is only *sarva-dharmān*, "all *dharmas*".
* 18.67: "does not render service" is *aśuśrūṣu*, which can also be "does not wish to hear".
-/

namespace Gita.Ch18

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
open Gita.Ch17 hiding Textual recorded

/-! ## Vocabulary -/

/-- The threefold result of action (18.12). -/
inductive Fruit | undesirable | desirable | mixed
  deriving DecidableEq, Repr

/-- The five causes of every action (18.14). -/
inductive Cause | locus | agent | organs | activities | divine
  deriving DecidableEq, Repr

/-- What the tamasic deed does not consider (18.25). -/
inductive Concern | consequence | loss | harm | ability
  deriving DecidableEq, Repr

/-- Marks of agents that no earlier chapter has a word for (18.26–28). -/
inductive AgentMark
  | saysI | diligent                                                                          -- 18.26
  | cruel                                                                                     -- 18.27
  | vulgar | inflexible | deceitful | wicked | lazy | despondent | procrastinating            -- 18.28
  deriving DecidableEq, Repr

/-- What the intellect judges (18.30–31). -/
inductive Matter | actionAndWithdrawal | duty | fear | bondageAndFreedom | dharma
  deriving DecidableEq, Repr

/-- What the rajasic firmness holds on to (18.34). -/
inductive Aim | dharma | pleasure | wealth
  deriving DecidableEq, Repr

/-- What the tamasic firmness does not give up (18.35). -/
inductive Burden | sleep | fear | sorrow | despondency | conceit
  deriving DecidableEq, Repr

/-- "Like poison", "like nectar" (18.37–38). -/
inductive Savor | poison | nectar
  deriving DecidableEq, Repr

/-- Parts of the way of 18.51–53 that no earlier chapter has a word for. -/
inductive WayMark | pureIntellect | controlOfSpeechBodyMind | withoutForce | withoutPossessions
  deriving DecidableEq, Repr

/-- The natural duties of 18.42–44. -/
inductive VarnaDuty
  | calm | selfControl | austerity | purity | forbearance | rectitude | knowledge | realization | faith   -- 18.42
  | heroism | boldness | fortitude | skill | notRetreating | generosity | lordliness                      -- 18.43
  | agriculture | cattle | trade | service                                                               -- 18.44
  deriving DecidableEq, Repr

/-- Whose natural duty it is (18.42–44). Structured data. -/
def dutyOf : VarnaDuty → Varna
  | .calm | .selfControl | .austerity | .purity | .forbearance | .rectitude | .knowledge | .realization | .faith => .brahmana
  | .heroism | .boldness | .fortitude | .skill | .notRetreating | .generosity | .lordliness => .kshatriya
  | .agriculture | .cattle | .trade => .vaishya
  | .service => .shudra

class RenounceVocab [World] where
  /-- *kāmya*: an act of the kind that is prescribed for those who desire something (18.2). -/
  DesireAct : Act → Prop
  /-- Finds the act painful (18.8). -/
  FindsPainful : Person → Act → Time → Prop
  /-- Fears the trouble to the body (18.8). -/
  FearsTrouble : Person → Time → Prop
  /-- The act is agreeable (*kuśala*) to the person (18.10). -/
  Agreeable : Person → Act → Time → Prop
  /-- Hates the act (18.10). -/
  HatesAct : Person → Act → Time → Prop
  /-- That kind of result accrues to the person (18.12). -/
  Accrues : Person → Fruit → Time → Prop
  /-- That cause is at work in the person's act (18.14–15). -/
  CauseOf : Cause → Person → Act → Time → Prop
  /-- Sees the Self, it alone, as the agent (18.16). -/
  SeesSelfAsSoleAgent : Person → Time → Prop
  /-- "He sees" (18.16): sees matters as they are. -/
  SeesRightly : Person → Time → Prop
  /-- The intellect is not tainted (18.17). Of the person's intellect, and not of the Self, which is never tainted (13.32). -/
  IntellectUntainted : Person → Time → Prop
  /-- Sees one undecaying entity in all beings, undivided in the divided (18.20). What that entity is, is not said. -/
  SeesOneInAll : Person → Time → Prop
  /-- Sees in all beings many entities, each distinct (18.21). -/
  SeesManyDistinct : Person → Time → Prop
  /-- Clings to one effect as if it were all (18.22). -/
  ClingsToOneEffect : Person → Time → Prop
  /-- Does the act out of liking or dislike (18.23). -/
  FromLikeOrDislike : Person → Act → Time → Prop
  /-- Does the act with great strain (18.24). -/
  Strenuous : Person → Act → Time → Prop
  /-- Begins the act without regard to that (18.25). -/
  Disregards : Person → Act → Concern → Time → Prop
  HasAgentMark : Person → AgentMark → Time → Prop
  /-- Understands the matter as it is (18.30). -/
  Understands : Person → Matter → Time → Prop
  /-- Takes adharma for dharma, and everything for its opposite (18.32). -/
  Inverts : Person → Time → Prop
  /-- By unswerving yoga holds the workings of mind, breath and organs (18.33). -/
  HoldsByYoga : Person → Time → Prop
  /-- Holds on to that (18.34). -/
  HoldsOnTo : Person → Aim → Time → Prop
  /-- Does not give that up (18.35). -/
  DoesNotGiveUp : Person → Burden → Time → Prop
  /-- Joys (*sukha*, 18.36–39). -/
  Joy : Type
  AtFirst : Joy → Savor → Prop
  InTheEnd : Joy → Savor → Prop
  /-- One comes to delight in it by practice, and reaches the end of sorrow (18.36). -/
  ByPractice : Joy → Prop
  /-- It is born of a serene understanding (18.37). -/
  FromSerenity : Joy → Prop
  /-- It is born of that contact of organs and objects (18.38). -/
  FromContact : Joy → Contact → Prop
  /-- It deludes at first and in the end (18.39). -/
  DeludesThroughout : Joy → Prop
  /-- It is born of sleep, laziness and inadvertence (18.39). -/
  FromSleep : Joy → Prop
  /-- The quality is present in the person (18.40). Not that it binds him (`Binds`), nor that it predominates. -/
  GunaPresent : Guna → Person → Time → Prop
  /-- The duty is natural to the person, "born of his own nature" (18.41–44). -/
  NaturalTo : Person → VarnaDuty → Prop
  /-- Is devoted to the act as to his own work (*abhirata*, *nirata*, 18.45). -/
  DevotedToWork : Person → Act → Time → Prop
  /-- **The act, as the person does it, is the source of a sin** (18.47). `IncursSin` says only that a person sins at a time, and not through what. The verse says "*doing* it, one does not incur
  sin", and this is the word for it.

  **Decided by the project author.** -/
  SourceOfSin : Person → Act → Time → Prop
  /-- The act is surrounded by evil (*doṣa*, 18.48), the word of 1.38–39. Not sin (*pāpa*, *kilbiṣa*). -/
  HasEvil : Act → Prop
  HasWayMark : Person → WayMark → Time → Prop
  /-- The person's devotion is supreme (18.54, 18.68). Used through `SupremeDevotion`. -/
  DevotionSupreme : Person → Time → Prop
  /-- What the person has reached at that time is by Krishna's grace (*prasāda*, 18.56, 18.58, 18.62, 18.73). That it is by grace *alone* is not said, nor how grace, devotion and Knowledge share the work. -/
  ByGrace : Person → Time → Prop
  /-- Has crossed all difficulties (18.58). -/
  CrossedDifficulties : Person → Time → Prop
  /-- Does not listen to Krishna, out of egoism (18.58). -/
  WillNotListen : Person → Time → Prop
  /-- Has resolved not to do the act (18.59). -/
  ResolvesNot : Person → Act → Time → Prop
  /-- Does the act helplessly, driven by his own nature (18.59–60). -/
  Helplessly : Person → Act → Time → Prop
  /-- Krishna, in the heart, turns the person round as if mounted on a machine (18.61). -/
  Turned : Person → Time → Prop
  /-- "Do as you like" (18.63): it is left to the person. -/
  LeftToChoose : Person → Time → Prop
  /-- Has given up all *dharmas* (18.66). **What it means is left open, by decision of the project author.** -/
  GivesUpDharmas : Person → Time → Prop
  /-- Krishna has freed the person from sins (18.66, "I will free you"). It does not mean that he is a real agent (4.13). -/
  FreedByKrishna : Person → Time → Prop
  /-- Hears this teaching (18.71). -/
  HearsThis : Person → Time → Prop
  /-- The moment at which Arjuna answers in 18.73. -/
  answer : Time

export RenounceVocab (DesireAct FindsPainful FearsTrouble Agreeable HatesAct Accrues CauseOf SeesSelfAsSoleAgent SeesRightly IntellectUntainted
  SeesOneInAll SeesManyDistinct ClingsToOneEffect FromLikeOrDislike Strenuous Disregards HasAgentMark Understands Inverts HoldsByYoga HoldsOnTo DoesNotGiveUp
  Joy AtFirst InTheEnd ByPractice FromSerenity FromContact DeludesThroughout FromSleep GunaPresent NaturalTo DevotedToWork SourceOfSin HasEvil HasWayMark
  DevotionSupreme ByGrace CrossedDifficulties WillNotListen ResolvesNot Helplessly Turned LeftToChoose GivesUpDharmas FreedByKrishna HearsThis answer)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab] [SupremeVocab] [NatureVocab] [FaithVocab] [RenounceVocab]

/-! ### Renunciation (18.2–12) -/

/-- 18.2: *sannyāsa*, giving up the acts prescribed for those who desire something.

**Decided by the project author:** kept apart from `Tyaga`. -/
def Sannyasa (p : Person) (t : Time) : Prop := ∀ a, DesireAct a → ¬ Performs p a t

/-- 18.2, 18.11: *tyāga*, giving up the results of all acts. 18.11: whoever does so is called a *tyāgin*. -/
def Tyaga (p : Person) (t : Time) : Prop := ∀ a, ¬ SeeksResult p a t

/-- To leave undone an act that falls to one. -/
def LeavesUndone (p : Person) (a : Act) (t : Time) : Prop := Occasion p a t ∧ ¬ Performs p a t

/-- 18.7: tamasic *tyāga*. An obligatory act is left undone out of delusion. -/
structure TamasicTyaga (p : Person) (a : Act) (t : Time) : Prop where
  obligatory : Obligatory p a
  undone : LeavesUndone p a t
  deluded : Deluded p t

/-- 18.8: rajasic *tyāga*. An act is left undone because it is painful, out of fear of trouble to the body. -/
structure RajasicTyaga (p : Person) (a : Act) (t : Time) : Prop where
  undone : LeavesUndone p a t
  painful : FindsPainful p a t
  fear : FearsTrouble p t

/-- 18.9: sattvic *tyāga*. The obligatory act *is done*, because it is to be done, without attachment to it and without seeking its result. -/
structure SattvicTyaga (p : Person) (a : Act) (t : Time) : Prop where
  obligatory : Obligatory p a
  performs : Performs p a t
  duty : HoldsAsDuty p a t
  no_attachment : ¬ ClingsToAct p a t
  no_result : ¬ SeeksResult p a t

/-! ### The threefold lists (18.20–39)

Definitions, read whole, and not linked to the quality that predominates in the person. **Accepted by the project author.** -/

/-- 18.20–22: the kinds of knowledge. -/
def KnowledgeOfKind (p : Person) (t : Time) : Guna → Prop
  | .sattva => SeesOneInAll p t
  | .rajas => SeesManyDistinct p t
  | .tamas => ClingsToOneEffect p t

/-- 18.23: sattvic action. -/
structure SattvicAction (p : Person) (a : Act) (t : Time) : Prop where
  obligatory : Obligatory p a
  performs : Performs p a t
  no_attachment : ¬ ClingsToAct p a t
  no_like_or_dislike : ¬ FromLikeOrDislike p a t
  no_result : ¬ SeeksResult p a t

/-- 18.24: rajasic action. -/
structure RajasicAction (p : Person) (a : Act) (t : Time) : Prop where
  performs : Performs p a t
  motive : SeeksResult p a t ∨ Proud p t
  strenuous : Strenuous p a t

/-- 18.25: tamasic action. -/
structure TamasicAction (p : Person) (a : Act) (t : Time) : Prop where
  performs : Performs p a t
  deluded : Deluded p t
  heedless : ∀ x, Disregards p a x t

/-- 18.26: the sattvic agent. -/
structure SattvicAgent (p : Person) (t : Time) : Prop where
  no_attachment : ∀ a, ¬ ClingsToAct p a t
  no_talk_of_I : ¬ HasAgentMark p .saysI t
  fortitude : HasQuality p .fortitude t
  diligence : HasAgentMark p .diligent t
  even : EvenIn p .successFailure t

/-- 18.27: the rajasic agent. -/
structure RajasicAgent (p : Person) (t : Time) : Prop where
  attached : ∃ o, AttachedTo p o t
  results : ∃ a, SeeksResult p a t
  greedy : Greedy p t
  cruel : HasAgentMark p .cruel t
  unclean : ¬ HasTrait p .pure t
  joy_and_sorrow : ¬ EvenIn p .happinessSorrow t

/-- 18.28: the tamasic agent. "Unsteady" is *ayukta*, the word of 2.66. -/
structure TamasicAgent (p : Person) (t : Time) : Prop where
  unsteady : ¬ Disciplined p t
  marks : ∀ m, m = .vulgar ∨ m = .inflexible ∨ m = .deceitful ∨ m = .wicked ∨ m = .lazy ∨ m = .despondent ∨ m = .procrastinating → HasAgentMark p m t

/-- 18.30–32: the kinds of intellect. The sattvic understands; the rajasic misjudges dharma and duty; the tamasic takes everything for its opposite. -/
def IntellectOfKind (p : Person) (t : Time) : Guna → Prop
  | .sattva => ∀ m, m ≠ .dharma → Understands p m t
  | .rajas => ¬ Understands p .dharma t ∧ ¬ Understands p .duty t
  | .tamas => Inverts p t

/-- 18.33–35: the kinds of firmness. -/
def FirmnessOfKind (p : Person) (t : Time) : Guna → Prop
  | .sattva => HoldsByYoga p t
  | .rajas => (∀ x, HoldsOnTo p x t) ∧ ∃ a, SeeksResult p a t
  | .tamas => ∀ x, DoesNotGiveUp p x t

/-- 18.36–39: the kinds of joy. The first line of 18.36 announces the three; its second line is taken with the sattvic joy, as the translator's note says two commentators do. -/
def JoyOfKind (j : Joy) : Guna → Prop
  | .sattva => ByPractice j ∧ AtFirst j .poison ∧ InTheEnd j .nectar ∧ FromSerenity j
  | .rajas => (∃ c, FromContact j c) ∧ AtFirst j .nectar ∧ InTheEnd j .poison
  | .tamas => DeludesThroughout j ∧ FromSleep j

/-! ### The way to Brahman (18.51–54) -/

/-- 18.51–53: the one who is fit for becoming Brahman. "Rejecting objects" is read as not dwelling on them. -/
structure WayToBrahman (p : Person) (t : Time) : Prop where
  marks : ∀ m, HasWayMark p m t
  self_control : MindControlled p t
  no_objects : ∀ o, ¬ DwellsOn p o t
  no_likes : FreeOfLikesDislikes p t
  solitude : HasMark p .seeksSolitude t
  eats_little : ¬ GivenTo p .overeating t
  meditation : ∀ t', t ≼ t' → Practices p t'
  dispassion : Dispassionate p t
  no_egoism : ¬ Proud p t
  no_arrogance : ¬ HasVice p .arrogance t
  no_desire : ∀ o, ¬ Desires p o t
  no_anger : ¬ Angry p t
  no_mine : ¬ MeAndMine p t
  peace : Peaceful p t

/-- 18.54, 18.68: supreme devotion to Krishna. It is devotion, and supreme. -/
structure SupremeDevotion (p : Person) (t : Time) : Prop where
  devoted : DevotionVocab.Devoted p t
  supreme : DevotionSupreme p t

/-! ## Textual premises -/

class Textual : Prop where
  -- Renunciation
  /-- 18.5: sacrifice, gift and austerity are to be done, and not given up. -/
  bg_18_5_ought : ∀ p a t, IsPractice a → Occasion p a t → Ought p a t
  /-- 18.5: they purify the wise. "The wise" are the *manīṣin* of 2.51, and "purify" is the word of 4.10. -/
  bg_18_5_purify : ∀ p a t, Enlightened p t → IsPractice a → Performs p a t → ∃ t', t ≼ t' ∧ Purified p t'
  /-- 18.7: to give up an obligatory act is not proper. Read as: when it falls to one, one ought to do it. Said of everyone, while 3.8 was said to Arjuna and 3.25 of the enlightened.

  **Accepted by the project author.** -/
  bg_18_7 : ∀ p a t, Obligatory p a → Occasion p a t → Ought p a t
  /-- 18.8: whoever gives up in the rajasic way does not get the fruit of *tyāga*. The fruit is read as the peace of 12.12, "from *tyāga*, peace at once".

  **Accepted by the project author.** -/
  bg_18_8 : ∀ p a t, RajasicTyaga p a t → ¬ Peaceful p t
  /-- 18.10: the *tyāgin* filled with sattva, his doubts cut, does not hate a disagreeable act, nor is he attached to an agreeable one. "Wise" is not encoded. -/
  bg_18_10 : ∀ p a t, Tyaga p t → GunaVocab.Predominates p .sattva t → ¬ Doubting p t →
    (¬ Agreeable p a t → ¬ HatesAct p a t) ∧ (Agreeable p a t → ¬ ClingsToAct p a t)
  /-- 18.12: after death results accrue to those who are not *tyāgins*. "After death" is read from life's end on.

  **Accepted by the project author.** -/
  bg_18_12_accrues : ∀ p t, AtLifesEnd p t → ¬ Tyaga p t → ∃ t' f, t ≼ t' ∧ Accrues p f t'
  /-- 18.12: but never to the *sannyāsins*. They are set against the non-*tyāgins*, and so are read as the *tyāgins* of 18.11.

  **Decided by the project author.** -/
  bg_18_12_never : ∀ p t, AtLifesEnd p t → Tyaga p t → ∀ t' f, t ≼ t' → ¬ Accrues p f t'
  -- Who acts
  /-- 18.13–15: whatever one does, right or wrong, these five are its causes. The agent is one of the five.

  **Accepted by the project author.** -/
  bg_18_14 : ∀ p a t, Performs p a t → ∀ c, CauseOf c p a t
  /-- 18.16: this being so, whoever sees the Self alone as the agent does not see.

  **Accepted by the project author.** -/
  bg_18_16 : ∀ p t, SeesSelfAsSoleAgent p t → ¬ SeesRightly p t
  /-- 18.17: whoever is without the notion of an I that acts, with intellect untainted, does not kill even when he kills. "Does not kill" is read with 4.13 and 4.20: he performs the deed and does not
  really do it.

  **Accepted by the project author.** -/
  bg_18_17_kills : ∀ p a t, ¬ ThinksDoer p t → IntellectUntainted p t → Performs p a t → ¬ ReallyDoes p a t
  /-- 18.17: nor is he bound.

  **Accepted by the project author.** -/
  bg_18_17_bound : ∀ p t, ¬ ThinksDoer p t → IntellectUntainted p t → ¬ BoundByAction p t
  /-- 18.40: no being on earth or among the gods is free of the three qualities. Read of whoever has a body, and as: the three are present in him. That nobody is *beyond* them (14.20–26) is not
  said; see `present_is_not_binding`.

  **Accepted by the project author.** -/
  bg_18_40 : ∀ p b g t, Wears p b t → GunaPresent g p t
  -- One's own duty
  /-- 18.41–44: these duties are natural to those of each order. The verses trace them to the qualities born of one's own nature, and do not mention birth. (*Sahaja*, "born with one", comes in 18.48.)

  **Accepted by the project author.** -/
  bg_18_41 : ∀ p d, OfVarna p (dutyOf d) → NaturalTo p d
  /-- 18.45: whoever is devoted to his own work attains perfection, then or later. -/
  bg_18_45 : ∀ p a t, Svadharma p a → DevotedToWork p a t → ∃ t', t ≼ t' ∧ Perfected p t'
  /-- 18.46: by worshipping Him with his own work one attains perfection. "Worshipping with it" is `ForGod`, as in 3.30 and 9.27. -/
  bg_18_46 : ∀ p a t, Svadharma p a → Performs p a t → ForGod p a t → ∃ t', t ≼ t' ∧ Perfected p t'
  /-- 18.47: one's own duty is called *niyata*, "set" by one's own nature. *Niyata* is the "obligatory" of 3.8 and 18.7. So chapter 3's bridge `interp_bg_3_own_duty_obligatory` now has a verse to
  rest on.

  **Accepted by the project author.** -/
  bg_18_47_niyata : ∀ p a, Svadharma p a → Obligatory p a
  /-- 18.47: doing it, one incurs no sin. Read without any condition, and of the deed: one's own duty is never the source of a sin. It does not say that the person cannot sin in some other way
  meanwhile.

  **Decided by the project author.** -/
  bg_18_47 : ∀ p a t, Svadharma p a → Performs p a t → ¬ SourceOfSin p a t
  /-- 18.48: all undertakings are surrounded by evil, as fire by smoke. -/
  bg_18_48 : ∀ a, HasEvil a
  -- The way to release
  /-- 18.50: whoever has attained perfection attains Brahman, then or later. "Attains Brahman" is `InBrahman`, as in 4.31.

  **Accepted by the project author.** -/
  bg_18_50 : ∀ p t, Perfected p t → ∃ t', t ≼ t' ∧ InBrahman p t'
  /-- 18.51–53: whoever has all this is fit for becoming Brahman, in the words of 14.26.

  **Accepted by the project author.** -/
  bg_18_53 : ∀ p t, WayToBrahman p t → FitForBrahman p t
  /-- 18.53–54: and becomes Brahman. 18.54 begins with the one who has. Read as: then or later. This gives the word of 14.26 its sequel; compare decision 131.

  **Accepted by the project author.** -/
  bg_18_54_becomes : ∀ p t, FitForBrahman p t → ∃ t', t ≼ t' ∧ InBrahman p t'
  /-- 18.54: he is serene. -/
  bg_18_54_serene : ∀ p t, InBrahman p t → Serene p t
  /-- 18.54: the same toward all beings. The converse of 5.19. -/
  bg_18_54_same : ∀ p t, InBrahman p t → SeesSameness p t
  /-- 18.54: he attains supreme devotion to Me, then or later.

  **Accepted by the project author.** -/
  bg_18_54_devotion : ∀ p t, InBrahman p t → ∃ t', t ≼ t' ∧ SupremeDevotion p t'
  /-- 18.56, 18.62: whoever takes refuge in Krishna, and so reaches the eternal state, reaches it by his grace. That he reaches it is 9.32.

  **Accepted by the project author.** -/
  bg_18_56 : ∀ p t t', TakesRefuge p t → t ≼ t' → AtHighestGoal p t' → ByGrace p t'
  /-- 18.58: with your mind on Me you will cross all difficulties by My grace.

  **Accepted by the project author.** -/
  bg_18_58_crosses : ∀ t, MindOnKrishna arjuna t → ∃ t', t ≼ t' ∧ CrossedDifficulties arjuna t' ∧ ByGrace arjuna t'
  /-- 18.58: if out of egoism you will not listen, you will be destroyed. The verb is that of 2.63 and 4.40, so it is `Ruined`, and not the deplorable end of 6.40 and 9.31.

  **Accepted by the project author.** -/
  bg_18_58_ruin : ∀ t, WillNotListen arjuna t → ∃ t', t ≼ t' ∧ Ruined arjuna t'
  -- Nature, the Lord and choice
  /-- 18.59–60: the resolve not to fight, made out of egoism, is vain. Your nature will drive you, and you will do helplessly what in delusion you do not wish to do.

  **Accepted by the project author.** -/
  bg_18_59 : ∀ t, ResolvesNot arjuna battle t → Proud arjuna t → ∃ t', t ≼ t' ∧ Performs arjuna battle t' ∧ Helplessly arjuna battle t'
  /-- 18.61: the Lord in the heart of all beings turns them, by Maya, as if mounted on a machine.

  **Accepted by the project author.** -/
  bg_18_61 : ∀ p b t, Wears p b t → Turned p t
  /-- 18.62: whoever takes refuge finds supreme peace, then or later. Said to Arjuna; read of anyone, as 9.32.

  **Accepted by the project author.** -/
  bg_18_62 : ∀ p t, TakesRefuge p t → ∃ t', t ≼ t' ∧ Peaceful p t'
  /-- 18.63: reflect on it fully, and do as you like.

  **Accepted by the project author.** -/
  bg_18_63 : LeftToChoose arjuna now
  /-- 18.64–65: you are dear to Me. -/
  bg_18_64 : DearToKrishna arjuna now
  /-- 18.66: having given up all *dharmas*, take refuge in Me *alone* (*mām ekam*); *I* will free you from *all* sins (*sarva-pāpebhyaḥ*).
  "Alone" is read as in 7.14. Freed from all sins: he carries none from before, and incurs none. That he never sins again is not said.

  An earlier version said that from some time on he sins no more, and left out the sins already committed and who frees him. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_18_66 : ∀ t, GivesUpDharmas arjuna t → TakesRefuge arjuna t → ¬ ResortsToOthers arjuna t →
    ∃ t', t ≼ t' ∧ FreedByKrishna arjuna t' ∧ FreeOfSin arjuna t'
  /-- 18.71: whoever hears this with faith and without caviling comes to the good worlds of those who do good deeds, the worlds of 6.41. "Freed" (*mukta*) is not encoded: it is not said from what. -/
  bg_18_71 : ∀ p t, HearsThis p t → Faithful p t → ¬ FaultFinder p t → ∃ t', t ≼ t' ∧ InRighteousWorlds p t'
  -- Arjuna's answer: an event, told by Arjuna about himself
  /-- 18.73 comes after the teaching. -/
  bg_18_73_after : now ≼ answer
  /-- 18.73: "my delusion is destroyed". Read as true at that moment. Krishna had just asked about it (18.72). In 11.1 Arjuna said that "*this* delusion" had gone; here it is delusion without any
  restriction.

  **Decided by the project author.** -/
  bg_18_73_undeluded : ¬ Deluded arjuna answer
  /-- 18.73: "my memory is regained". -/
  bg_18_73_memory : ¬ MemoryFailed arjuna answer
  /-- 18.73: "my doubt is gone". -/
  bg_18_73_no_doubt : ¬ Doubting arjuna answer
  /-- 18.73: "by your grace". -/
  bg_18_73_grace : ByGrace arjuna answer
  /-- 18.73: "I will do as you say". Read as: then or later he fights.

  **Decided by the project author.** -/
  bg_18_73_fights : ∃ t, answer ≼ t ∧ Performs arjuna battle t

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- The battle that had fallen to Arjuna in 1.22 is still before him when he answers. No verse of chapter 18 says so; it is plain from the story, and "I stand" (18.73) suggests it. Without it 18.73 still says that
  he will fight, but not that he fights while he is free of delusion, and 1.36 could not be denied without a condition.

  **Accepted by the project author.** -/  interp_bg_18_battle_still_before_him : Occasion arjuna battle answer

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch07.Textual Ch08.Textual Textual

/-! ## Block 1: renunciation (18.2–18.12) -/

/-- 18.2: how the two definitions meet. If an act of the kind prescribed for the desirous is only ever done for its result, then *tyāga* includes *sannyāsa*. 18.2 does not say so. -/
theorem tyaga_includes_sannyasa_if (for_results : ∀ p a t, DesireAct a → Performs p a t → SeeksResult p a t) (p : Person) (t : Time) (h : Tyaga p t) :
    Sannyasa p t :=
  fun a d f => h a (for_results p a t d f)

/-- 18.2, if the two were the same: then whoever does his obligatory duty and merely keeps away from the acts prescribed for the desirous would be released at once. Uses `Ch06.bg_6_1`. -/
theorem if_the_two_were_one [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] (same : ∀ p t, Sannyasa p t ↔ Tyaga p t) (p : Person) (a : Act) (t : Time)
    (o : Obligatory p a) (f : Performs p a t) (h : Sannyasa p t) : Released p t :=
  (Ch06.bg_6_1 p a t o f ((same p t).1 h)).2.2

/-- 18.12, if the *sannyāsin* were only the formal renouncer of 5.2: then every *tyāgin* would have to be one by life's end. Uses `bg_18_12_never`. -/
theorem if_only_the_formal_renouncer [Textual] (stronger : ∀ p t, AtLifesEnd p t → ¬ RenouncesActions p t → ∃ t' f, t ≼ t' ∧ Accrues p f t') (p : Person) (t : Time)
    (e : AtLifesEnd p t) (h : Tyaga p t) : RenouncesActions p t :=
  Classical.byContradiction fun n => let ⟨t', f, l, x⟩ := stronger p t e n; bg_18_12_never p t e h t' f l x

/-- 18.5–6: sacrifice, gift and austerity are to be done; and whoever does them as his obligatory duty, seeking no result of any act, is a *sannyāsin* in the sense of 6.1, and released. Uses `Ch06.bg_6_1`. -/
theorem bg_18_6 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (a : Act) (t : Time) (i : IsPractice a) (oc : Occasion p a t) :
    Ought p a t ∧ (Obligatory p a → Performs p a t → Tyaga p t → Monk p t ∧ Released p t) :=
  ⟨bg_18_5_ought p a t i oc, fun o f h => let ⟨m, _, r⟩ := Ch06.bg_6_1 p a t o f h; ⟨m, r⟩⟩

/-- 18.7 and 18.9: the sattvic *tyāga* does the act, the tamasic leaves it undone. So giving up is not doing nothing. -/
theorem true_tyaga_acts (p : Person) (a : Act) (t : Time) (s : SattvicTyaga p a t) : ¬ LeavesUndone p a t ∧ ¬ TamasicTyaga p a t ∧ ¬ RajasicTyaga p a t :=
  ⟨fun u => u.2 s.performs, fun x => x.undone.2 s.performs, fun x => x.undone.2 s.performs⟩

/-- **18.7 applied to Arjuna.** If he leaves the battle when it falls to him, that is the tamasic *tyāga*: he is deluded, whatever he calls it, and the act was obligatory. Uses `Ch03.refusal_is_desire`, `bg_3_39` and
`bg_3_40`. Bridge: `Ch02.interp_arjuna_kshatriya`. -/
theorem leaving_the_battle_is_tamasic [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (t : Time) (oc : Occasion arjuna battle t) (n : ¬ Performs arjuna battle t) :
    TamasicTyaga arjuna battle t ∧ Ought arjuna battle t :=
  have ob : Obligatory arjuna battle := bg_18_47_niyata _ _ bg_2_31.1
  let ⟨_, d⟩ := refusal_is_desire t oc n
  ⟨⟨ob, ⟨oc, n⟩, bg_3_40 _ t (bg_3_39 _ _ t d)⟩, bg_18_7 _ _ t ob oc⟩

/-- 18.8: leaving the battle because it is painful gives neither peace nor sinlessness. Compare 1.29–30. Uses `bg_2_33_sin`. -/
theorem bg_18_8_arjuna [Ch02.Textual] [Textual] (t : Time) (h : RajasicTyaga arjuna battle t) : ¬ Peaceful arjuna t ∧ IncursSin arjuna t :=
  ⟨bg_18_8 _ _ t h, bg_2_33_sin t h.undone.1 h.undone.2⟩

/-- 18.11: nobody with a body can give up acts entirely. This is 3.5. -/
theorem bg_18_11 [Ch03.Textual] (p : Person) (b : Body) (t : Time) (_ : Wears p b t) : ∃ a, Performs p a t := bg_3_5 p t

/-- 18.12 with 6.1: whoever at life's end does his obligatory duty and seeks no result is released, and no result ever accrues to him. Uses `Ch06.bg_6_1`. -/
theorem bg_18_12 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (a : Act) (t : Time) (e : AtLifesEnd p t) (o : Obligatory p a)
    (f : Performs p a t) (h : Tyaga p t) : Released p t ∧ ∀ t' x, t ≼ t' → ¬ Accrues p x t' :=
  ⟨(Ch06.bg_6_1 p a t o f h).2.2, bg_18_12_never p t e h⟩

/-! ## Block 2: who acts (18.13–18.17) -/

/-- 18.14, 18.16 with 13.32: the agent is among the causes of every deed, and the agent is not the Self. "Agent" is a word of its own, and the person performs. Uses `Ch13.bg_13_32_acts`. -/
theorem the_agent_is_not_the_self [Ch13.Textual] [Textual] (p : Person) (a : Act) (t : Time) (f : Performs p a t) :
    CauseOf .agent p a t ∧ ¬ SelfDoes (selfOf p) a t ∧ ¬ (CauseOf .agent p a t → SelfDoes (selfOf p) a t) :=
  have c := bg_18_14 p a t f .agent
  have n := Ch13.Textual.bg_13_32_acts (selfOf p) a t
  ⟨c, n, fun h => n (h c)⟩

/-- **18.17: he kills and does not kill, is not bound, and does not sin.** The verse has two conditions: no notion of an I that acts, and an untainted intellect. Sinlessness follows, since whoever sins is bound
(`Ch05.sin_binds`). Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_18_17 [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (p : Person) (a : Act) (t : Time) (n : ¬ ThinksDoer p t) (u : IntellectUntainted p t)
    (f : Performs p a t) : ¬ ReallyDoes p a t ∧ ¬ BoundByAction p t ∧ ¬ IncursSin p t :=
  ⟨bg_18_17_kills p a t n u f, bg_18_17_bound p t n u, fun s => bg_18_17_bound p t n u (sin_binds p t s).1⟩

/-- 18.17 is no license. Whoever sins, whatever he does, thinks of himself as the doer or has a tainted intellect. Uses `Ch05.sin_binds`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem no_license [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (p : Person) (t : Time) (s : IncursSin p t) :
    ThinksDoer p t ∨ ¬ IntellectUntainted p t :=
  Classical.byContradiction fun h =>
    bg_18_17_bound p t (fun d => h (.inl d)) (Classical.byContradiction fun u => h (.inr u)) (sin_binds p t s).1

/-! ## Block 3: the threefold lists (18.18–18.40) -/

/-- **18.20–21 do not decide between one Self and many.** What would: that what the sattvic knowledge sees as one is everyone's Self would give one Self; that what the rajasic sees as distinct really are different
Selves would give many. The verses say only what each knowledge sees, and of which quality it is. The first stands higher, which leans toward one entity; that this entity is the Self of each is not said. -/
theorem bg_18_20_one_or_many :
    ((∀ p t, SeesOneInAll p t → ∀ q r, selfOf q = selfOf r) → (∃ p t, SeesOneInAll p t) → ∀ q r : Person, selfOf q = selfOf r) ∧
      ((∀ p t, SeesManyDistinct p t → ∃ q r, selfOf q ≠ selfOf r) → (∃ p t, SeesManyDistinct p t) → ∃ q r : Person, selfOf q ≠ selfOf r) :=
  ⟨fun h ⟨p, t, s⟩ => h p t s, fun h ⟨p, t, s⟩ => h p t s⟩

/-- 18.20: sattvic knowledge is not said to be the Knowledge of 4.34–39. If it were, nobody who has it could desire anything, then or ever after. Uses `Ch04.knowledge_ends_desire`. -/
theorem if_sattvic_knowledge_were_Knowledge [Ch03.Textual] [Ch04.Textual] (stronger : ∀ p t, SeesOneInAll p t → HasKnowledge p t) (p : Person) (t : Time) (s : SeesOneInAll p t) :
    ∀ t', t ≼ t' → ∀ o, ¬ Desires p o t' :=
  fun t' l => (knowledge_ends_desire p t (stronger p t s) t' l).1

/-- 18.23 with 18.9: a sattvic act held to be a duty is a sattvic *tyāga*. The two verses describe the same way of acting. -/
theorem sattvic_action_is_tyaga (p : Person) (a : Act) (t : Time) (s : SattvicAction p a t) (d : HoldsAsDuty p a t) : SattvicTyaga p a t :=
  ⟨s.obligatory, s.performs, d, s.no_attachment, s.no_result⟩

/-- 18.23, 18.25: the battle can be a sattvic act, although it does harm (*hiṁsā*, 18.25). What makes a deed tamasic is delusion and disregard of the harm, not the harm. Bridge: `Ch02.interp_arjuna_kshatriya`. -/
theorem the_battle_can_be_sattvic [Ch02.Textual] [Ch02.Interp] [Textual] (t : Time) (f : Performs arjuna battle t) (c : ¬ ClingsToAct arjuna battle t)
    (l : ¬ FromLikeOrDislike arjuna battle t) (r : ¬ SeeksResult arjuna battle t) (u : ¬ Deluded arjuna t) :
    SattvicAction arjuna battle t ∧ ¬ TamasicAction arjuna battle t :=
  ⟨⟨bg_18_47_niyata _ _ bg_2_31.1, f, c, l, r⟩, fun x => u x.deluded⟩

/-- 18.26 with 2.48: whoever is in yoga is even in success and failure, and whoever is a rajasic agent is not in yoga. -/
theorem the_rajasic_agent_has_no_yoga (p : Person) (t : Time) (r : RajasicAgent p t) : ¬ Yoga p t := fun y => r.joy_and_sorrow (y _)

/-- 18.27: greed is a mark of the rajasic agent, and so he is on the way to ruin. Uses `Ch16.bg_16_21_greed`. -/
theorem the_rajasic_agent_is_ruined [Ch16.Textual] (p : Person) (t : Time) (r : RajasicAgent p t) : ∃ t', t ≼ t' ∧ Ruined p t' :=
  Ch16.Textual.bg_16_21_greed p t r.greedy

/-- 18.30–31: a sattvic intellect is not a rajasic one, for it understands what is to be done. -/
theorem sattvic_intellect_is_not_rajasic (p : Person) (t : Time) : ¬ (IntellectOfKind p t .sattva ∧ IntellectOfKind p t .rajas) :=
  fun ⟨s, r⟩ => r.2 (s .duty nofun)

/-- 18.38 with 5.22 and 2.14: the contact from which a rajasic joy comes also brings sorrow, and passes. This is why it is like poison in the end. Uses `Ch05.bg_5_22`. -/
theorem bg_18_38 [Ch02.Textual] [Ch05.Textual] (j : Joy) (c : Contact) (_ : FromContact j c) (h : Produces c .happiness) : Produces c .sorrow ∧ Transient (.contact c) :=
  Ch05.bg_5_22 c h

/-- **18.40 against 14.20–26.** If "not free of the qualities" meant "not beyond them", nobody could die released. So it is read as: they are present. Uses `Ch14.release_is_transcending`. Bridge:
`interp_bg_14_binding_is_attachment`. -/
theorem present_is_not_binding [Ch02.Textual] [Ch08.Textual] [Ch13.Textual] [Ch14.Textual] [Ch14.Interp] (misreading : ∀ p b t, Wears p b t → ¬ BeyondGunas p t) :
    ¬ ∃ p b t, Wears p b t ∧ AtLifesEnd p t ∧ Released p t :=
  fun ⟨p, b, t, w, e, r⟩ => misreading p b t w ((Ch14.release_is_transcending p b t w e).1 r)

/-- 18.40 with 14.22–25: one who is beyond the qualities and has a body has all three present in him, and is not bound. Uses `Ch14.bg_14_20_free`. Bridge: `Ch02.interp_action_bondage_is_rebirth`. -/
theorem bg_18_40_beyond [Ch02.Interp] [Ch14.Textual] [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t) (h : BeyondGunas p t) :
    (∀ g, GunaPresent g p t) ∧ Released p t ∧ ¬ BoundByAction p t :=
  have r := Ch14.Textual.bg_14_20_free p t h
  ⟨fun g => bg_18_40 p b g t w, r, fun x => interp_action_bondage_is_rebirth p t x r⟩

/-! ## Block 4: one's own duty (18.41–18.48) -/

/-- 18.43: not retreating from battle is natural to Arjuna. Bridge: `Ch02.interp_arjuna_kshatriya`. -/
theorem bg_18_43 [Ch02.Interp] [Textual] : NaturalTo arjuna .notRetreating := bg_18_41 _ _ interp_arjuna_kshatriya

/-- **18.43 and chapter 3's bridge `interp_bg_3_alms_not_kshatriya`.** Living on alms is not in the list. It follows that it is not a kshatriya's own duty only if the list is complete, that is, if each of his duties exercises
something in it, and living on alms exercises nothing in it. The verse does not say that it is. So it supports the bridge and does not prove it. -/
theorem alms_not_kshatriya_if (Exercises : Act → VarnaDuty → Prop) (complete : ∀ p a, OfVarna p .kshatriya → Svadharma p a → ∃ d, dutyOf d = .kshatriya ∧ Exercises a d)
    (alms_none : ∀ d, dutyOf d = .kshatriya → ¬ Exercises alms d) (p : Person) (k : OfVarna p .kshatriya) : ¬ Svadharma p alms :=
  fun s => let ⟨d, e, x⟩ := complete p alms k s; alms_none d e x

/-- 18.46: "from whom beings come, and by whom all this is pervaded". Both are true of Krishna. Uses `bg_2_24_omnipresent`, `bg_2_28` and `bg_7_6_origin`. -/
theorem bg_18_46_him [Ch02.Textual] [Ch07.Textual] (b : Body) (e : Entity) : FromKrishna (.body b) ∧ Pervades (selfOf krishna) e :=
  let ⟨_, u, _, _, _, _, m, _⟩ := bg_2_28 b
  ⟨(bg_7_6_origin _ u m).1, bg_2_24_omnipresent _ e⟩

/-- 18.47: one's own duty, though defective, is better than another's. The words are those of 3.35, and so is the proof. -/
theorem bg_18_47_better [Ch03.Textual] (p : Person) (a a' : Act) (s : Svadharma p a) (n : ¬ Svadharma p a') : BetterFor p a a' := bg_3_35 p a a' s n

/-- **18.47 for Arjuna: the battle is never the source of a sin.** If he sins while he fights, he sins through a desire. This has no condition of equanimity. Uses `bg_3_37_sin`. Bridge:
`Ch02.interp_arjuna_kshatriya`. -/
theorem the_battle_is_no_source_of_sin [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (t : Time) (f : Performs arjuna battle t) :
    ¬ SourceOfSin arjuna battle t ∧ (IncursSin arjuna t → ∃ o, Desires arjuna o t) :=
  ⟨bg_18_47 _ _ t bg_2_31.1 f, bg_3_37_sin _ t⟩

/-- 18.47, read with the conditions of 4.21 instead (the same half-verse: *kurvan nāpnoti kilbiṣam*). This much was already provable, and so would add nothing. Uses `Ch03.no_desire_no_sin`. -/
theorem without_desire_no_sin [Ch03.Textual] (p : Person) (a : Act) (t : Time) (_ : Svadharma p a) (_ : Performs p a t) (n : ∀ o, ¬ Desires p o t) : ¬ IncursSin p t :=
  no_desire_no_sin p t n

/-- 3.8 and 18.48: one's own duty is not to be given up. It is obligatory, and so one ought to do it. -/
theorem bg_18_48_ought [Textual] (p : Person) (a : Act) (t : Time) (s : Svadharma p a) (oc : Occasion p a t) : Obligatory p a ∧ Ought p a t :=
  ⟨bg_18_47_niyata p a s, bg_18_7 p a t (bg_18_47_niyata p a s) oc⟩

/-- **18.48 answers the evil of 1.38–39.** Arjuna saw evil (*doṣa*) in the battle. Krishna grants it: every undertaking has it, and so does the life on alms that he would prefer. It is no reason to give up his duty. Bridge:
`Ch02.interp_arjuna_kshatriya`. -/
theorem bg_18_48_arjuna [Ch02.Textual] [Ch02.Interp] [Textual] (t : Time) (oc : Occasion arjuna battle t) : HasEvil battle ∧ HasEvil alms ∧ Ought arjuna battle t :=
  ⟨bg_18_48 _, bg_18_48 _, (bg_18_48_ought _ _ t bg_2_31.1 oc).2⟩

/-- 18.45–48 and 18.50: one's own duty, done as worship, leads to Brahman. -/
theorem from_duty_to_brahman [Textual] (p : Person) (a : Act) (t : Time) (s : Svadharma p a) (f : Performs p a t) (g : ForGod p a t) :
    ∃ t', t ≼ t' ∧ Perfected p t' ∧ ∃ u, t' ≼ u ∧ InBrahman p u :=
  let ⟨t', l, h⟩ := bg_18_46 p a t s f g
  ⟨t', l, h, bg_18_50 p t' h⟩

/-! ## Block 5: the way to release (18.49–18.58) -/

/-- 18.49: unattached everywhere, controlled and without longing, one is actionless in the sense of 3.4, not bound by action, while still acting. The verse says "through *sannyāsa*", but this needs no more than the
control. Chapter 5's bridge `interp_bg_5_sankhya_renounces` is not used and not proved: 18.49 does not mention the Sankhyas. Uses `Ch05.bg_5_7`. -/
theorem bg_18_49 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] (p : Person) (t : Time) (_ : ∀ o, ¬ AttachedTo p o t) (c : SensesControlled p t) (_ : ¬ Longs p t) :
    ¬ BoundByAction p t ∧ ∃ a, Performs p a t :=
  let ⟨a, n⟩ := Ch05.bg_5_7 p t c; ⟨n, a⟩

/-- 18.54: whoever is in Brahman does not grieve and does not desire. Uses `Ch05.bg_5_20`, `bg_2_66_wisdom`, `bg_6_23` and `Ch02.bg_2_72_no_relapse`. -/
theorem bg_18_54 [Ch02.Textual] [Ch05.Textual] [Ch06.Textual] [Textual] (p : Person) (t : Time) (b : InBrahman p t) :
    Serene p t ∧ ¬ Sorrowful p t ∧ (∀ o, ¬ Desires p o t) ∧ SeesSameness p t ∧ ∃ t', t ≼ t' ∧ SupremeDevotion p t' :=
  have d : Disciplined p t := Classical.byContradiction fun n => bg_2_66_wisdom p t n (Ch05.bg_5_20 p t b).1
  ⟨bg_18_54_serene p t b, Ch06.Textual.bg_6_23 p t d, fun o => ((bg_2_72_no_relapse p t b t (Sorts.le_refl t)).2 o).1, bg_18_54_same p t b, bg_18_54_devotion p t b⟩

/-- **18.54–55: Brahman, then supreme devotion, then knowing, then entering.** The last two steps need no new premise. In Brahman one is never deluded again (2.72), so one resorts to no other god (7.20), so one's
devotion is to Krishna alone, and by that he is known in truth (11.54). Whoever knows him takes refuge (7.26), and so reaches the Goal (9.32), which is to attain him. Uses `bg_2_72_undeluded`, `Ch07.bg_7_20`,
`Ch11.bg_11_54_known` and, for entering, `bg_7_23_devotees`. -/
theorem bg_18_55 [Ch02.Textual] [Ch03.Textual] [Ch04.Interp] [Ch07.Textual] [Ch11.Textual] [Textual] (p : Person) (t : Time) (b : InBrahman p t) :
    ∃ t', t ≼ t' ∧ SupremeDevotion p t' ∧ ∃ u, t' ≼ u ∧ KnowsKrishna p u ∧ ∃ v, t' ≼ v ∧ AttainsKrishna p v ∧ Released p v :=
  let ⟨t', l, s⟩ := bg_18_54_devotion p t b
  have sole : SoleDevotion p t' := ⟨s.devoted, fun r => bg_2_72_undeluded p t b t' l (Ch07.bg_7_20 p t' r).2.1⟩
  let ⟨u, lu, k⟩ := Ch11.Textual.bg_11_54_known p t' sole
  ⟨t', l, s, u, lu, k, devotee_is_released p t' s.devoted⟩

/-- 18.55, "having known Me in truth, he enters into Me": for anyone but Krishna, without chapter 7's bridge that knowing him is Knowledge. 18.55 agrees with that bridge and does not prove it: it puts entering after knowing, and
does not say that this knowing is the Knowledge of 4.34–39. Uses `Ch07.knowing_takes_refuge` and `bg_9_32`. Bridge: `interp_bg_15_goal_is_attaining_krishna`. -/
theorem bg_18_55_enters [Ch07.Textual] [Ch09.Textual] [Ch15.Interp] (p : Person) (t : Time) (n : p ≠ krishna) (k : KnowsKrishna p t) : ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t (knowing_takes_refuge p t n k)
  ⟨t', l, (Ch15.Interp.interp_bg_15_goal_is_attaining_krishna p t').1 g⟩

/-- 14.26 and 18.53–55 make a circle: devotion to Krishna alone leads to Brahman, and Brahman to supreme devotion. So neither is only a means to the other. Uses `Ch14.bg_14_26`. -/
theorem devotion_and_brahman [Ch14.Textual] [Textual] (p : Person) (t : Time) (d : SoleDevotion p t) :
    ∃ t', t ≼ t' ∧ InBrahman p t' ∧ ∃ u, t' ≼ u ∧ SupremeDevotion p u :=
  let ⟨s, l, _, f⟩ := Ch14.Textual.bg_14_26 p t d
  let ⟨t', l', b⟩ := bg_18_54_becomes p s f
  ⟨t', Sorts.le_trans l l', b, bg_18_54_devotion p t' b⟩

/-- 18.51–54: the way leads to Brahman. -/
theorem bg_18_53_way [Textual] (p : Person) (t : Time) (h : WayToBrahman p t) : FitForBrahman p t ∧ ∃ t', t ≼ t' ∧ InBrahman p t' :=
  ⟨bg_18_53 p t h, bg_18_54_becomes p t (bg_18_53 p t h)⟩

/-- 18.56, 18.62: whoever takes refuge reaches the eternal state by grace, and peace. It does not matter what he does meanwhile: "ever engaging in all actions". Uses `bg_9_32`. Bridge:
`interp_bg_6_highest_goal_releases`. -/
theorem bg_18_56_state [Ch06.Interp] [Ch09.Textual] [Textual] (p : Person) (t : Time) (r : TakesRefuge p t) :
    (∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' ∧ ByGrace p t') ∧ ∃ t', t ≼ t' ∧ Peaceful p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t r
  ⟨⟨t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g, bg_18_56 p t t' r l g⟩, bg_18_62 p t r⟩

/-- Grace is no favoritism (9.29), as with 10.10 and 12.7. Uses `bg_9_29_impartial` and `bg_9_32`. -/
theorem grace_is_still_not_partiality [Ch09.Textual] [Textual] (misreading : ∀ p t, ByGrace p t → Favored p t) : ¬ ∃ p t, TakesRefuge p t :=
  fun ⟨p, t, r⟩ => let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t r; (Ch09.Textual.bg_9_29_impartial p t').2 (misreading p t' (bg_18_56 p t t' r l g))

/-- 18.57: with all acts surrendered to Krishna, devoted to him alone and the mind on him, one is delivered. This is 12.6–7. Uses `Ch12.bg_12_7`. -/
theorem bg_18_57 [Ch12.Textual] (p : Person) (t : Time) (o : OffersAll p t) (d : SoleDevotion p t) (m : MindOnKrishna p t) : ∃ t', t ≼ t' ∧ DeliveredByKrishna p t' ∧ Released p t' :=
  Ch12.Textual.bg_12_7 p t ⟨o, d, m⟩

/-- **18.58 against 9.31 and 7.23.** If Arjuna will not listen he comes to ruin, and yet he is Krishna's devotee (4.3), so he does not come to a deplorable end and will be released. The two ruins are different words, and the
first is not the end of him. Uses `bg_9_31_devotee` and `Ch07.arjuna_will_be_released`. -/
theorem bg_18_58 [Ch04.Textual] [Ch04.Interp] [Ch07.Textual] [Ch09.Textual] [Textual] (t : Time) (l : now ≼ t) (h : WillNotListen arjuna t) :
    (∃ t', t ≼ t' ∧ Ruined arjuna t') ∧ (∀ t', t ≼ t' → ¬ DeplorableEnd arjuna t') ∧ ∃ t', now ≼ t' ∧ Released arjuna t' :=
  let ⟨u, lu, _, r⟩ := arjuna_will_be_released
  ⟨bg_18_58_ruin t h, fun t' l' => Ch09.Textual.bg_9_31_devotee _ _ bg_4_3 t' (Sorts.le_trans l l'), u, lu, r⟩

/-! ## Block 6: nature, the Lord and choice (18.59–18.66) -/

/-- **18.59–63 together.** Suppose that, left to choose, he resolves out of egoism not to fight. Then he does not avoid the battle: he fights all the same, helplessly, moved by the qualities. If instead he is in yoga when it falls to him,
he fights without sin. So his choice does not settle *whether* he will fight, but with what mind. What the verses do not say is how the Lord's turning (18.61) and the choice (18.63) go together. Uses `bg_3_5_gunas`,
`Ch02.arjuna_in_yoga_fights` and `Ch02.bg_2_38_yoga`. -/
theorem what_is_left_to_him [Ch02.Textual] [Ch03.Textual] [Textual] :
    LeftToChoose arjuna now ∧
      (ResolvesNot arjuna battle now → Proud arjuna now →
        ∃ t, now ≼ t ∧ Performs arjuna battle t ∧ Helplessly arjuna battle t ∧ ∃ g, Impels g arjuna battle t) ∧
      (Occasion arjuna battle now → Yoga arjuna now → Performs arjuna battle now ∧ ¬ IncursSin arjuna now) :=
  ⟨bg_18_63, fun r e => let ⟨t, l, f, h⟩ := bg_18_59 now r e; ⟨t, l, f, h, bg_3_5_gunas _ _ t f⟩,
    fun o y => have f := arjuna_in_yoga_fights now o y; ⟨f, bg_2_38_yoga now f y⟩⟩

/-- 18.61: that the Lord turns all beings does not make him the maker of what they do or reap (5.14), nor a real agent (4.13). Uses `bg_5_14`, `bg_4_13_non_agent` and `Ch13.bg_13_3`. -/
theorem bg_18_61_heart [Ch04.Textual] [Ch05.Textual] [Ch13.Textual] [Textual] (p : Person) (b : Body) (t : Time) (w : Wears p b t) :
    Turned p t ∧ FieldVocab.KnowerOf (selfOf krishna) b ∧ (∀ x, ¬ CreatesFor (selfOf krishna) x p) ∧ ∀ a, ¬ ReallyDoes krishna a t :=
  ⟨bg_18_61 p b t w, Ch13.Textual.bg_13_3 b, fun x => bg_5_14 _ x p, fun a => bg_4_13_non_agent a t⟩

/-- 18.64–65 against 9.29: Arjuna is dear, and nobody is favored. As with 7.17 the two are different words. 18.65, "you will come to Me", is 7.23 for him. Uses `Ch07.arjuna_will_be_released`. -/
theorem bg_18_65 [Ch04.Textual] [Ch04.Interp] [Ch07.Textual] [Ch09.Textual] [Textual] :
    DearToKrishna arjuna now ∧ ¬ Favored arjuna now ∧ ∃ t, now ≼ t ∧ AttainsKrishna arjuna t :=
  let ⟨t, l, a, _⟩ := arjuna_will_be_released
  ⟨bg_18_64, (Ch09.Textual.bg_9_29_impartial _ _).2, t, l, a⟩

/-- 18.66: refuge alone is enough for a time without sin to come, for anyone and whatever he has given up. What the verse adds for Arjuna is that the sins already committed are gone too, and that it is Krishna who frees him. Uses `bg_9_32`. Bridges: `interp_bg_6_highest_goal_releases`, and those
of `Ch05.sin_binds`. -/
theorem refuge_ends_sin [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch06.Interp] [Ch09.Textual] (p : Person) (t : Time) (r : TakesRefuge p t) :
    ∃ t', t ≼ t' ∧ Released p t' ∧ ¬ IncursSin p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t r
  have f := Ch06.Interp.interp_bg_6_highest_goal_releases p t' g
  ⟨t', l, f, fun s => (sin_binds p t' s).2 f⟩

/-- **18.66: giving up all *dharmas* is not refusing the battle.** If it were, then Arjuna, by doing what 18.66 tells him, would be in the tamasic *tyāga* that 18.7 rejects, would leave undone what he ought to do, and would sin (2.33), when
the verse promises freedom from sin. What it does mean is left open. Bridge: `Ch02.interp_arjuna_kshatriya`. -/
theorem giving_up_dharmas_is_not_refusing [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] (misreading : ∀ t, GivesUpDharmas arjuna t → ¬ Performs arjuna battle t)
    (t : Time) (oc : Occasion arjuna battle t) (g : GivesUpDharmas arjuna t) : TamasicTyaga arjuna battle t ∧ Ought arjuna battle t ∧ IncursSin arjuna t :=
  have n := misreading t g
  let ⟨x, o⟩ := leaving_the_battle_is_tamasic t oc n
  ⟨x, o, bg_2_33_sin t oc n⟩

/-- 18.66, if it meant giving up the results of all one's acts: then whoever does so while doing an obligatory duty is released at once, by 6.1, and refuge has nothing left to free him from. Uses `Ch06.bg_6_1`. -/
theorem if_it_meant_giving_up_results [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] (reading : ∀ p t, GivesUpDharmas p t → Tyaga p t) (p : Person) (a : Act) (t : Time)
    (o : Obligatory p a) (f : Performs p a t) (g : GivesUpDharmas p t) : Released p t :=
  (Ch06.bg_6_1 p a t o f (reading p t g)).2.2

/-- 18.68: whoever has supreme devotion and teaches this to devotees will reach Krishna. The devotion alone suffices. Uses `bg_7_23_devotees`. -/
theorem bg_18_68 [Ch07.Textual] (p : Person) (t : Time) (s : SupremeDevotion p t) : ∃ t', t ≼ t' ∧ AttainsKrishna p t' := bg_7_23_devotees p t s.devoted

/-! ## Block 7: Arjuna's answer (18.73), and what has become of his argument -/

/-- **18.73: he fights, without sin.** At that moment he is not deluded, so he desires nothing (3.39–40), so he does not refuse the battle before him, and he does not sin. He is no source of sin through it either. Uses `bg_3_39`, `bg_3_40`,
`Ch03.refusal_is_desire` and `Ch03.no_desire_no_sin`. Bridges: `interp_bg_18_battle_still_before_him`, `Ch02.interp_arjuna_kshatriya`. -/
theorem bg_18_73 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] [Interp] :
    now ≼ answer ∧ (∀ o, ¬ Desires arjuna o answer) ∧ Performs arjuna battle answer ∧ ¬ IncursSin arjuna answer ∧ ¬ SourceOfSin arjuna battle answer :=
  have n : ∀ o, ¬ Desires arjuna o answer := fun o d => bg_18_73_undeluded (bg_3_40 _ _ (bg_3_39 _ o _ d))
  have f : Performs arjuna battle answer := Classical.byContradiction fun r =>
    let ⟨o, d⟩ := refusal_is_desire answer Interp.interp_bg_18_battle_still_before_him r; n o d
  ⟨bg_18_73_after, n, f, no_desire_no_sin _ _ n, bg_18_47 _ _ _ bg_2_31.1 f⟩

/-- 18.73, if his delusion never returned: then he would never desire or sin again. "Destroyed" may suggest it, and the verse does not say it. -/
theorem if_it_lasted [Ch03.Textual] (stronger : ∀ t, answer ≼ t → ¬ Deluded arjuna t) : ∀ t, answer ≼ t → (∀ o, ¬ Desires arjuna o t) ∧ ¬ IncursSin arjuna t :=
  fun t l => have n : ∀ o, ¬ Desires arjuna o t := fun o d => stronger t l (bg_3_40 _ _ (bg_3_39 _ o _ d)); ⟨n, no_desire_no_sin _ _ n⟩

section Argument

variable [Ch01.DespondencyVocab]

/-- **18.47, if it excused everything done meanwhile.** Then 1.36 is false whenever he fights, and 1.45 is false if he ever fights out of greed. This was the reading set aside: it would make greed harmless to whoever is doing his duty. -/
theorem if_18_47_excused_everything [Ch02.Textual] [Ch02.Interp] (stronger : ∀ p a t, Svadharma p a → Performs p a t → ¬ IncursSin p t) (t : Time) (f : Performs arjuna battle t) :
    ¬ Ch01.Claim .onlySin ∧ (Greedy arjuna t → ¬ Ch01.Claim .sinOfGreed) :=
  ⟨fun c => stronger _ _ t bg_2_31.1 f (c t f), fun g c => stronger _ _ t bg_2_31.1 f (c t f g)⟩

/-- **1.36 is denied.** "Only sin will come to us": he fights at the moment of 18.73, and does not sin. Chapters 2 to 17 denied it only for one who fights with equanimity. Now it is an event that he does. Bridges: those of `bg_18_73`. -/
theorem bg_1_36_denied [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] [Interp] : ¬ Ch01.Claim .onlySin :=
  let ⟨_, _, f, n, _⟩ := bg_18_73; fun c => n (c _ f)

/-- What has become of a step of Arjuna's argument by the end of the poem. -/
inductive FinalFate
  | denied        -- its negation is proved
  | deniedIf      -- its negation is proved on a condition that no verse says he meets
  | stands        -- neither denied nor answered, and in keeping with what Krishna says
  | unanswered    -- Krishna never speaks to it
  deriving DecidableEq, Repr

/-- A summary, not a theorem; `the_end_of_the_argument` has the proofs. Only `onlySin` has moved since `Ch01.fate`. -/
def finalFate : Ch01.Step → FinalFate
  | .noGood | .betterKilled | .onlySin => .denied
  | .noHappiness => .deniedIf
  | .noHankering | .sinOfGreed => .stands
  | .ruinsFamily | .dutiesLost | .vice | .womenCorrupted | .intermingling | .hellForRuiners | .forefathersFall | .casteDutiesLost | .heardOfHell => .unanswered

/-- **What has become of Arjuna's argument.**
1. *Denied:* that the battle is not good for him (1.31), that being killed unresisting is better (1.46), and that fighting it is only sin (1.36).
2. *Denied on a condition:* that he will never be happy again (1.37), if after fighting he is controlled and has renounced in mind.
3. *Standing, with its sting drawn:* that killing out of greed is a sin (1.45) is not denied. But the sin comes of the greed, for the battle is never its source.
4. *Granted, and no reason to stop:* there is evil (*doṣa*, 1.38–39) in the battle, as in every undertaking, and he ought to fight.
5. *Never answered:* the chain about the family (1.38–43). Not all of it can hold if he fights free of desire, anger and greed from then on, but which link fails Krishna does not say.

Uses `Ch01.bg_1_31`, `Ch01.bg_1_46`, `Ch01.bg_1_37` and `Ch01.the_chain_breaks`. Bridges: those of `bg_18_73`, and those of chapter 3 for 1.31. -/
theorem the_end_of_the_argument [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch05.Textual] [Ch16.Textual] [Textual] [Interp] :
    (¬ Ch01.Claim .noGood ∧ ¬ Ch01.Claim .betterKilled ∧ ¬ Ch01.Claim .onlySin) ∧
    ((∃ t, answer ≼ t ∧ SensesControlled arjuna t ∧ RenouncesMentally arjuna t) → ¬ Ch01.Claim .noHappiness) ∧
    (∀ t, Performs arjuna battle t → ¬ SourceOfSin arjuna battle t ∧ (IncursSin arjuna t → ∃ o, Desires arjuna o t)) ∧
    (HasEvil battle ∧ HasEvil alms ∧ Ought arjuna battle answer) ∧
    (FreedFromGates arjuna answer → ¬ ∀ s ∈ Ch01.chain, Ch01.Claim s) :=
  let ⟨_, _, f, _, _⟩ := bg_18_73
  ⟨⟨Ch01.bg_1_31, Ch01.bg_1_46, bg_1_36_denied⟩, fun ⟨t, l, c, r⟩ => Ch01.bg_1_37.1 ⟨answer, t, f, l, c, r⟩, the_battle_is_no_source_of_sin,
    bg_18_48_arjuna answer Interp.interp_bg_18_battle_still_before_him, Ch01.the_chain_breaks answer f⟩

/-- From chapter 1 to chapter 18: he sorrowed and held these views (1.31–47), and later, not deluded, he fights without sin. Bridges: those of `bg_18_73`. -/
theorem from_grief_to_battle [Ch01.Textual] [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Textual] [Interp] :
    Ch01.onset ≼ answer ∧ Sorrowful arjuna Ch01.onset ∧ Ch01.Holds .onlySin Ch01.onset ∧
      ¬ Deluded arjuna answer ∧ ¬ Doubting arjuna answer ∧ Performs arjuna battle answer ∧ ¬ IncursSin arjuna answer :=
  let ⟨l, _, f, n, _⟩ := bg_18_73
  ⟨Sorts.le_trans Ch01.Textual.bg_1_47_before l, Ch01.Textual.bg_1_47_sorrow, Ch01.Textual.bg_1_31 _ nofun, bg_18_73_undeluded, bg_18_73_no_doubt, f, n⟩

end Argument

/-! ## Verses recorded as data -/

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨18, 1, .arjuna, "He wants to know the truth about sannyasa and tyaga, each by itself"⟩,
  ⟨18, 3, .krishna, "Some of the wise say that action is to be given up as evil, others that sacrifice, gift and austerity are not"⟩,
  ⟨18, 4, .krishna, "Hear My settled view of tyaga; it is of three kinds"⟩,
  ⟨18, 18, .krishna, "Knowledge, the known and the knower prompt action; instrument, object and agent make it up"⟩,
  ⟨18, 19, .krishna, "Knowledge, action and agent are of three kinds, by the qualities"⟩,
  ⟨18, 29, .krishna, "Hear the threefold division of intellect and firmness"⟩,
  ⟨18, 67, .krishna, "Not to be told to one without austerity, without devotion, unwilling to hear or serve, or who cavils at Me"⟩,
  ⟨18, 69, .krishna, "Nobody does what is dearer to Me than the one who teaches this, and nobody on earth will be dearer"⟩,
  ⟨18, 70, .krishna, "Whoever studies this dialogue worships Me by the sacrifice of knowledge"⟩,
  ⟨18, 72, .krishna, "Have you listened with a one-pointed mind? Is your delusion, born of ignorance, destroyed?"⟩,
  ⟨18, 74, .sanjaya, "Thus he heard this wonderful dialogue of Vasudeva and Partha, which makes the hair stand on end"⟩,
  ⟨18, 75, .sanjaya, "By Vyasa's favor he heard this supreme secret, yoga, from Krishna himself"⟩,
  ⟨18, 76, .sanjaya, "Remembering the dialogue again and again, he rejoices"⟩,
  ⟨18, 77, .sanjaya, "Remembering Hari's wonderful form again and again, he marvels and rejoices"⟩,
  ⟨18, 78, .sanjaya, "Where Krishna, lord of yoga, and Partha, the archer, are, there are fortune, victory, prosperity and firm policy: this is his conviction"⟩]

end Gita.Ch18
