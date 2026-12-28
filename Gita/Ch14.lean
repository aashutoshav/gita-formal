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

/-!
# Chapter 14: Guṇa-Traya-Vibhāga Yoga

Built on `Core.lean` and chapters 2 to 13, none of which is changed by it.

* `QualityVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_14_<verse>`.
* `Interp` holds one bridge: being bound by a quality (14.5) is the attachment of 13.22.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "Attain", "reach" and "become" are read as
"then or later", as before.

**Two exceptions run through the chapter.** The verses say what the qualities do to people, and state no exception; but 14.19–26
are about someone who has gone beyond them.

* What a quality does to a person *while living* (14.5, 14.9, 14.16, 14.17) is said of those who have not gone beyond the
  qualities, `¬ BeyondGunas`.
* What follows *at death* (14.14, 14.15, 14.18) is said of those not `Released`, at life's end, as in 2.22, 6.41 and 6.43. For
  14.15 this is forced; see `death_in_rajas_needs_an_exception`.

**What appears in someone is not yet what that person is.** The light, activity and delusion of 14.11–13 are encoded as signs that
*appear* (`Appears`). By 14.22 they appear also in one who is beyond the qualities. So the delusion of 14.13 cannot be the `Deluded`
of 2.63 and 3.40; see `delusion_appearing_is_not_being_deluded`.

**Words reused, because the Sanskrit is the same.**

* "Come to share My nature" (*sādharmya*, 14.2) and "attains My nature" (*mad-bhāva*, 14.19) are `AttainsKrishna`, as *mad-bhāvam āgatāḥ* in 4.10.
* "Knowledge" (*jñāna*, 14.1–2) is `HasKnowledge`, as in 13.3 and 13.12.
* "Born of Nature" (14.5) is `BornOfNature`, as in 13.20.
* "The qualities alone act" (*guṇā vartante*, 14.23) is `KnowsGunas`, as *guṇā guṇeṣu vartante* in 3.28. "None other than the
  qualities as the agent" (14.19) is read as the same knowing.
* "Attachment to action" (*karma-saṅga*, 14.7) is `ClingsToAct`, as in 3.29.
* "Obscuring knowledge" (*āvṛtya*, 14.9) is `KnowledgeCovered`, as in 3.39–40 and 5.15. "Ignorance" (*ajñāna*, 14.16–17) is
  `Ignorant`, as in 5.15–16.
* "Immortality" (*amṛta*, 14.20) is `Immortal`, as in 13.13. "Unswerving … Devotion" (*avyabhicāra*, 14.26) is `SoleDevotion`, as in
  13.11.

**The English of the data.**

* 14.5: "are the immutable embodiments belonging to the body" is *nibadhnanti dehe dehinam avyayam*, "*bind* the immutable embodied one in
  the body". The verb is lost. All the others have it.
* 14.2: "identity with Me" is *sādharmya*, "having the same nature, or attributes". See `bg_14_2_one_self`.
* 14.3–4: "the great sustainer" is *mahad brahma*, "the great *Brahman*", here Nature as the womb.
* 14.25: "gone beyond *dualities*" is *guṇātīta*, "beyond the *qualities*". This is the very word the passage explains.
* 14.24: "iron" is *aśman*, "*stone*".
* 14.12: "restlessness" is *pravṛtti*, which in 14.22 is "activity". So the English hides that 14.22 repeats 14.11–13. "Agitation" is
  *aśama*, "restlessness".
* 14.13: "non-discrimination" is *aprakāśa*, "absence of *light*", the opposite of 14.11. "Without exception" is only *eva*.
* 14.14: "exclusively predominant" is *pravṛddha*, "grown strong".
* 14.15: "the stupid species" is *mūḍha-yoni*, "wombs of the *deluded*", the root of *moha* in 14.13.
* 14.19: "the witness" is *draṣṭṛ*, "the seer". The Witness of 13.23 is another word.
* 14.27: Krishna is the abode "*of* the immortal and immutable Brahman, *of* the eternal Dharma, and *of* absolute bliss". The English
  makes a list in apposition out of it.
* 14.7: "born of hankering and attachment" can also be "the source of" them, as two others have it; 14.20, "the origin of the body",
  can also be "arising in the body" (Adidevananda).
-/

namespace Gita.Ch14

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

/-! ## Vocabulary -/

/-- What appears when a quality has grown strong (14.11–13). -/
inductive Sign
  | illumination                                                      -- 14.11
  | avarice | activity | undertaking | restlessness | longing         -- 14.12
  | darkness | inactivity | inadvertence | delusion                   -- 14.13
  deriving DecidableEq, Repr

/-- The quality to which 14.11–13 assign each sign. -/
def qualityOf : Sign → Guna
  | .illumination => .sattva
  | .avarice | .activity | .undertaking | .restlessness | .longing => .rajas
  | .darkness | .inactivity | .inadvertence | .delusion => .tamas

/-- What sattva and tamas bind by (14.6, 14.8). For rajas it is action (14.7), for which there is `ClingsToAct`. -/
inductive Tie | happiness | knowledge | inadvertence | laziness | sleep
  deriving DecidableEq, Repr

/-- Among whom one is born who dies in rajas or in tamas (14.15). -/
inductive Company | attachedToAction | deluded
  deriving DecidableEq, Repr

/-- Where people go (14.18). What the three are is not said. -/
inductive Level | higher | middle | lower
  deriving DecidableEq, Repr

/-- 14.18: the direction that belongs to each quality. -/
def levelOf : Guna → Level
  | .sattva => .higher
  | .rajas => .middle
  | .tamas => .lower

class QualityVocab [World] where
  /-- Has transcended the three qualities (*guṇātīta*, 14.20, 14.25, 14.26). It does not mean that they stop acting (14.23), nor that
  their signs stop appearing (14.22). -/
  BeyondGunas : Person → Time → Prop
  /-- `Binds g p t`: the quality binds the person (14.5–9). What is bound is the person, not the Self; see
  `bondage_is_not_a_taint_of_the_self`. -/
  Binds : Guna → Person → Time → Prop
  /-- Is attached, or given, to that (14.6, 14.8). -/
  ClingsTo : Person → Tie → Time → Prop
  /-- The sign appears in the person (14.11–13, 14.22). -/
  Appears : Person → Sign → Time → Prop
  /-- Is in the untainted worlds of those who know the highest (14.14). -/
  InPureWorlds : Person → Time → Prop
  /-- Has been born among those (14.15). -/
  BornAmong : Person → Company → Time → Prop
  /-- Has gone to, or stays at, that level (14.18). -/
  AtLevel : Person → Level → Time → Prop
  /-- Knows that which is superior to the qualities (14.19). What it is, is not said. -/
  KnowsBeyondGunas : Person → Time → Prop
  /-- Dislikes that sign (14.22). -/
  Dislikes : Person → Sign → Time → Prop
  /-- Longs for that sign (14.22). -/
  LongsForSign : Person → Sign → Time → Prop
  /-- Is distracted, or moved, by the qualities (14.23). -/
  ShakenByGunas : Person → Time → Prop
  /-- Holds a lump of earth, a stone and gold to be the same (14.24, as in 6.8). -/
  SameToGold : Person → Time → Prop
  /-- Qualifies for becoming Brahman (*brahma-bhūyāya kalpate*, 14.26; again in 18.53). What becoming Brahman is, is left open. -/
  FitForBrahman : Person → Time → Prop

export QualityVocab (BeyondGunas Binds ClingsTo Appears InPureWorlds BornAmong AtLevel KnowsBeyondGunas Dislikes
  LongsForSign ShakenByGunas SameToGold FitForBrahman)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab]

/-- 14.19: sees none other than the qualities as the agent, and knows that which is superior to them. -/
structure SeesBeyond (p : Person) (t : Time) : Prop where
  only_gunas_act : KnowsGunas p t
  knows_beyond : KnowsBeyondGunas p t

/-- 14.22–25: the marks by which one beyond the qualities is known. All are kept as conditions. "Sorrow and happiness", "the agreeable
and the disagreeable", honor, praise, and friend and foe are read as in 12.13–19 and 5.20. "Established in his own Self" is the
steadfastness of 2.53. "Wise" (*dhīra*) is not encoded. -/
structure MarksOfBeyond (p : Person) (t : Time) : Prop where
  no_dislike : ∀ s, s = .illumination ∨ s = .activity ∨ s = .delusion → Appears p s t → ¬ Dislikes p s t
  no_longing : ∀ s, s = .illumination ∨ s = .activity ∨ s = .delusion → ¬ Appears p s t → ¬ LongsForSign p s t
  unshaken : ¬ ShakenByGunas p t
  only_gunas_act : KnowsGunas p t
  joy_and_sorrow : EvenIn p .happinessSorrow t
  in_self : SteadfastInSelf p t
  gold : SameToGold p t
  agreeable : EvenIn p .goodBad t
  praise : HasTrait p .sameInPraise t
  honor : HasTrait p .sameInHonor t
  friend_and_foe : SeesSameness p t
  renounced : HasTrait p .renouncedUndertakings t

/-! ## Textual premises -/

class Textual : Prop where
  -- The fruit of this knowledge
  /-- 14.2: those who by this Knowledge have come to share My nature (*sādharmya*; the data has "identity") do not suffer pain during
  dissolution. "Dissolution" is read as
  the night of 8.18, "suffer pain" as being tormented, the root of 2.15. That they attain him, and are not born, is proved in
  `bg_14_2`.

  **Accepted by the project author.** -/
  bg_14_2_pain : ∀ p t t', HasKnowledge p t → t ≼ t' → AttainsKrishna p t' →
    ∀ u, t' ≼ u → Night u → ∀ c, ¬ Tormented p c u
  -- How the qualities bind
  /-- 14.5: the qualities bind the embodied one in the body. Read as: whoever has a body and is not beyond the qualities is bound by
  at least one of them.

  **Accepted by the project author.** -/
  bg_14_5 : ∀ p b t, Wears p b t → ¬ BeyondGunas p t → ∃ g, Binds g p t
  /-- 14.6: sattva, though pure and harmless, binds through attachment to happiness and attachment to knowledge. -/
  bg_14_6 : ∀ p t, Binds .sattva p t → ClingsTo p .happiness t ∧ ClingsTo p .knowledge t
  /-- 14.7: rajas binds through attachment to *action* (*karma-saṅgena*), the attachment of 3.29.

  An earlier version said that one seeks a result. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_14_7 : ∀ p t, Binds .rajas p t → ∃ a, ClingsToAct p a t
  /-- 14.8: tamas binds through inadvertence, laziness and sleep. (That it deludes is proved in `bg_14_8`.) -/
  bg_14_8 : ∀ p t, Binds .tamas p t →
    ClingsTo p .inadvertence t ∧ ClingsTo p .laziness t ∧ ClingsTo p .sleep t
  /-- 14.9: sattva attaches one to happiness, rajas to action, tamas to inadvertence. These are the ties of 14.6–8, so it is read as:
  the quality that predominates binds, unless one is beyond the qualities.

  **Accepted by the project author.** -/
  bg_14_9 : ∀ p g t, ¬ BeyondGunas p t → GunaVocab.Predominates p g t → Binds g p t
  -- Which one predominates
  /-- 14.10: each quality increases by subduing the other two. So while one predominates, no other does. -/
  bg_14_10 : ∀ p g g' t, GunaVocab.Predominates p g t → g' ≠ g → ¬ GunaVocab.Predominates p g' t
  /-- 14.11: when the light of knowledge appears in all the doors of this body, then know that sattva has increased. -/
  bg_14_11 : ∀ p t, Appears p .illumination t → GunaVocab.Predominates p .sattva t
  /-- 14.12: when rajas predominates, avarice, activity, the undertaking of actions, restlessness and longing appear. -/
  bg_14_12 : ∀ p s t, qualityOf s = .rajas → GunaVocab.Predominates p .rajas t → Appears p s t
  /-- 14.13: when tamas predominates, absence of light, inactivity, inadvertence and delusion appear. -/
  bg_14_13 : ∀ p s t, qualityOf s = .tamas → GunaVocab.Predominates p .tamas t → Appears p s t
  /-- 14.17: from sattva is born knowledge. Read as the light of 14.11, and not as the Knowledge of 4.34–39; see
  `the_light_of_sattva_is_not_Knowledge`.

  **Accepted by the project author.** -/
  bg_14_17_sattva : ∀ p t, GunaVocab.Predominates p .sattva t → Appears p .illumination t
  /-- 14.16–17: from tamas comes ignorance. (Avarice, inadvertence and delusion are 14.12–13.)

  **Accepted by the project author.** -/
  bg_14_17_tamas : ∀ p t, ¬ BeyondGunas p t → GunaVocab.Predominates p .tamas t → Ignorant p t
  /-- 14.16: the result of rajas is sorrow. That the result of *good work* is pure and sattvic is not encoded.

  **Accepted by the project author.** -/
  bg_14_16 : ∀ p t, ¬ BeyondGunas p t → GunaVocab.Predominates p .rajas t → ∃ t', t ≼ t' ∧ Sorrowful p t'
  -- After death
  /-- 14.14: whoever dies while sattva predominates attains the untainted worlds of those who know the highest.

  **Accepted by the project author.** -/
  bg_14_14 : ∀ p t, AtLifesEnd p t → ¬ Released p t → GunaVocab.Predominates p .sattva t →
    ∃ t', t ≼ t' ∧ InPureWorlds p t'
  /-- 14.15: whoever dies while rajas predominates is born among people attached to activity.

  **Accepted by the project author.** -/
  bg_14_15_rajas : ∀ p t, AtLifesEnd p t → ¬ Released p t → GunaVocab.Predominates p .rajas t →
    ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BornAmong p .attachedToAction t'
  /-- 14.15: whoever dies while tamas predominates is born in the wombs of the deluded.

  **Accepted by the project author.** -/
  bg_14_15_tamas : ∀ p t, AtLifesEnd p t → ¬ Released p t → GunaVocab.Predominates p .tamas t →
    ∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BornAmong p .deluded t'
  /-- 14.18: those who conform to sattva go higher up, those to rajas stay in the middle, those to tamas go down. Read of the same
  moment as 14.14–15, life's end, and of the quality that then predominates.

  **Accepted by the project author.** -/
  bg_14_18 : ∀ p g t, AtLifesEnd p t → ¬ Released p t → GunaVocab.Predominates p g t →
    ∃ t', t ≼ t' ∧ AtLevel p (levelOf g) t'
  -- Beyond the qualities
  /-- 14.19: whoever sees none but the qualities as the agent and knows what is superior to them attains My nature.

  **Accepted by the project author.** -/
  bg_14_19 : ∀ p t, SeesBeyond p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  /-- 14.20: having transcended the qualities, one is free from birth and death. Read as: at once. Old age is not encoded: one who is
  still in the body goes on ageing.

  **Accepted by the project author.** -/
  bg_14_20_free : ∀ p t, BeyondGunas p t → Released p t
  /-- 14.20: and free from sorrow. -/
  bg_14_20_sorrow : ∀ p t, BeyondGunas p t → ¬ Sorrowful p t
  /-- 14.20: and experiences immortality. -/
  bg_14_20_immortal : ∀ p t, BeyondGunas p t → Immortal p t
  /-- 14.22–25: whoever has these marks is said to have gone beyond the qualities. Read in one direction: the marks suffice.

  **Accepted by the project author.** -/
  bg_14_25 : ∀ p t, MarksOfBeyond p t → BeyondGunas p t
  /-- 14.26: whoever serves Me with unswerving devotion goes beyond the qualities and qualifies for becoming Brahman. Read as: then or
  later; see `if_devotion_transcended_at_once`.

  **Accepted by the project author.** -/
  bg_14_26 : ∀ p t, SoleDevotion p t → ∃ t', t ≼ t' ∧ BeyondGunas p t' ∧ FitForBrahman p t'

/-! ## Interpretive bridge -/

class Interp : Prop where
  /-- 14.5–9 say that the qualities *bind*, by attachment (*saṅga*) to happiness, knowledge, action and inadvertence. 13.22 says that
  attachment to the qualities (*guṇa-saṅga*) is the cause of births. Neither verse mentions the other. This joins them: whoever is
  bound by some quality is attached to the qualities. Without it chapter 14 does not say what being bound leads to.

  **Accepted by the project author.** -/
  interp_bg_14_binding_is_attachment : ∀ p g t, Binds g p t → AttachedToGunas p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch07.Textual Ch08.Textual Ch09.Textual
  Ch13.Textual Textual Interp

/-! ## Block 1: the fruit of this knowledge, and the womb (14.1–14.4) -/

/-- 14.1–2: whoever has this Knowledge attains Krishna, and from then on is not born, "even during creation", nor suffers at
dissolution. Only the last is a new premise. Uses `bg_7_19` and `Ch08.Textual.bg_8_16`. -/
theorem bg_14_2 [Ch07.Textual] [Ch08.Textual] [Textual] (p : Person) (t : Time) (k : HasKnowledge p t) :
    ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ ¬ Returns p t' ∧ ∀ u, t' ≼ u → Night u → ∀ c, ¬ Tormented p c u :=
  let ⟨t', l, a, _⟩ := bg_7_19 p t k
  ⟨t', l, a, Ch08.Textual.bg_8_16 p t' a, bg_14_2_pain p t t' k l a⟩

/-- 14.2 confirms the exception that we added to 8.19. If everyone without exception were born anew at the next creation, nobody could
ever have this Knowledge. Uses `bg_7_19` and `Ch08.dissolution_needs_an_exception`. -/
theorem bg_14_2_confirms_8_19 [Ch07.Textual] [Ch08.Textual]
    (unrestricted : ∀ p t, ∃ t', t ≼ t' ∧ ¬ Night t' ∧ NewBodyAt p t t') : ¬ ∃ p t, HasKnowledge p t :=
  fun ⟨p, t, k⟩ => let ⟨t', _, a, _⟩ := bg_7_19 p t k
  dissolution_needs_an_exception unrestricted ⟨p, t', .inl a⟩

/-- 14.2, "identity with Me". If this meant that the person's Self is Krishna's Self, every devotee would have Krishna's Self, Arjuna
too, and would have had it all along, since a person's Self does not change. The Sanskrit *sādharmya* says less, "having the same
nature", so this is not a premise. Uses `bg_7_23_devotees`. -/
theorem bg_14_2_one_self [Ch07.Textual] (stronger : ∀ p t, AttainsKrishna p t → selfOf p = selfOf krishna)
    (p : Person) (t : Time) (d : DevotionVocab.Devoted p t) : selfOf p = selfOf krishna :=
  let ⟨t', _, a⟩ := bg_7_23_devotees p t d
  stronger p t' a

/-- 14.3–4, with 13.27: every body, from whatever womb, has Nature as its source and springs from Krishna. By 7.6 this is known already.
"I place the seed" does not make him a real agent (4.13), and what is born is the body: no Self begins to be. That the seed is the soul,
or his higher Nature, is not said. Uses `bg_7_6_source`, `Ch10.bg_10_20`, `bg_4_13_non_agent` and `Ch02.nothing_comes_to_be`. -/
theorem bg_14_4 [Ch02.Textual] [Ch04.Textual] [Ch07.Textual] [Ch09.Textual] (b : Body) :
    SourceOf .lower (.body b) ∧ FromKrishna (.body b) ∧ (∀ a t, ¬ ReallyDoes krishna a t) ∧
      ∀ a, ¬ ComesToBe (.atman a) :=
  ⟨bg_7_6_source .lower b, (Ch10.bg_10_20 b).2.1, bg_4_13_non_agent, fun _ => nothing_comes_to_be _⟩

/-! ## Block 2: how the qualities bind (14.5–14.9) -/

/-- 14.5: whoever is in a body and not beyond the qualities is bound by one of them, which is born of Nature, and so is attached in the
sense of 13.22. Uses `bg_13_20_born`. Bridge: `interp_bg_14_binding_is_attachment`. -/
theorem bg_14_5 [Ch13.Textual] [Textual] [Interp] (p : Person) (b : Body) (t : Time) (w : Wears p b t)
    (n : ¬ BeyondGunas p t) : (∃ g, Binds g p t ∧ BornOfNature (.quality g)) ∧ AttachedToGunas p t :=
  let ⟨g, h⟩ := Textual.bg_14_5 p b t w n
  ⟨⟨g, h, bg_13_20_born _⟩, interp_bg_14_binding_is_attachment p g t h⟩

/-- 14.5 calls the one who is bound "immutable". By 13.32 the Self is not tainted. If being bound were a taint on it, nobody could be
bound. So it is the person who is bound, as in 13.22. Uses `bg_13_32_tainted`. -/
theorem bondage_is_not_a_taint_of_the_self [Ch13.Textual]
    (misreading : ∀ g p t, Binds g p t → SelfTainted (selfOf p) t) : ¬ ∃ g p t, Binds g p t :=
  fun ⟨g, p, t, h⟩ => bg_13_32_tainted _ t (misreading g p t h)

/-- 14.6, with 14.9–10: sattva is "harmless", and yet it binds. Where it predominates there is neither desire nor sin, but unless one is
beyond the qualities, there is clinging to happiness and to knowledge. Uses `bg_3_37_rajas` and `Ch03.no_desire_no_sin`. -/
theorem bg_14_6 [Ch03.Textual] [Textual] (p : Person) (t : Time) (s : GunaVocab.Predominates p .sattva t)
    (n : ¬ BeyondGunas p t) :
    ((∀ o, ¬ Desires p o t) ∧ ¬ IncursSin p t) ∧ Binds .sattva p t ∧ ClingsTo p .happiness t ∧
      ClingsTo p .knowledge t :=
  have d : ∀ o, ¬ Desires p o t := fun o d => bg_14_10 p .sattva .rajas t s nofun (bg_3_37_rajas p o t d)
  have b := bg_14_9 p _ t n s
  ⟨⟨d, no_desire_no_sin p t d⟩, b, Textual.bg_14_6 p t b⟩

/-- 14.6 against 3.37: clinging to happiness is not a desire for some object. Desire comes from rajas, so if it were one, sattva could
never predominate in anyone who is not beyond the qualities. Uses `bg_3_37_rajas`. -/
theorem clinging_is_not_desire [Ch03.Textual] [Textual]
    (misreading : ∀ p t, ClingsTo p .happiness t → ∃ o, Desires p o t) :
    ¬ ∃ p t, ¬ BeyondGunas p t ∧ GunaVocab.Predominates p .sattva t :=
  fun ⟨p, t, n, s⟩ => let ⟨⟨d, _⟩, _, c, _⟩ := bg_14_6 p t s n
  let ⟨o, h⟩ := misreading p t c
  d o h

/-- 14.7 with 3.29 and chapter 6: whoever is under rajas and not beyond the qualities is attached to some act, is bound by action and has
no yoga. Uses `Ch06.yogi_is_released`. Bridges: `interp_bg_3_clinging_binds` and those of that theorem. -/
theorem bg_14_7 [Ch02.Textual] [Ch02.Interp] [Ch03.Interp] [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time)
    (r : GunaVocab.Predominates p .rajas t) (n : ¬ BeyondGunas p t) :
    (∃ a, ClingsToAct p a t) ∧ BoundByAction p t ∧ ¬ Disciplined p t :=
  let ⟨a, s⟩ := Textual.bg_14_7 p t (bg_14_9 p _ t n r)
  have b := Ch03.Interp.interp_bg_3_clinging_binds p a t s
  ⟨⟨a, s⟩, b, fun d => (yogi_is_released p t d).2.2.2.2 b⟩

/-- 14.8–9: tamas obscures knowledge and deludes. Neither is a premise: by 14.17 tamas brings ignorance, by 5.15 ignorance covers
knowledge, and by 3.40 that deludes. Uses `bg_5_15_covered` and `bg_3_40`. -/
theorem bg_14_8 [Ch03.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (h : GunaVocab.Predominates p .tamas t) (n : ¬ BeyondGunas p t) :
    Ignorant p t ∧ KnowledgeCovered p t ∧ Deluded p t ∧ ClingsTo p .inadvertence t ∧ ClingsTo p .laziness t ∧
      ClingsTo p .sleep t :=
  have i := bg_14_17_tamas p t n h
  have c := bg_5_15_covered p t i
  ⟨i, c, bg_3_40 p t c, Textual.bg_14_8 p t (bg_14_9 p _ t n h)⟩

/-! ## Block 3: which one predominates (14.10–14.13, 14.16–14.17) -/

/-- **14.10 proves what the bridge `Ch03.Interp.interp_bg_3_sattva_excludes_rajas` assumed.** -/
theorem sattva_excludes_rajas [Textual] (p : Person) (t : Time) (s : GunaVocab.Predominates p .sattva t) :
    ¬ GunaVocab.Predominates p .rajas t :=
  bg_14_10 p .sattva .rajas t s nofun

/-- 14.11 and 14.17: sattva predominates exactly when the light of knowledge appears. -/
theorem bg_14_11 [Textual] (p : Person) (t : Time) :
    Appears p .illumination t ↔ GunaVocab.Predominates p .sattva t :=
  ⟨Textual.bg_14_11 p t, bg_14_17_sattva p t⟩

/-- 14.17, "from sattva is born knowledge", against 14.6, "it binds through attachment to knowledge". If the light of sattva were the
Knowledge of 4.34–39, then whoever has had one sattvic moment would never desire anything again. Uses `Ch04.knowledge_ends_desire`. -/
theorem the_light_of_sattva_is_not_Knowledge [Ch03.Textual] [Ch04.Textual] [Textual]
    (misreading : ∀ p t, Appears p .illumination t → HasKnowledge p t) :
    ¬ ∃ p t t' o, t ≼ t' ∧ GunaVocab.Predominates p .sattva t ∧ Desires p o t' :=
  fun ⟨p, t, t', o, l, s, d⟩ => (knowledge_ends_desire p t (misreading p t (bg_14_17_sattva p t s)) t' l).1 o d

/-- 14.17, "from tamas are born … delusion". Not all delusion is born of tamas: by 3.37–40 desire deludes, and desire is of rajas. If
delusion always meant that tamas predominates, nobody could desire anything. Uses `bg_3_37_rajas`, `bg_3_39` and `bg_3_40`. -/
theorem not_all_delusion_is_of_tamas [Ch03.Textual] [Textual]
    (misreading : ∀ p t, Deluded p t → GunaVocab.Predominates p .tamas t) : ¬ ∃ p o t, Desires p o t :=
  fun ⟨p, o, t, d⟩ => bg_14_10 p .rajas .tamas t (bg_3_37_rajas p o t d) nofun
    (misreading p t (bg_3_40 p t (bg_3_39 p o t d)))

/-- 14.16 with 3.37: whoever desires anything comes to sorrow, then or later. (Nobody who desires is beyond the qualities.) Uses
`bg_3_37_rajas` and `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_14_16 [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual] (p : Person) (o : Obj)
    (t : Time) (d : Desires p o t) : ∃ t', t ≼ t' ∧ Sorrowful p t' :=
  Textual.bg_14_16 p t (fun b => desire_excludes_release p t (.inr ⟨o, d⟩) (bg_14_20_free p t b))
    (bg_3_37_rajas p o t d)

/-! ## Block 4: after death (14.14–14.15, 14.18) -/

/-- 14.14 and 14.18: whoever dies in sattva without being released reaches the pure worlds and goes higher up, *and is born again*. So
sattva at the end is not the way out; compare 8.16. Uses `Ch08.no_return_is_release`. -/
theorem bg_14_14 [Ch02.Textual] [Ch08.Textual] [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t)
    (n : ¬ Released p t) (s : GunaVocab.Predominates p .sattva t) :
    (∃ t', t ≼ t' ∧ InPureWorlds p t') ∧ (∃ t', t ≼ t' ∧ AtLevel p .higher t') ∧ Returns p t :=
  ⟨Textual.bg_14_14 p t e n s, bg_14_18 p _ t e n s,
    Classical.byContradiction fun r => n ((no_return_is_release p t (.inl e)).2 r)⟩

/-- 14.15 and 14.18: whoever dies in rajas is born among those attached to action, and stays in the middle; whoever dies in tamas is
born among the deluded, and goes down. -/
theorem bg_14_15 [Textual] (p : Person) (t : Time) (e : AtLifesEnd p t) (n : ¬ Released p t) :
    (GunaVocab.Predominates p .rajas t →
      (∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BornAmong p .attachedToAction t') ∧ ∃ t', t ≼ t' ∧ AtLevel p .middle t') ∧
    (GunaVocab.Predominates p .tamas t →
      (∃ t', t ≼ t' ∧ NewBodyAt p t t' ∧ BornAmong p .deluded t') ∧ ∃ t', t ≼ t' ∧ AtLevel p .lower t') :=
  ⟨fun r => ⟨bg_14_15_rajas p t e n r, bg_14_18 p _ t e n r⟩, fun h => ⟨bg_14_15_tamas p t e n h, bg_14_18 p _ t e n h⟩⟩

/-- Why 14.15 needs an exception for the released. Without one, nobody released could be under rajas or tamas at life's end. But 14.22
says that activity and delusion do appear in one who is beyond the qualities, and 14.20 that such a one is free from birth. Uses
`Ch08.released_do_not_return`. -/
theorem death_in_rajas_needs_an_exception [Ch02.Textual]
    (unrestricted : ∀ p t, AtLifesEnd p t → GunaVocab.Predominates p .rajas t ∨ GunaVocab.Predominates p .tamas t →
      ∃ t', t ≼ t' ∧ NewBodyAt p t t') :
    ¬ ∃ p t, AtLifesEnd p t ∧ Released p t ∧
      (GunaVocab.Predominates p .rajas t ∨ GunaVocab.Predominates p .tamas t) :=
  fun ⟨p, t, e, r, h⟩ => released_do_not_return p t r (unrestricted p t e h)

/-- 14.18, "go down", against 9.31, "My devotee will not be ruined": a devotee may die in tamas and go down. If that were the
deplorable end of 6.40 and 9.31, no devotee could die so without being released. Going down says where he goes *next*: he still attains
Krishna. Uses `bg_9_31_devotee` and `bg_7_23_devotees`. -/
theorem going_down_is_not_the_deplorable_end [Ch07.Textual] [Ch09.Textual] [Textual] (p : Person) (t : Time)
    (d : DevotionVocab.Devoted p t) (e : AtLifesEnd p t) (n : ¬ Released p t)
    (h : GunaVocab.Predominates p .tamas t) :
    (∃ t', t ≼ t' ∧ AtLevel p .lower t' ∧ ¬ DeplorableEnd p t') ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  let ⟨t', l, a⟩ := bg_14_18 p _ t e n h
  ⟨⟨t', l, a, bg_9_31_devotee p t d t' l⟩, bg_7_23_devotees p t d⟩

/-! ## Block 5: beyond the qualities (14.19–14.25) -/

/-- 14.19: whoever sees that only the qualities act, and knows what is beyond them, attains Krishna and is released. And what the seer
sees is so: whatever anyone does, a quality born of Nature does it, and not the person's Self (13.30). Uses `Ch03.bg_3_28_not_doer` and
`Ch13.bg_13_30`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem bg_14_19 [Ch03.Textual] [Ch04.Interp] [Ch13.Textual] [Textual] (p : Person) (t : Time) (h : SeesBeyond p t) :
    (∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t') ∧ ¬ ThinksDoer p t ∧
      ∀ q a u, Performs q a u → (∃ g, Impels g q a u ∧ BornOfNature (.quality g)) ∧ ¬ SelfDoes (selfOf q) a u :=
  let ⟨t', l, a⟩ := Textual.bg_14_19 p t h
  ⟨⟨t', l, a, Ch04.Interp.interp_bg_4_attaining_releases p t' a⟩, (bg_3_28_not_doer p t h.only_gunas_act).2,
    fun q a u d => Ch13.bg_13_30 q a u d⟩

/-- **14.20 confirms the bridge `Ch13.Interp.interp_bg_13_immortality_releases` for those beyond the qualities.** Of one and the same
person it says "free from birth, death" and "experiences Immortality", and no bridge is used. It does not say that *whoever* is
immortal has transcended the qualities. So for the immortality of 13.13 and 13.26 the bridge is still needed; `Model.immortality_model`
proves that nothing else gives it. -/
theorem bg_14_20 [Textual] (p : Person) (t : Time) (b : BeyondGunas p t) :
    Immortal p t ∧ Released p t ∧ ¬ Sorrowful p t :=
  ⟨bg_14_20_immortal p t b, bg_14_20_free p t b, bg_14_20_sorrow p t b⟩

/-- What is missing for a full proof of that bridge: that transcending the qualities is the only way to immortality. -/
theorem immortality_releases_if_only_so [Textual] (only_so : ∀ p t, Immortal p t → BeyondGunas p t) (p : Person)
    (t : Time) (i : Immortal p t) : Released p t :=
  bg_14_20_free p t (only_so p t i)

/-- 14.5 and 14.20 with 13.22: **at life's end, being released and being beyond the qualities are the same thing**, for whoever has a body.
So every path to release, by whatever name, has by then led beyond the qualities. Uses `Ch13.bg_13_22`.
Bridge: `interp_bg_14_binding_is_attachment`. -/
theorem release_is_transcending [Ch02.Textual] [Ch08.Textual] [Ch13.Textual] [Textual] [Interp] (p : Person)
    (b : Body) (t : Time) (w : Wears p b t) (e : AtLifesEnd p t) : Released p t ↔ BeyondGunas p t :=
  ⟨fun r => Classical.byContradiction fun n =>
    (Ch13.bg_13_22 p t e).1 r (bg_14_5 p b t w n).2, bg_14_20_free p t⟩

/-- 14.22–25: whoever has these marks is beyond the qualities, is established in Brahman and of steady wisdom, is not deluded, and is
free now, while still living. The sameness toward friend and foe is what brings being in Brahman (5.19). Uses `Ch05.Textual.bg_5_19`,
`Ch05.bg_5_20`. -/
theorem bg_14_25 [Ch02.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time) (h : MarksOfBeyond p t) :
    BeyondGunas p t ∧ InBrahman p t ∧ Steady p t ∧ ¬ Deluded p t ∧ Released p t :=
  have b := Textual.bg_14_25 p t h
  have i := Ch05.Textual.bg_5_19 p t h.friend_and_foe
  ⟨b, i, (Ch05.bg_5_20 p t i).1, (Ch05.bg_5_20 p t i).2, bg_14_20_free p t b⟩

/-- 14.22–23: the qualities go on in one who has gone beyond them. Whichever predominates, its sign appears, and he does not dislike it.
He acts, and they do the work. Uses `bg_3_5` and `bg_3_5_gunas`. Compare `Ch07.crossing_is_not_stopping_the_gunas`. -/
theorem bg_14_22 [Ch03.Textual] [Textual] (p : Person) (t : Time) (h : MarksOfBeyond p t) :
    (GunaVocab.Predominates p .sattva t → Appears p .illumination t ∧ ¬ Dislikes p .illumination t) ∧
      (GunaVocab.Predominates p .rajas t → Appears p .activity t ∧ ¬ Dislikes p .activity t) ∧
      (GunaVocab.Predominates p .tamas t → Appears p .delusion t ∧ ¬ Dislikes p .delusion t) ∧
      ∃ a g, Performs p a t ∧ Impels g p a t :=
  have s := bg_14_17_sattva p t
  have r := bg_14_12 p .activity t rfl
  have d := bg_14_13 p .delusion t rfl
  let ⟨a, x⟩ := bg_3_5 p t
  let ⟨g, i⟩ := bg_3_5_gunas p a t x
  ⟨fun q => ⟨s q, h.no_dislike _ (.inl rfl) (s q)⟩, fun q => ⟨r q, h.no_dislike _ (.inr (.inl rfl)) (r q)⟩,
    fun q => ⟨d q, h.no_dislike _ (.inr (.inr rfl)) (d q)⟩, a, g, x, i⟩

/-- 14.22 speaks of delusion "when it appears" in one beyond the qualities. That cannot be the person's being deluded: such a person is
established in Brahman, and by 2.72 not deluded. If it were, tamas could never predominate in someone with these marks. Uses
`Ch14.bg_14_25`. -/
theorem delusion_appearing_is_not_being_deluded [Ch02.Textual] [Ch05.Textual] [Textual]
    (misreading : ∀ p t, Appears p .delusion t → Deluded p t) :
    ¬ ∃ p t, MarksOfBeyond p t ∧ GunaVocab.Predominates p .tamas t :=
  fun ⟨p, t, h, d⟩ => (bg_14_25 p t h).2.2.2.1 (misreading p t (bg_14_13 p .delusion t rfl d))

/-- 14.20–25 and the bridge `Ch07.Interp.interp_bg_7_crossing_ends_delusion`. No verse says that crossing the Maya "constituted by the
gunas" (7.14) is transcending the gunas (14.26). *If* those who have crossed it have the marks of 14.22–25, that bridge follows. So
14.22–25 support it, and do not prove it. -/
theorem crossing_ends_delusion_if_marks [Ch02.Textual] [Ch05.Textual] [Textual]
    (linked : ∀ p t, CrossedMaya p t → MarksOfBeyond p t) (p : Person) (t : Time) (c : CrossedMaya p t) :
    ¬ Deluded p t :=
  (bg_14_25 p t (linked p t c)).2.2.2.1

/-- 14.20–25 with 2.33: going beyond the qualities is no way out of the battle. If it falls to an Arjuna who is beyond them, he fights,
because refusing would come from desire, and desire excludes release. Compare `Ch12.undertakings_renounced_he_fights`. Uses
`Ch03.refusal_is_desire` and `Ch08.desire_excludes_release`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem beyond_the_qualities_he_fights [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp]
    [Textual] (t : Time) (oc : Occasion arjuna battle t) (b : BeyondGunas arjuna t) : Performs arjuna battle t :=
  Classical.byContradiction fun n =>
    desire_excludes_release arjuna t (.inr (refusal_is_desire t oc n)) (bg_14_20_free arjuna t b)

/-- 14.23, "sitting like one indifferent … does not move", and 14.25, "has renounced all undertakings", are not inaction. If they were,
by 3.5 nobody could have these marks. Uses `bg_3_5`. Compare `Ch12.renouncing_undertakings_is_not_inaction`. -/
theorem sitting_unmoved_is_not_inaction [Ch03.Textual]
    (misreading : ∀ p t, ¬ ShakenByGunas p t → HasTrait p .renouncedUndertakings t → ∀ a, ¬ Performs p a t) :
    ¬ ∃ p t, MarksOfBeyond p t :=
  fun ⟨p, t, h⟩ => let ⟨a, d⟩ := bg_3_5 p t
  misreading p t h.unshaken h.renounced a d

/-! ## Block 6: devotion (14.26–14.27) -/

/-- 14.26 answers 14.21, "how do they transcend these three qualities?": by devotion. Whoever is devoted to Krishna alone goes beyond the
qualities, is then fit for becoming Brahman, immortal and released, and also attains Krishna. That becoming Brahman *is* attaining him
is not said. Uses `bg_7_23_devotees`. -/
theorem bg_14_26 [Ch07.Textual] [Textual] (p : Person) (t : Time) (d : SoleDevotion p t) :
    (∃ t', t ≼ t' ∧ BeyondGunas p t' ∧ FitForBrahman p t' ∧ Immortal p t' ∧ Released p t') ∧
      ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  let ⟨t', l, b, f⟩ := Textual.bg_14_26 p t d
  ⟨⟨t', l, b, f, bg_14_20_immortal p t' b, bg_14_20_free p t' b⟩, bg_7_23_devotees p t d.devoted⟩

/-- Why 14.26 is read as "then or later". If devotion carried one beyond the qualities at once, whoever is devoted to Krishna alone would
already be without desire and sin, and the sinner of 9.30 who worships him alone could not exist. Uses `Ch08.desire_excludes_release`.
Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem if_devotion_transcended_at_once [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Textual]
    (stronger : ∀ p t, SoleDevotion p t → BeyondGunas p t) (p : Person) (t : Time) (d : SoleDevotion p t) :
    (∀ o, ¬ Desires p o t) ∧ ¬ IncursSin p t :=
  have r := bg_14_20_free p t (stronger p t d)
  ⟨fun o h => desire_excludes_release p t (.inr ⟨o, h⟩) r, fun s => desire_excludes_release p t (.inl s) r⟩

/-! ## Verses recorded as data -/

/-- 14.27: that of which Krishna is the abode, or basis (*pratiṣṭhā*). It is given as the reason ("for") of 14.26. What the relation is, the
schools dispute, and no premise depends on it. -/
def bg_14_27_abode_of : List String := [
  "Brahman, the indestructible and immutable", "the eternal Dharma", "absolute Bliss"]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨14, 1, .krishna, "I shall speak again of the best of all knowledge, by which the sages reached the highest perfection"⟩,
  ⟨14, 21, .arjuna, "By what signs is one beyond the qualities known? How does he behave, and how does he transcend them?"⟩,
  ⟨14, 27, .krishna, "For I am the abode of Brahman, of the eternal Dharma and of absolute Bliss"⟩]

end Gita.Ch14
