import Gita.Core
import Gita.Ch02
import Gita.Ch03
import Gita.Ch04
import Gita.Ch05
import Gita.Ch06

/-!
# Chapter 7: Jñāna-Vijñāna Yoga

Built on `Core.lean` and chapters 2 to 6, none of which is changed. The layout is the same as
before:

* `SeekerVocab` adds the words this chapter needs.
* `Textual` holds premises stated in verses, named `bg_7_<verse>`.
* `Interp` holds two bridge premises, named `interp_bg_7_…`.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them. "When A, then B" places
both sides at the same time. "Attains", "go to" and "can transcend" are read as "then or later".

**Devotion words reused.** "Adore Me" and "My devotees" (7.16, 7.23, 7.28) are `Devoted`, as in
4.3, 6.31 and 6.47. "Go to Me" and "attains Me" (7.19, 7.23) are `AttainsKrishna`, as in 4.9. "Mind
fixed on Me" (7.1) and "set on the path leading only to Me, … the supreme Goal" (7.18) are
`MindOnKrishna`, as in 6.14. Verse 7.23 links the first two: devotion leads to attaining Krishna.
`AbidesInKrishna` is not used here; 7.7 and 7.12 say of *things* that they are in Krishna.

**Remarks on the source.** No line is missing and no clause is garbled in this chapter.

* 7.13: "these three *qualities made of the gunas*" is circular, since the gunas are the qualities.
  The Sanskrit has *bhāva*, "states" or "things", the word of 7.12.
* 7.19: "attains Me" is *prapadyate*, the verb rendered "take refuge" in 7.14–15 and "resort to" in
  7.20. We follow the English; see `Textual.bg_7_19`.
* 7.18: "the Self itself" takes *me* with "opinion". Other translators read "My very Self".
* 7.29: the bracketed sentences in the data are the translator's commentary, not the verse.
-/

namespace Gita.Ch07

open Gita
open Gita.Ch02 hiding Textual Interp recorded
open Gita.Ch03 hiding Textual Interp recorded
open Gita.Ch04 hiding Textual Interp recorded
open Gita.Ch05 hiding Textual Interp recorded
open Gita.Ch06 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- Krishna's two Natures (*prakṛti*, 7.4–5). The parts of the lower are in `bg_7_4_eightfold`. -/
inductive Nature | lower | higher
  deriving DecidableEq, Repr

/-- The four classes of people who adore Krishna (7.16). -/
inductive Adorer | afflicted | seekerOfKnowledge | seekerOfWealth | knower
  deriving DecidableEq, Repr

class SeekerVocab [World] where
  /-- Knows Krishna "fully" (7.1), "in truth" (7.3), as he is beyond the gunas (7.13, 7.25–26).

  **Accepted by the project author.** -/
  KnowsKrishna : Person → Time → Prop
  /-- There remains nothing else here to be known (7.2). -/
  NothingLeftToKnow : Person → Time → Prop
  /-- Takes refuge in Krishna (*āśraya*, 7.1, 7.29; *prapadyante*, 7.14–15). Not identified with
  `Devoted`, since no verse here says that the two are one. -/
  TakesRefuge : Person → Time → Prop
  /-- `SourceOf n e`: the Nature `n` is a source of `e` (7.6). -/
  SourceOf : Nature → Entity → Prop
  /-- The Self is Krishna's higher Nature "in the form of an individual soul" (7.5). -/
  OfHigherNature : Atman → Prop
  /-- Springs from Krishna (7.6, 7.12). It does not say that the thing begins to have being, nor
  that Krishna acts; see `origin_is_not_beginning` and `origin_is_not_agency`.

  **Accepted by the project author.** -/
  FromKrishna : Entity → Prop
  /-- Has its end in Krishna (7.6). -/
  EndsInKrishna : Entity → Prop
  HigherThanKrishna : Entity → Prop
  /-- Is strung on Krishna (7.7), is within him (7.12). -/
  InKrishna : Entity → Prop
  /-- Krishna is *in* the thing, in the sense that 7.12 denies. It is not pervading; see
  `being_in_is_not_pervading`.

  **Accepted by the project author.** -/
  ContainsKrishna : Entity → Prop
  /-- `MadeOf e g`: the thing is made of the quality `g` (7.12). -/
  MadeOf : Entity → Guna → Prop
  /-- Has crossed over Maya, which is constituted by the gunas (7.14). It does not mean that the
  gunas stop working; see `crossing_is_not_stopping_the_gunas`.

  **Accepted by the project author.** -/
  CrossedMaya : Person → Time → Prop
  /-- Is one of the foolish, depraved evildoers of demonic ways (7.15). -/
  EvilDoer : Person → Time → Prop
  /-- Is a person of virtuous deeds (7.16, 7.28). Distinct from `AccruesVirtue`, which 2.50 denies
  of whoever has yoga; see `virtuous_deeds_are_not_accrued_virtue`.

  **Accepted by the project author.** -/
  VirtuousDeeds : Person → Time → Prop
  Afflicted : Person → Time → Prop
  SeeksKnowledge : Person → Time → Prop
  SeeksWealth : Person → Time → Prop
  /-- Is dear to Krishna (7.17). -/
  DearToKrishna : Person → Time → Prop
  /-- In Krishna's opinion, is the Self itself (7.18). It records how Krishna *regards* the person.
  Whether their Selves are one is left open; see `bg_7_18_one_self`.

  **Accepted by the project author.** -/
  HeldAsSelf : Person → Time → Prop
  /-- Realizes that Vasudeva is all (7.19). Kept apart from `SeesKrishnaInAll` (6.30), since "is
  all" may say more than "is seen in all". -/
  SeesKrishnaAsAll : Person → Time → Prop
  /-- Resorts to, and worships, other deities (7.20–23). -/
  ResortsToOthers : Person → Time → Prop
  /-- `GodsGift p o t`: at `t` the person has the desired object `o`, obtained by worshipping other
  deities and dispensed by Krishna alone (7.22).

  **Accepted by the project author.** -/
  GodsGift : Person → Obj → Time → Prop
  /-- Has gone to the gods (7.23). -/
  WithGods : Person → Time → Prop
  /-- Thinks of Krishna as having become manifest from the unmanifest (7.24).

  **Accepted by the project author.** -/
  ThinksBecameManifest : Person → Time → Prop
  /-- Krishna knows this being (7.26). -/
  KnownToKrishna : Entity → Prop
  /-- The time is that of the person's birth (7.27). `Ch06.BornInto` holds *after* a birth. -/
  AtBirth : Person → Time → Prop
  /-- Knows Brahman, the individual Self, and all about actions (7.29). The three are one
  predicate; 8.1–3 takes them apart. -/
  KnowsBrahmanAndAction : Person → Time → Prop
  /-- Knows Krishna in the physical and divine planes and in the context of sacrifice (7.30). -/
  KnowsInAllPlanes : Person → Time → Prop

export SeekerVocab (KnowsKrishna NothingLeftToKnow TakesRefuge SourceOf OfHigherNature FromKrishna
  EndsInKrishna HigherThanKrishna InKrishna ContainsKrishna MadeOf CrossedMaya EvilDoer
  VirtuousDeeds Afflicted SeeksKnowledge SeeksWealth DearToKrishna HeldAsSelf SeesKrishnaAsAll
  ResortsToOthers GodsGift WithGods ThinksBecameManifest KnownToKrishna AtBirth
  KnowsBrahmanAndAction KnowsInAllPlanes)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab]

/-- What it is to belong to one of the four classes of 7.16. "The man of Knowledge" (*jñānin*) is one
who has the Knowledge of 4.34–39, `HasKnowledge`.

**Accepted by the project author.** -/
def OfClass (p : Person) (t : Time) : Adorer → Prop
  | .afflicted => Afflicted p t
  | .seekerOfKnowledge => SeeksKnowledge p t
  | .seekerOfWealth => SeeksWealth p t
  | .knower => HasKnowledge p t

/-- 7.17: "one-pointed devotion" (*eka-bhakti*), read as adoring Krishna and no other deity.

**Accepted by the project author.** -/
structure SoleDevotion (p : Person) (t : Time) : Prop where
  devoted : DevotionVocab.Devoted p t
  no_other : ¬ ResortsToOthers p t

/-! ## Textual premises -/

class Textual : Prop where
  -- Knowing Krishna
  /-- 7.1: with your mind fixed on Me, practicing yoga and taking refuge in Me, you will certainly
  and fully know Me. Said to Arjuna. "Practicing" is read as constant, as in 6.15. -/
  bg_7_1 : ∀ t, MindOnKrishna arjuna t → TakesRefuge arjuna t →
    (∀ t', t ≼ t' → Practices arjuna t') → ∃ t', t ≼ t' ∧ KnowsKrishna arjuna t'
  /-- 7.2: after experiencing this, there remains nothing else here to be known. "This Knowledge"
  is read as the knowing of Krishna that 7.1 has just promised. -/
  bg_7_2 : ∀ p t, KnowsKrishna p t → NothingLeftToKnow p t
  /-- 7.3: even among the perfected, "one perchance knows Me in truth". Read as: someone, other
  than Krishna, does at some time. How rare this is, is not encoded. -/
  bg_7_3 : ∃ p t, p ≠ krishna ∧ KnowsKrishna p t
  -- Krishna's Natures
  /-- 7.5: the higher Nature has taken the form of individual souls. Nothing is said here about how
  many souls there are. -/
  bg_7_5 : ∀ p, p ≠ krishna → OfHigherNature (selfOf p)
  /-- 7.6: all beings have both Natures as their source. "Beings" (*bhūtāni*) are read as bodies,
  as in 2.28. -/
  bg_7_6_source : ∀ n b, SourceOf n (.body b)
  /-- 7.6: Krishna is the origin and the end of the entire universe. "The universe" is read as
  whatever is ever manifest, which by 2.25 excludes the Selves. -/
  bg_7_6_origin : ∀ e t, ManifestAt e t → FromKrishna e ∧ EndsInKrishna e
  /-- 7.7: there is nothing higher than Krishna. -/
  bg_7_7_highest : ∀ e, ¬ HigherThanKrishna e
  /-- 7.7: "all this is strung on Me". "All this" covers every entity, as in 2.17. -/
  bg_7_7_strung : ∀ e, InKrishna e
  /-- 7.12: things made of sattva, rajas and tamas spring from Krishna, and he is not in them.
  ("They are within Me" is 7.7.) -/
  bg_7_12 : ∀ e g, MadeOf e g → FromKrishna e ∧ ¬ ContainsKrishna e
  -- Maya and refuge
  /-- 7.13, 7.25: this deluded world does not know Me. -/
  bg_7_13 : ∀ p t, Deluded p t → ¬ KnowsKrishna p t
  /-- 7.14: those who take refuge in Me *alone* (*mām eva*) cross over this Maya, then or later. "Alone" is read as: not
  resorting to other deities, for whom 7.20 has the same verb (*prapadyante*). "Difficult" is not encoded.

  An earlier version left out "alone". Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_7_14 : ∀ p t, TakesRefuge p t → ¬ ResortsToOthers p t → ∃ t', t ≼ t' ∧ CrossedMaya p t'
  /-- 7.15: the evildoers are deprived of their wisdom. The same loss of knowledge is ascribed to
  desire in 7.20 and 3.39, so `KnowledgeCovered` is reused. -/
  bg_7_15_deprived : ∀ p t, EvilDoer p t → KnowledgeCovered p t
  /-- 7.15: and they do not take refuge in Me. -/
  bg_7_15_no_refuge : ∀ p t, EvilDoer p t → ¬ TakesRefuge p t
  -- Those who adore
  /-- 7.16: people of virtuous deeds, of four classes, adore Me. Read as: whoever adores Krishna is
  of virtuous deeds and in one of the four classes.

  **Accepted by the project author.** -/
  bg_7_16 : ∀ p t, DevotionVocab.Devoted p t → VirtuousDeeds p t ∧ ∃ k, OfClass p t k
  /-- 7.17: of them, the man of Knowledge is "endowed with constant steadfastness". This is
  *nitya-yukta*, so he is `Disciplined` from then on. It is read as a description and not as an
  extra condition, because 7.18 gives it as a reason. (His one-pointed devotion is proved in
  `bg_7_17`.)

  **Accepted by the project author.** -/
  bg_7_17_steadfast : ∀ p t, DevotionVocab.Devoted p t → HasKnowledge p t →
    ∀ t', t ≼ t' → Disciplined p t'
  /-- 7.17: he excels. -/
  bg_7_17_excels : ∀ p t, DevotionVocab.Devoted p t → HasKnowledge p t → Excels p t
  /-- 7.17: and is dear to Me. -/
  bg_7_17_dear : ∀ p t, DevotionVocab.Devoted p t → HasKnowledge p t → DearToKrishna p t
  /-- 7.18: "the man of Knowledge is the Self itself. This is my opinion."

  **Accepted by the project author.** -/
  bg_7_18_self : ∀ p t, DevotionVocab.Devoted p t → HasKnowledge p t → HeldAsSelf p t
  /-- 7.18: he is set on the path leading only to Me, the supreme Goal. -/
  bg_7_18_set : ∀ p t, DevotionVocab.Devoted p t → HasKnowledge p t → MindOnKrishna p t
  /-- 7.19: the man of Knowledge attains Me, realizing that Vasudeva is all. "At the end of many
  births" is not encoded; see `knower_is_not_reborn`. The Sanskrit verb can also mean "takes
  refuge"; with that reading only the first half of the conclusion would change.

  **Accepted by the project author.** -/
  bg_7_19 : ∀ p t, HasKnowledge p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ SeesKrishnaAsAll p t'
  -- Those who worship other deities
  /-- 7.20: people deprived of wisdom by desires resort to other deities. Read as saying what moves
  those who do so, not that everyone with desires does. (That their knowledge is covered follows
  from 3.39.)

  **Accepted by the project author.** -/
  bg_7_20 : ∀ p t, ResortsToOthers p t → ∃ o, Desires p o t
  /-- 7.22: worshipping with faith, they get those desired results, dispensed by Me alone. -/
  bg_7_22 : ∀ p o t, ResortsToOthers p t → Faithful p t → Desires p o t →
    ∃ t', t ≼ t' ∧ GodsGift p o t'
  /-- 7.23: that result is limited (*antavat*, "having an end"). -/
  bg_7_23_limited : ∀ p o t, GodsGift p o t → ∃ t', t ≼ t' ∧ ¬ GodsGift p o t'
  /-- 7.23: the worshippers of gods go to the gods. -/
  bg_7_23_gods : ∀ p t, ResortsToOthers p t → ∃ t', t ≼ t' ∧ WithGods p t'
  /-- 7.23: "My devotees go to Me alone." No class of devotee is excepted.

  **Accepted by the project author.** -/
  bg_7_23_devotees : ∀ p t, DevotionVocab.Devoted p t → ∃ t', t ≼ t' ∧ AttainsKrishna p t'
  -- Who does not know Krishna
  /-- 7.24: those who think of Me as having become manifest from the unmanifest are unaware of My
  supreme state.

  **Accepted by the project author.** -/
  bg_7_24 : ∀ p t, ThinksBecameManifest p t → ¬ KnowsKrishna p t
  /-- 7.25: "I do not become manifest to all." Read with the verse's next sentence, "this deluded
  world does not know Me": someone, at some time, does not know him. -/
  bg_7_25 : ∃ p t, ¬ KnowsKrishna p t
  /-- 7.26: Krishna knows the past, present and future beings. -/
  bg_7_26_knows : ∀ b t, ManifestAt (.body b) t → KnownToKrishna (.body b)
  /-- 7.26: "but no one knows Me!"

  **Interpretive restriction.** The verse states no exception. Without one it contradicts 7.3; see
  `no_one_knows_needs_an_exception`. We except Krishna himself and those who take refuge in him,
  whom 7.1, 7.14 and 7.29 set apart from the deluded world.

  **Accepted by the project author.** -/
  bg_7_26_unknown : ∀ p t, p ≠ krishna → ¬ TakesRefuge p t → ¬ KnowsKrishna p t
  /-- 7.27: all creatures are bewildered at birth, by a delusion that arises from likes and
  dislikes. -/
  bg_7_27 : ∀ p t, AtBirth p t → Deluded p t ∧ ¬ FreeOfLikesDislikes p t
  -- Who does
  /-- 7.28: those of virtuous deeds whose sin has come to an end, being free from the delusion of
  duality, adore Me. The delusion "of duality" (*dvandva-moha*) is read as all delusion, since 7.27 makes the one the cause of the
  other. An end of sin (*anta-gataṁ pāpam*) means that none is carried any
  more, and none is incurred from then on. "Firm in their
  convictions" is not encoded.

  **Accepted by the project author.** -/
  bg_7_28 : ∀ p t, VirtuousDeeds p t → FreeOfSin p t → (∀ t', t ≼ t' → ¬ IncursSin p t') →
    ¬ Deluded p t ∧ DevotionVocab.Devoted p t
  /-- 7.29: those who strive, resorting to Me, to be free from old age and death come to know
  Brahman, the individual Self, and all about actions. "Strive" is the verb of 6.36 and 6.45. -/
  bg_7_29 : ∀ p t, Strives p t → TakesRefuge p t → ∃ t', t ≼ t' ∧ KnowsBrahmanAndAction p t'
  /-- 7.30: those who know Me in all these planes, with concentrated minds (*yukta*), know Me even
  at the time of death. -/
  bg_7_30 : ∀ p t, KnowsInAllPlanes p t → Disciplined p t →
    ∀ t', t ≼ t' → AtLifesEnd p t' → KnowsKrishna p t'

/-! ## Interpretive bridges -/

class Interp : Prop where
  /-- 7.13 says that the world is deluded by the gunas, and 7.14 that this Maya "constituted by the
  gunas" can be crossed. The chapter does not say what is gained by crossing. For 7.14 to be the
  way out of 7.13, whoever has crossed Maya must no longer be deluded.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 14 (14.20, transcending the three qualities)
  interp_bg_7_crossing_ends_delusion : ∀ p t, CrossedMaya p t → ¬ Deluded p t
  /-- 7.1–2 promise a knowing of Krishna, called "this Knowledge" (*jñāna*); 7.16–19 praise the man
  of Knowledge (*jñānin*). The chapter does not say that who gets the first becomes the second.
  This joins them in one direction only: by 7.3 even the perfected may not know Krishna in truth.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 15 (15.19, who knows Me thus is all-knowing)
  interp_bg_7_knowing_krishna_is_knowledge : ∀ p t, KnowsKrishna p t → HasKnowledge p t

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch04.Interp Ch05.Textual Ch06.Textual
  Textual Interp

/-! ## Block 1: Krishna and what springs from him (7.4–7.12) -/

/-- Something is manifest at some time. Uses `bg_2_14_produce` and `bg_2_14_transient`. -/
theorem something_is_manifest [Ch02.Textual] : ∃ e t, ManifestAt e t :=
  let ⟨c, _⟩ := bg_2_14_produce .happiness
  let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_14_transient c
  ⟨_, t, m⟩

/-- 7.6 against 2.16: Krishna is the origin of the universe, but not in the sense that things begin
to have being, since nothing does. What springs from him is their appearing. Uses
`Ch02.nothing_comes_to_be` and `something_is_manifest`. -/
theorem origin_is_not_beginning [Ch02.Textual] [Textual] :
    ¬ ∀ e, FromKrishna e → ComesToBe e :=
  fun misreading => let ⟨e, t, m⟩ := something_is_manifest
  nothing_comes_to_be e (misreading e (bg_7_6_origin e t m).1)

/-- 7.6 against 4.13: being the origin is not being the agent. If it were, Krishna would really do
something, and 4.13 says that he is no agent. Uses `bg_4_13_non_agent`. -/
theorem origin_is_not_agency [Ch02.Textual] [Ch04.Textual] [Textual] :
    ¬ ∀ e, FromKrishna e → ∃ a t, ReallyDoes krishna a t :=
  fun misreading => let ⟨e, t, m⟩ := something_is_manifest
  let ⟨a, u, h⟩ := misreading e (bg_7_6_origin e t m).1
  bg_4_13_non_agent a u h

/-- 7.12: things made of the gunas are in Krishna, and he is not in them. -/
theorem bg_7_12 [Textual] (e : Entity) (g : Guna) (h : MadeOf e g) :
    FromKrishna e ∧ InKrishna e ∧ ¬ ContainsKrishna e :=
  ⟨(Textual.bg_7_12 e g h).1, bg_7_7_strung e, (Textual.bg_7_12 e g h).2⟩

/-- 7.12 against 2.24: "I am not in them" cannot mean that Krishna's Self does not pervade them,
because every Self pervades everything. If it did, nothing would be made of the gunas. The same
distinction keeps 7.12 compatible with 6.30, "sees Me in everything". Uses
`bg_2_24_omnipresent`. -/
theorem being_in_is_not_pervading [Ch02.Textual] [Textual]
    (misreading : ∀ e, ContainsKrishna e ↔ Pervades (selfOf krishna) e) : ¬ ∃ e g, MadeOf e g :=
  fun ⟨e, g, h⟩ => (Textual.bg_7_12 e g h).2 ((misreading e).2 (bg_2_24_omnipresent _ e))

/-- 3.5 and 4.13 against a strong reading of 7.13: Krishna is "transcendental to" the gunas, but not
in the sense that none works through him, for he performs acts, and by 3.5 every act of anyone is
the gunas' work. Chapters 3 and 4 already say this. Uses `bg_3_5_gunas` and `bg_4_13_agent`. -/
theorem gunas_work_through_krishna [Ch03.Textual] [Ch04.Textual] :
    ∃ g t, Impels g krishna classification t :=
  let ⟨t, h⟩ := bg_4_13_agent
  let ⟨g, i⟩ := bg_3_5_gunas _ _ t h
  ⟨g, t, i⟩

/-- 7.4–5 with 3.42: mind and intellect belong to the lower Nature, the soul to the higher one, and
3.42 likewise ranks the Self above both. Uses `Ch03.bg_3_42`. -/
theorem bg_7_5_agrees_with_3_42 [Ch03.Textual] : Above .self .mind ∧ Above .self .intellect :=
  ⟨bg_3_42 .mind nofun, bg_3_42 .intellect nofun⟩

/-- 7.11 calls Krishna "desire that is not contrary to righteousness", while chapter 3 calls desire
the enemy. For the person who has it, a righteous desire is still a desire: it deludes and leaves
no peace. So 7.11, which is kept as data, tells whose desire it is, not that having it is harmless.
Uses `bg_2_70`, `bg_3_39` and `bg_3_40`. -/
theorem righteous_desire_still_deludes [Ch02.Textual] [Ch03.Textual]
    (Righteous : Obj → Prop) (p : Person) (o : Obj) (t : Time) (_ : Righteous o)
    (d : Desires p o t) : Deluded p t ∧ ¬ Peaceful p t :=
  ⟨bg_3_40 p t (bg_3_39 p o t d), bg_2_70 p o t d⟩

/-! ## Block 2: Maya and refuge (7.13–7.15) -/

/-- 7.13–14: whoever takes refuge in Krishna alone comes to be free of delusion.
Bridge: `interp_bg_7_crossing_ends_delusion`. -/
theorem bg_7_14 [Textual] [Interp] (p : Person) (t : Time) (r : TakesRefuge p t) (n : ¬ ResortsToOthers p t) :
    ∃ t', t ≼ t' ∧ CrossedMaya p t' ∧ ¬ Deluded p t' :=
  let ⟨t', l, c⟩ := Textual.bg_7_14 p t r n
  ⟨t', l, c, interp_bg_7_crossing_ends_delusion p t' c⟩

/-- 7.14 against 3.5: crossing Maya, "constituted by the gunas", cannot mean that the gunas no
longer work through one. Everyone always acts, and every act is theirs, so nobody could cross, and
by 7.14 nobody could even take refuge in him alone. One who has crossed is no longer *deluded* by them. Uses
`bg_3_5` and `bg_3_5_gunas`. -/
theorem crossing_is_not_stopping_the_gunas [Ch03.Textual] [Textual]
    (misreading : ∀ p t, CrossedMaya p t → ∀ g a, ¬ Impels g p a t) :
    ¬ ∃ p t, TakesRefuge p t ∧ ¬ ResortsToOthers p t := by
  rintro ⟨p, t, r, n⟩
  obtain ⟨t', _, c⟩ := Textual.bg_7_14 p t r n
  obtain ⟨a, h⟩ := bg_3_5 p t'
  obtain ⟨g, i⟩ := bg_3_5_gunas p a t' h
  exact misreading p t' c g a i

/-- 7.15: the evildoers are indeed "foolish" (*mūḍha*, deluded), and they do not know Krishna. Uses
`bg_3_40`. -/
theorem bg_7_15 [Ch03.Textual] [Textual] (p : Person) (t : Time) (e : EvilDoer p t) :
    Deluded p t ∧ ¬ KnowsKrishna p t ∧ ¬ TakesRefuge p t :=
  have d := bg_3_40 p t (bg_7_15_deprived p t e)
  ⟨d, bg_7_13 p t d, bg_7_15_no_refuge p t e⟩

/-! ## Block 3: those who adore (7.16–7.19) -/

/-- 7.23 with 4.9–10: whoever adores Krishna, for whatever reason, attains him and is released, then
or later. Bridge: `interp_bg_4_attaining_releases`. -/
theorem devotee_is_released [Ch04.Interp] [Textual] (p : Person) (t : Time)
    (d : DevotionVocab.Devoted p t) : ∃ t', t ≼ t' ∧ AttainsKrishna p t' ∧ Released p t' :=
  let ⟨t', l, h⟩ := bg_7_23_devotees p t d
  ⟨t', l, h, interp_bg_4_attaining_releases p t' h⟩

/-- 7.23 with 4.3, "you are My devotee": Arjuna will be released. This has no "if". Compare 18.65.
Uses `bg_4_3`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem arjuna_will_be_released [Ch04.Textual] [Ch04.Interp] [Textual] :
    ∃ t, now ≼ t ∧ AttainsKrishna arjuna t ∧ Released arjuna t :=
  devotee_is_released arjuna now bg_4_3

/-- 7.16–18: a devotee who still desires something, such as wealth, is deluded and does not know
Krishna yet, but will be released all the same. So "all of these are noble". Uses `bg_3_39` and
`bg_3_40`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem desiring_devotee [Ch03.Textual] [Ch04.Interp] [Textual] (p : Person) (o : Obj) (t : Time)
    (d : DevotionVocab.Devoted p t) (h : Desires p o t) :
    ¬ KnowsKrishna p t ∧ ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨t', l, _, r⟩ := devotee_is_released p t d
  ⟨bg_7_13 p t (bg_3_40 p t (bg_3_39 p o t h)), t', l, r⟩

/-- 7.17: the man of Knowledge excels, has constant yoga, and adores Krishna alone. That he turns to
no other deity is proved: by 7.20 desire would have to move him, and Knowledge ends desire. Uses
`Ch04.knowledge_ends_desire`. -/
theorem bg_7_17 [Ch03.Textual] [Ch04.Textual] [Textual] (p : Person) (t : Time)
    (d : DevotionVocab.Devoted p t) (k : HasKnowledge p t) :
    Excels p t ∧ Disciplined p t ∧ SoleDevotion p t :=
  ⟨bg_7_17_excels p t d k, bg_7_17_steadfast p t d k t (Sorts.le_refl t), d, fun r =>
    let ⟨o, h⟩ := bg_7_20 p t r
    (knowledge_ends_desire p t k t (Sorts.le_refl t)).1 o h⟩

/-- 7.17–18 with 6.46–47: the man of Knowledge is himself a yogi, and, given faith, one of the best.
So this chapter's praise of him and chapter 6's praise of the yogi agree. Uses `bg_6_47`. -/
theorem knower_is_best_yogi [Ch06.Textual] [Textual] (p : Person) (t : Time)
    (d : DevotionVocab.Devoted p t) (k : HasKnowledge p t) (f : Faithful p t) :
    Disciplined p t ∧ BestYogi p t :=
  have y := bg_7_17_steadfast p t d k t (Sorts.le_refl t)
  ⟨y, bg_6_47 p t y (bg_7_18_set p t d k) f d⟩

/-- 6.46 against 7.17: "those of knowledge" whom the yogi is higher than are not the men of
Knowledge of this chapter. Suppose they were, and take any ranking of persons in which nobody is
above himself. A man of Knowledge who adores Krishna is a yogi, so he would be above himself; hence
there would be no such man. Uses `bg_6_46`. -/
theorem those_of_knowledge_are_not_the_knowers [Ch06.Textual] [Textual]
    (Above : Person → Person → Prop) (irreflexive : ∀ p, ¬ Above p p)
    (misreading : YogiHigherThan .knowledge → ∀ p q t, Disciplined p t → HasKnowledge q t →
      Above p q) : ¬ ∃ p t, DevotionVocab.Devoted p t ∧ HasKnowledge p t :=
  fun ⟨p, t, d, k⟩ => irreflexive p (misreading (bg_6_46 .knowledge) p p t
    (bg_7_17_steadfast p t d k t (Sorts.le_refl t)) k)

/-- 7.17 with 2.51 and 6.2: the man of Knowledge who adores Krishna is released already, not only
later. Bridges: those of `Ch06.yogi_is_released`. -/
theorem knower_is_released [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual]
    (p : Person) (t : Time) (d : DevotionVocab.Devoted p t) (k : HasKnowledge p t) :
    Released p t :=
  (yogi_is_released p t (bg_7_17_steadfast p t d k t (Sorts.le_refl t))).2.2.2.1

/-- 7.19, "at the end of many births": the many births come before the Knowledge and not after it.
From then on he takes no new body. Uses `bg_2_51_unborn`.
Bridges: those of `Ch06.yogi_is_released`. -/
theorem knower_is_not_reborn [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Ch06.Interp] [Textual]
    (p : Person) (t : Time) (d : DevotionVocab.Devoted p t) (k : HasKnowledge p t) (t' : Time)
    (l : t ≼ t') : ¬ NewBodyAt p t t' :=
  fun ⟨b, w, n⟩ => n (bg_2_51_unborn p t (knower_is_released p t d k) t' b l w)

/-- What a stronger reading of 7.18 would decide. Suppose "the man of Knowledge is the Self itself"
meant that his Self *is* Krishna's. Then any two such men would share one Self. As `selfOf` does not
change with time, that would have been so before they knew anything. The project leaves the question
open until chapter 13, so this is not a premise. Compare `Ch05.bg_5_7_one_self` and
`Ch06.bg_6_29_one_self`. -/
theorem bg_7_18_one_self [Textual]
    (stronger : ∀ p t, HeldAsSelf p t → selfOf p = selfOf krishna) (p q : Person) (t u : Time)
    (dp : DevotionVocab.Devoted p t) (kp : HasKnowledge p t)
    (dq : DevotionVocab.Devoted q u) (kq : HasKnowledge q u) : selfOf p = selfOf q :=
  (stronger p t (bg_7_18_self p t dp kp)).trans (stronger q u (bg_7_18_self q u dq kq)).symm

/-- 7.16–17 against 2.50: "of virtuous deeds" cannot mean "accruing virtue". The man of Knowledge is
of virtuous deeds, and as a yogi he accrues none. Uses `bg_2_50`.
Bridge: `interp_disciplined_is_yoga`. -/
theorem virtuous_deeds_are_not_accrued_virtue [Ch02.Textual] [Ch02.Interp] [Textual]
    (misreading : ∀ p t, VirtuousDeeds p t → AccruesVirtue p t) :
    ¬ ∃ p t, DevotionVocab.Devoted p t ∧ HasKnowledge p t :=
  fun ⟨p, t, d, k⟩ => (bg_2_50 p t (interp_disciplined_is_yoga p t
    (bg_7_17_steadfast p t d k t (Sorts.le_refl t)))).1.accrues_none (misreading p t (bg_7_16 p t d).1)

/-! ## Block 4: those who worship other deities (7.20–7.23) -/

/-- 7.20 with 3.39–40: those who resort to other deities have their knowledge covered, are deluded,
and do not know Krishna. Uses `bg_3_39` and `bg_3_40`. -/
theorem bg_7_20 [Ch03.Textual] [Textual] (p : Person) (t : Time) (r : ResortsToOthers p t) :
    KnowledgeCovered p t ∧ Deluded p t ∧ ¬ KnowsKrishna p t :=
  let ⟨o, h⟩ := Textual.bg_7_20 p t r
  have c := bg_3_39 p o t h
  have d := bg_3_40 p t c
  ⟨c, d, bg_7_13 p t d⟩

/-- 7.22–23: such a worshipper gets what was desired, and loses it again. -/
theorem bg_7_23 [Textual] (p : Person) (o : Obj) (t : Time) (r : ResortsToOthers p t)
    (f : Faithful p t) (d : Desires p o t) :
    ∃ t', t ≼ t' ∧ GodsGift p o t' ∧ ∃ u, t' ≼ u ∧ ¬ GodsGift p o u :=
  let ⟨t', l, g⟩ := bg_7_22 p o t r f d
  ⟨t', l, g, bg_7_23_limited p o t' g⟩

/-- 7.22 against 5.14: Krishna "dispenses" results, yet the Self links nobody with results. So his
dispensing is not the creating that 5.14 denies of every Self, his own included. Otherwise nobody
could ever worship another deity with faith. Uses `bg_5_14`. -/
theorem dispensing_is_not_creating [Ch05.Textual] [Textual]
    (misreading : ∀ p o t, GodsGift p o t → CreatesFor (selfOf krishna) .results p) :
    ¬ ∃ p t, ResortsToOthers p t ∧ Faithful p t :=
  fun ⟨p, t, r, f⟩ =>
    let ⟨o, d⟩ := Textual.bg_7_20 p t r
    let ⟨t', _, g⟩ := bg_7_22 p o t r f d
    bg_5_14 _ _ _ (misreading p o t' g)

/-! ## Block 5: who does not know Krishna, and who does (7.24–7.30) -/

/-- 7.24 against 4.8: how it can be a mistake to think that Krishna has become manifest, although he
does take form in every age. What appears is a form; his Self never does. Uses `bg_4_8` and
`bg_2_25_unmanifest`. -/
theorem bg_7_24 [Ch02.Textual] [Ch04.Textual] (t : Time) :
    ∃ t' b, t ≼ t' ∧ TakesForm b t' ∧ ¬ ManifestAt (.atman (selfOf krishna)) t' :=
  let ⟨t', b, l, h, _⟩ := bg_4_8 t
  ⟨t', b, l, h, bg_2_25_unmanifest _ t'⟩

/-- 7.25, "birthless and undecaying": Krishna's Self is eternal and never came to be. He is also
never born as creatures are in 7.27, because he would then be deluded, and so bound by action, and
4.14 says that he is not. This agrees with `Ch04.descent_is_not_rebirth`. Uses `bg_2_12`,
`bg_4_14_untainted`, `Ch05.delusion_binds` and `Ch02.nothing_comes_to_be`. Bridges: `interp_bg_3_clinging_binds`,
`interp_action_bondage_is_rebirth`. -/
theorem bg_7_25 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] [Ch04.Textual] [Textual] :
    Eternal (.atman (selfOf krishna)) ∧ ¬ ComesToBe (.atman (selfOf krishna)) ∧
      ∀ t, ¬ AtBirth krishna t :=
  ⟨bg_2_12 _ (.inl rfl), nothing_comes_to_be _, fun t b =>
    bg_4_14_untainted t (delusion_binds _ t (bg_7_27 _ t b).1).1⟩

/-- Why 7.26 needs an exception: taken literally, "no one knows Me" contradicts 7.3, "one perchance
knows Me in truth". -/
theorem no_one_knows_needs_an_exception [Textual] :
    ¬ ∀ p t, p ≠ krishna → ¬ KnowsKrishna p t :=
  fun misreading => let ⟨p, t, n, h⟩ := bg_7_3
  misreading p t n h

/-- 7.3 with 7.26 and 7.14: whoever, other than Krishna, knows him in truth has taken refuge in
him. -/
theorem knowing_takes_refuge [Textual] (p : Person) (t : Time) (n : p ≠ krishna)
    (k : KnowsKrishna p t) : TakesRefuge p t :=
  Classical.byContradiction fun r => bg_7_26_unknown p t n r k

/-- 7.26 with 2.28: Krishna knows every being, since each is manifest at some time. Uses
`bg_2_28`. -/
theorem bg_7_26 [Ch02.Textual] [Textual] (b : Body) : KnownToKrishna (.body b) :=
  let ⟨_, t, _, _, _, _, m, _⟩ := bg_2_28 b
  bg_7_26_knows b t m

/-- 7.27 with 4.35: nobody is born already knowing Krishna, or having Knowledge. Uses
`bg_4_35_undeluded`. -/
theorem nobody_is_born_knowing [Ch04.Textual] [Textual] (p : Person) (t : Time)
    (b : AtBirth p t) : ¬ KnowsKrishna p t ∧ ¬ HasKnowledge p t :=
  have d := (bg_7_27 p t b).1
  ⟨bg_7_13 p t d, fun k => bg_4_35_undeluded p t k t (Sorts.le_refl t) d⟩

/-- 7.28 with 4.36: Knowledge brings devotion. A person of virtuous deeds who has Knowledge never
sins again, and so adores Krishna, has yoga and is released. Uses `Ch04.Textual.bg_4_36` and `Ch04.knowledge_ends_desire`.
Bridges: those of `Ch06.yogi_is_released`. -/
theorem knowledge_brings_devotion [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch04.Textual]
    [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time) (v : VirtuousDeeds p t)
    (k : HasKnowledge p t) : DevotionVocab.Devoted p t ∧ Released p t :=
  have f : ∀ t', t ≼ t' → FreeOfSin p t' := fun t' l =>
    ⟨Ch04.Textual.bg_4_36 p t k t' l, (knowledge_ends_desire p t k t' l).2⟩
  have d := (bg_7_28 p t v (f t (Sorts.le_refl t)) fun t' l => (f t' l).incurs_none).2
  ⟨d, knower_is_released p t d k⟩

/-- 7.28 with 2.72: so does being established in Brahman. The paths of the earlier chapters lead, for
people of virtuous deeds, to adoring Krishna and attaining him. Compare 12.4. Uses
`Ch02.bg_2_72_no_relapse`, `Ch02.steady_has_yoga`, `Ch03.no_desire_no_sin` and `Ch05.bg_5_20`.
Bridge: `interp_disciplined_is_yoga`. -/
theorem brahman_brings_devotion [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch05.Textual] [Textual] (p : Person) (t : Time)
    (v : VirtuousDeeds p t) (b : InBrahman p t) :
    DevotionVocab.Devoted p t ∧ ∃ t', t ≼ t' ∧ AttainsKrishna p t' :=
  have d := (bg_7_28 p t v (steady_has_yoga p t (Ch05.bg_5_20 p t b).1).2.2 fun t' l => no_desire_no_sin p t' fun o =>
    ((bg_2_72_no_relapse p t b t' l).2 o).1).2
  ⟨d, bg_7_23_devotees p t d⟩

/-- 7.1–2 followed through, for Arjuna: mind on Krishna, refuge in him and constant practice bring
him to know Krishna, with nothing left to be known. From then on he has no desire and no sin, and he
attains Krishna and is released. Uses `Ch04.knowledge_ends_desire`.
Bridges: `interp_bg_7_knowing_krishna_is_knowledge`, `interp_bg_4_attaining_releases`. -/
theorem bg_7_1 [Ch03.Textual] [Ch04.Textual] [Ch04.Interp] [Textual] [Interp] (t : Time)
    (m : MindOnKrishna arjuna t) (r : TakesRefuge arjuna t)
    (h : ∀ t', t ≼ t' → Practices arjuna t') :
    ∃ t', t ≼ t' ∧ KnowsKrishna arjuna t' ∧ NothingLeftToKnow arjuna t' ∧
      (∀ u, t' ≼ u → (∀ o, ¬ Desires arjuna o u) ∧ ¬ IncursSin arjuna u) ∧
      ∃ u, t' ≼ u ∧ AttainsKrishna arjuna u ∧ Released arjuna u :=
  let ⟨t', l, k⟩ := Textual.bg_7_1 t m r h
  have j := interp_bg_7_knowing_krishna_is_knowledge _ t' k
  let ⟨u, lu, a, _⟩ := bg_7_19 _ t' j
  ⟨t', l, k, bg_7_2 _ t' k, knowledge_ends_desire _ t' j,
    u, lu, a, interp_bg_4_attaining_releases _ u a⟩

/-- 7.29 with 6.45: those who strive, and keep striving, for freedom from old age and death, resorting to Krishna, know
Brahman and all about actions, and do become free. Uses `bg_6_45`.
Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem bg_7_29 [Ch06.Textual] [Ch06.Interp] [Textual] (p : Person) (t : Time) (s : ∀ t', t ≼ t' → Strives p t')
    (r : TakesRefuge p t) :
    (∃ t', t ≼ t' ∧ KnowsBrahmanAndAction p t') ∧ ∃ t', t ≼ t' ∧ Released p t' :=
  let ⟨t', l, _, g⟩ := bg_6_45 p t s
  ⟨Textual.bg_7_29 p t (s t (Sorts.le_refl t)) r, t', l, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-- 7.30 with 7.13: they die undeluded. Compare 2.72 and 8.5. -/
theorem bg_7_30 [Textual] (p : Person) (t : Time) (k : KnowsInAllPlanes p t)
    (d : Disciplined p t) (t' : Time) (l : t ≼ t') (e : AtLifesEnd p t') :
    KnowsKrishna p t' ∧ ¬ Deluded p t' :=
  have h := Textual.bg_7_30 p t k d t' l e
  ⟨h, fun x => bg_7_13 p t' x h⟩

/-! ## Verses recorded as data -/

/-- 7.4: the eight divisions of the lower Nature. -/
def bg_7_4_eightfold : List String := [
  "earth", "water", "fire", "air", "space", "mind", "intellect", "egoism"]

/-- 7.8–11: what Krishna says he is, and in what. Chapter 10 continues the list. -/
def bg_7_8_manifestations : List (String × String) := [
  ("the taste", "water"), ("the effulgence", "the moon and the sun"),
  ("the letter Om", "all the Vedas"), ("the sound", "space"), ("manhood", "men"),
  ("the sweet fragrance", "the earth"), ("the brilliance", "fire"), ("the life", "all beings"),
  ("the austerity", "ascetics"), ("the eternal seed", "all beings"),
  ("the intellect", "the intelligent"), ("the courage", "the courageous"),
  ("the strength without passion and attachment", "the strong"),
  ("the desire not contrary to righteousness", "creatures")]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨7, 4, .krishna, "His lower Nature is eightfold, from earth to egoism."⟩,
  ⟨7, 8, .krishna, "He is the taste of water, the light of moon and sun, Om, sound, manhood."⟩,
  ⟨7, 9, .krishna, "He is the earth's fragrance, fire's brilliance, life, and austerity."⟩,
  ⟨7, 10, .krishna, "He is the eternal seed of beings, and the intellect of the intelligent."⟩,
  ⟨7, 11, .krishna, "He is strength without passion, and desire not contrary to righteousness."⟩,
  ⟨7, 21, .krishna, "Whatever form a devotee wants to worship, he strengthens that faith."⟩]

end Gita.Ch07
