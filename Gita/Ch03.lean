import Gita.Core
import Gita.Ch02

/-!
# Chapter 3: Karma Yoga

Built on `Core.lean` and `Ch02.lean`, neither of which is changed. The layout follows chapter 2:

* `ActionVocab` adds the words chapter 3 needs and `World` lacks. The gunas use `GunaVocab`,
  which `Core.lean` reserved for this.
* `Textual` holds premises stated in verses, named `bg_3_<verse>`.
* `Interp` holds bridge premises, named `interp_bg_3_<name>`. All three anticipate a later
  chapter and are marked `forward-ref`.
* `recorded` lists the verses kept as data.

A theorem's signature shows what it can depend on: `[Ch02.Textual]`, `[Ch02.Interp]`,
`[Textual]`, `[Interp]`. Chapter 2 premises are used under their own names (`bg_2_…`).

Verses were read from `data/gita.json`. Docstrings paraphrase them. As in chapter 2, "when A,
then B" places both sides at the same time unless noted.
-/

namespace Gita.Ch03

open Gita
open Gita.Ch02 hiding Textual Interp recorded

/-! ## Vocabulary -/

/-- Links of the wheel of sacrifice (3.14–15). -/
inductive Link | creatures | food | rain | sacrifice | action | brahma | immutable
  deriving DecidableEq, Repr

/-- The ranks of 3.42. -/
inductive Faculty | body | organs | mind | intellect | self
  deriving DecidableEq, Repr

class ActionVocab [World] where
  /-- *niyata*, obligatory (3.8, 3.19). -/
  Obligatory : Person → Act → Prop
  /-- A duty still outstanding *for the person's own sake* (*kārya*, 3.17, 3.22). Distinct from
  `Ought`, which covers what one should do for any reason, including the good of the world
  (3.20, 3.25). `no_need_is_not_no_ought` shows why the two must differ.

  **Accepted by the project author:** the sage has nothing left to do for his own sake, and
  still ought to act for the world. -/
  NeedsToDo : Person → Act → Time → Prop
  /-- Done for sacrifice (*yajña*, 3.9, 4.23). Kept apart from `ForGod`: that acting for sacrifice is acting for
  Krishna is said nowhere in these verses. -/
  ForSacrifice : Person → Act → Time → Prop
  /-- Dedicated to Krishna, or to Brahman (3.30, 5.10, 9.27). -/
  ForGod : Person → Act → Time → Prop
  /-- The guna does the action through the person (3.5, 3.27). -/
  Impels : Guna → Person → Act → Time → Prop
  /-- Thinks "I am the doer" (3.27). -/
  ThinksDoer : Person → Time → Prop
  /-- Knows the facts about the gunas and actions (3.28). -/
  KnowsGunas : Person → Time → Prop
  /-- Holds back the organs of action (3.4, 3.6). Unlike `Withdrawn` (2.58), this leaves the
  mind free to roam. -/
  OrgansRestrained : Person → Time → Prop
  Hypocrite : Person → Time → Prop
  Excels : Person → Time → Prop
  EatsRemnants : Person → Time → Prop
  CooksForSelf : Person → Time → Prop
  /-- Follows the wheel set in motion (3.16). -/
  FollowsWheel : Person → Time → Prop
  LivesInVain : Person → Time → Prop
  /-- A person whose conduct others follow (3.21). -/
  Superior : Person → Prop
  /-- Finds fault with the teaching and does not follow it (3.32). -/
  FaultFinder : Person → Time → Prop
  /-- Is attached to the act itself (*saṅga*: 3.28–29, 14.7, 18.9–10, 18.23). Distinct from seeking its result
  (`SeeksResult`); 18.9 names the two side by side. -/
  ClingsToAct : Person → Act → Time → Prop
  /-- Knowledge is veiled (3.39–40). -/
  KnowledgeCovered : Person → Time → Prop
  /-- Understands the Self as superior to the intellect (3.43). -/
  KnowsSelfBeyondIntellect : Person → Time → Prop
  /-- Living on alms, which Arjuna prefers to fighting in 2.5. -/
  alms : Act
  /-- `ArisesFrom x y`: `x` has `y` as its source (3.14–15). -/
  ArisesFrom : Link → Link → Prop
  /-- `HigherThan x y`: `x` is immediately ranked above `y` (3.42). -/
  HigherThan : Faculty → Faculty → Prop

export ActionVocab (Obligatory NeedsToDo ForSacrifice ForGod Impels ThinksDoer KnowsGunas OrgansRestrained
  Hypocrite Excels EatsRemnants CooksForSelf FollowsWheel LivesInVain Superior FaultFinder ClingsToAct
  KnowledgeCovered KnowsSelfBeyondIntellect alms ArisesFrom HigherThan)

variable [World] [GunaVocab] [ActionVocab]

/-- *asakta*, "unattached" (3.7, 3.19, 3.25): attached neither to objects, nor to the results of
one's work, nor to the work itself. The first two are chapter 2 notions (2.57, 2.47). The third is said by 3.25, which sets
the *asakta* against those "attached to work" (*saktāḥ karmaṇi*), and by 3.28–29 and 6.4. -/
structure Unattached (p : Person) (t : Time) : Prop where
  objects : ∀ o, ¬ AttachedTo p o t
  results : ∀ a, ¬ SeeksResult p a t
  acts : ∀ a, ¬ ClingsToAct p a t

/-- 3.30: dedicate all actions to Me, mind intent on the Self, free from the fever of the soul,
from expectations and from egoism. "And engage in battle" is not part of the definition; it
is derived in `bg_3_30_fights`. -/
structure Teaching (p : Person) (t : Time) : Prop where
  dedicated : ∀ a, Performs p a t → ForGod p a t
  intent_on_self : SteadfastInSelf p t
  no_fever : ¬ Perturbed p t
  no_expectation : ∀ a, ¬ SeeksResult p a t
  no_egoism : ¬ MeAndMine p t

/-! ## Textual premises -/

class Textual : Prop where
  -- Action is unavoidable
  /-- 3.4: one does not attain freedom from action by abstaining from action. -/
  bg_3_4 : ¬ ∀ p t, OrgansRestrained p t → ¬ BoundByAction p t
  /-- 3.5: no one remains even for a moment without doing work. -/
  bg_3_5 : ∀ p t, ∃ a, Performs p a t
  /-- 3.5: all are made to work by the gunas. 3.27: actions are done in every way by them. -/
  bg_3_5_gunas : ∀ p a t, Performs p a t → ∃ g, Impels g p a t
  /-- 3.6: one who holds back the organs of action while dwelling on objects has a deluded mind
  and is called a hypocrite. -/
  bg_3_6 : ∀ p o t, OrgansRestrained p t → DwellsOn p o t → Hypocrite p t ∧ Deluded p t
  /-- 3.7: one who engages in karma-yoga, controlled and unattached, excels. -/
  bg_3_7 : ∀ p t, SensesControlled p t → KarmaYoga p t → Unattached p t → Excels p t
  /-- 3.8, 3.19: "You should perform your obligatory duties." Addressed to Arjuna. -/
  bg_3_8 : ∀ a t, Obligatory arjuna a → Occasion arjuna a t → Ought arjuna a t
  -- Sacrifice and the wheel
  /-- 3.9: one is bound by actions other than those done for sacrifice (*yajña*). The English of the data has "for
  God", and an earlier version followed it. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_3_9 : ∀ p a t, Performs p a t → ¬ ForSacrifice p a t → BoundByAction p t
  /-- 3.13: those who partake of the remnants of sacrifice are freed from *all* sins (*sarva-kilbiṣaiḥ*).
  The Sanskrit calls them "the good" (*santaḥ*). That is read as describing those who eat the remnants, not as a further condition.

  An earlier version said only that they incur none. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_3_13_remnants : ∀ p t, EatsRemnants p t → FreeOfSin p t
  /-- 3.13: those who cook for themselves incur sin. -/
  bg_3_13_selfish : ∀ p t, CooksForSelf p t → IncursSin p t
  /-- 3.14: creatures arise from food. -/
  bg_3_14_food : ArisesFrom .creatures .food
  /-- 3.14: food from rain. -/
  bg_3_14_rain : ArisesFrom .food .rain
  /-- 3.14: rain from sacrifice. -/
  bg_3_14_sacrifice : ArisesFrom .rain .sacrifice
  /-- 3.14: sacrifice from action. -/
  bg_3_14_action : ArisesFrom .sacrifice .action
  /-- 3.15: action from *brahma*. The English of the data has "the Vedas"; the Sanskrit word is kept, and what it
  means here (the Vedas, the creator, Nature) is left open. It is not the supreme, immutable Brahman of 8.3, since it
  arises from the Immutable.

  **Accepted by the project author.** -/
  bg_3_15_brahma : ArisesFrom .action .brahma
  /-- 3.15: that *brahma* from the Immutable. -/
  bg_3_15_immutable : ArisesFrom .brahma .immutable
  /-- 3.16: one who does not follow the wheel lives in vain, sinfully, indulging the senses.

  **Interpretive restriction.** We exempt the person content in the Self, because 3.17 goes on
  "*But* that man who … is content only in the Self—for him there is no duty".
  **Accepted by the project author.** -/
  bg_3_16 : ∀ p t, ¬ FollowsWheel p t → ¬ ContentInSelf p t →
    LivesInVain p t ∧ IncursSin p t ∧ DelightsInEnjoyment p t
  -- The person content in the Self, and the good of the world
  /-- 3.17: for one content in the Self there is no duty to perform. -/
  bg_3_17 : ∀ p t, ContentInSelf p t → ∀ a, ¬ NeedsToDo p a t
  /-- 3.18: such a one has nothing to gain by acting or not acting. Read with chapter 2's
  notion of seeking a result. -/
  bg_3_18 : ∀ p t, ContentInSelf p t → ∀ a, ¬ SeeksResult p a t
  /-- 3.19: performing one's duty without attachment, one attains the highest, then or later.
  "The highest" and the "Absolute" of 2.59 are the same word, *param*, so `SeenSupreme` is
  reused. -/
  bg_3_19 : ∀ p a t, Obligatory p a → Performs p a t → Unattached p t →
    ∃ t', t ≼ t' ∧ SeenSupreme p t'
  /-- 3.21: what a superior person does, another does too. -/
  bg_3_21 : ∀ p a t, Superior p → Performs p a t → ∃ q t', q ≠ p ∧ t ≼ t' ∧ Performs q a t'
  /-- 3.22: "there is no duty for Me to fulfill." -/
  bg_3_22_no_duty : ∀ a t, ¬ NeedsToDo krishna a t
  /-- 3.22: "nothing remains … to be achieved." -/
  bg_3_22_nothing_sought : ∀ a t, ¬ SeeksResult krishna a t
  /-- 3.25 (with 3.20): the enlightened should act, unattached, to keep people from going
  astray. That is, they still ought to do their obligatory work. -/
  bg_3_25 : ∀ p a t, Enlightened p t → Obligatory p a → Occasion p a t → Ought p a t
  -- The gunas as the doers
  /-- 3.27: it is one deluded by egoism who thinks "I am the doer". -/
  bg_3_27 : ∀ p t, ThinksDoer p t → Deluded p t
  /-- 3.28: the knower of the gunas and actions does not become attached. -/
  bg_3_28 : ∀ p t, KnowsGunas p t → Unattached p t
  /-- 3.29: the deluded become attached to the *activities* of the gunas (*sajjante guṇa-karmasu*; two translators
  have "to the gunas and actions"). The verse has "deluded *by the gunas* of Nature". This is read of all delusion, since by 7.13 the
  gunas delude the whole world.

  An earlier version said that they seek results, which is a different attachment. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_3_29 : ∀ p t, Deluded p t → ∃ a, ClingsToAct p a t
  /-- 3.31: those who *constantly* (*nityam*) follow this teaching are freed from their actions. "Constantly" is read as: from
  that time on.

  The English of the data omits the word, and an earlier version asked for only one moment. Corrected at the project author's
  decision. -/
  bg_3_31 : ∀ p t, (∀ t', t ≼ t' → Teaching p t') → ¬ BoundByAction p t
  /-- 3.32: the fault-finders who do not follow it are deluded and gone to ruin. -/
  bg_3_32 : ∀ p t, FaultFinder p t → Deluded p t ∧ Ruined p t
  /-- 3.35: one's own duty, though defective, is better than another's. -/
  bg_3_35 : ∀ p a a', Svadharma p a → ¬ Svadharma p a' → BetterFor p a a'
  -- Desire, the enemy
  /-- 3.37, answering 3.36 ("what compels this man to commit sin?"): desire. We place the
  desire at the time of the sin. -/
  bg_3_37_sin : ∀ p t, IncursSin p t → ∃ o, Desires p o t
  /-- 3.37: desire is born of the quality of rajas. Read as: where there is desire, rajas
  predominates. -/
  bg_3_37_rajas : ∀ p o t, Desires p o t → GunaVocab.Predominates p .rajas t
  /-- 3.39: knowledge is covered by desire. -/
  bg_3_39 : ∀ p o t, Desires p o t → KnowledgeCovered p t
  /-- 3.40: veiling knowledge, it deludes the embodied being. -/
  bg_3_40 : ∀ p t, KnowledgeCovered p t → Deluded p t
  /-- 3.42: the organs are superior to the body. -/
  bg_3_42_organs : HigherThan .organs .body
  /-- 3.42: the mind to the organs. -/
  bg_3_42_mind : HigherThan .mind .organs
  /-- 3.42: the intellect to the mind. -/
  bg_3_42_intellect : HigherThan .intellect .mind
  /-- 3.42: "He" to the intellect. 3.43 names the Self, so "He" is the Self. -/
  bg_3_42_self : HigherThan .self .intellect
  /-- 3.43: knowing the Self as beyond the intellect and steadying oneself, *slay* the enemy, desire. The Sanskrit is a command
  (*jahi*). Read as: in this way desire can be ended, and for one who has come so far it does end, then or later.

  The English of the data has "the enemy … vanishes", and an earlier version said that desire is gone at once. Corrected at the
  project author's decision. -/
  bg_3_43 : ∀ p t, KnowsSelfBeyondIntellect p t → SteadfastInSelf p t → ∃ t', t ≼ t' ∧ ∀ o, ¬ Desires p o t'

/-! ## Interpretive bridges -/

class Interp : Prop where
  /-- 3.8 speaks of *obligatory* duty (*niyata*), 2.31 and 3.35 of one's *own* duty
  (*svadharma*). To apply 3.8 to the battle, one's own duty must be obligatory.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 18 (18.48, one should not give up one's own duty)
  interp_bg_3_own_duty_obligatory : ∀ p a, Svadharma p a → Obligatory p a
  /-- To hold 3.35 against Arjuna's wish in 2.5 to live on alms, living on alms must not be a
  kshatriya's own duty. Chapter 3 leaves this unsaid.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 18 (18.43, the natural duties of kshatriyas)
  interp_bg_3_alms_not_kshatriya : ∀ p, OfVarna p .kshatriya → ¬ Svadharma p alms
  /-- 3.37 traces desire to rajas. To conclude that sattva is free of it (cf. 2.45,
  "ever-poised in the quality of sattva"), the two must not predominate together.

  **Accepted by the project author.** -/
  -- forward-ref: possibly discharged in Ch 14 (14.10, sattva increases by subduing rajas)
  interp_bg_3_sattva_excludes_rajas : ∀ p t, GunaVocab.Predominates p .sattva t → ¬ GunaVocab.Predominates p .rajas t
  /-- Whoever is attached to an act is bound by action. No verse says it in these words, but three lean on it: by 14.7 rajas binds
  "*through* attachment to action"; 3.9 names the bondage of action and at once adds "act *free from attachment*"; and in 9.9
  actions do not bind Krishna, who is "unattached to those actions". The last says that the unattached are not bound, and not
  the converse, which is what is supposed here. Needed since 3.29 speaks of this attachment, and not of seeking
  results, to conclude that the deluded, and with them whoever desires or sins, are bound.

  It is a real assumption: `Model.clinging_bridge_is_independent` proves that it does not follow from the other premises, not
  even for the deluded alone. Without it, `Ch06.sin_binds_in_duty` still shows that whoever desires or sins while doing an
  obligatory duty is bound.

  **Accepted by the project author.** -/
  interp_bg_3_clinging_binds : ∀ p a t, ClingsToAct p a t → BoundByAction p t

open Ch02.Textual Ch02.Interp Textual Interp

/-! ## Block 1: action is unavoidable (3.3–3.9) -/

/-- 3.4–5: nobody is ever actionless. So "abstaining from action" can only mean holding back
the organs, not doing nothing. -/
theorem nobody_is_actionless [Textual] : ¬ ∃ p t, ∀ a, ¬ Performs p a t :=
  fun ⟨p, t, h⟩ => let ⟨a, ha⟩ := bg_3_5 p t; h a ha

/-- 3.5 with 3.9: since everyone acts, whoever is free from the bondage of action is free
*through* actions done for sacrifice. Inaction is not a route. -/
theorem freedom_is_through_action [Textual] (p : Person) (t : Time) (f : ¬ BoundByAction p t) :
    (∃ a, Performs p a t) ∧ ∀ a, Performs p a t → ForSacrifice p a t :=
  ⟨bg_3_5 p t, fun a h => Classical.byContradiction fun n => f (bg_3_9 p a t h n)⟩

/-- 3.9 with 2.39: everything a karma-yogi does is done for sacrifice. The premises never say this
directly. Uses `Ch02.bg_2_39`. Bridge: `interp_action_bondage_is_rebirth`. -/
theorem karma_yogi_dedicates [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (k : KarmaYoga p t) (a : Act) (h : Performs p a t) : ForSacrifice p a t :=
  (freedom_is_through_action p t (bg_2_39 p t k)).2 a h

/-- 3.6 with 2.62–63 and 2.72: the hypocrite is headed for ruin and is not established in
Brahman. Uses `Ch02.bg_2_63` and `bg_2_72_undeluded`. -/
theorem hypocrite_falls [Ch02.Textual] [Textual] (p : Person) (o : Obj) (t : Time)
    (r : OrgansRestrained p t) (d : DwellsOn p o t) :
    Hypocrite p t ∧ ¬ InBrahman p t ∧ ∃ t', t ≼ t' ∧ Ruined p t' :=
  have ⟨h, dl⟩ := bg_3_6 p o t r d
  ⟨h, fun b => bg_2_72_undeluded p t b t (Sorts.le_refl t) dl, bg_2_63 p o t d⟩

omit [GunaVocab] in
/-- 3.7 with 2.57: the karma-yogi without attachment *is* the person of steady wisdom. This
joins 2.47–51 to 2.55–72 with no bridge. -/
theorem karma_yogi_is_steady [Ch02.Textual] (p : Person) (t : Time) (k : KarmaYoga p t)
    (u : Unattached p t) : Steady p t :=
  bg_2_57 p t u.objects (k.even _)

/-- 3.8 for the battle: Arjuna ought to fight. A second route to `Ch02.bg_2_37_therefore_fight`
that does not need chapter 2's is-to-ought bridge `interp_ought`, since 3.8 supplies the
"should". Bridges: `interp_arjuna_kshatriya`, `interp_bg_3_own_duty_obligatory`. -/
theorem bg_3_8_fight [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] (t : Time)
    (o : Occasion arjuna battle t) : Ought arjuna battle t :=
  bg_3_8 _ t (interp_bg_3_own_duty_obligatory _ _ bg_2_31.1) o

/-! ## Block 2: sacrifice and the wheel (3.10–3.16) -/

/-- "Has as its source, directly or through other links." -/
inductive UltimatelyFrom : Link → Link → Prop
  | direct {x y} : ArisesFrom x y → UltimatelyFrom x y
  | step {x y z} : ArisesFrom x y → UltimatelyFrom y z → UltimatelyFrom x z

/-- 3.14–15: creatures arise ultimately from the Immutable, by way of action. -/
theorem bg_3_15 [Textual] :
    UltimatelyFrom .creatures .action ∧ UltimatelyFrom .creatures .immutable :=
  ⟨.step bg_3_14_food (.step bg_3_14_rain (.step bg_3_14_sacrifice (.direct bg_3_14_action))),
   .step bg_3_14_food (.step bg_3_14_rain (.step bg_3_14_sacrifice (.step bg_3_14_action
     (.step bg_3_15_brahma (.direct bg_3_15_immutable)))))⟩

/-- 3.13 and 3.16 with 2.50: one who has yoga does not cook for self alone, and follows the
wheel unless content in the Self. Uses `bg_2_50`. -/
theorem yoga_keeps_the_wheel [Ch02.Textual] [Textual] (p : Person) (t : Time) (y : Yoga p t) :
    ¬ CooksForSelf p t ∧ (¬ ContentInSelf p t → FollowsWheel p t) :=
  have s := (bg_2_50 p t y).2.incurs_none
  ⟨fun c => s (bg_3_13_selfish p t c),
   fun n => Classical.byContradiction fun w => s (bg_3_16 p t w n).2.1⟩

/-- 3.16 with 2.44: one who neither follows the wheel nor is content in the Self delights in enjoyment, and if also
carried away by the speech of 2.42–43, lacks one-pointed conviction. Uses `bg_2_44`. -/
theorem off_the_wheel_not_one_pointed [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (w : ¬ FollowsWheel p t) (n : ¬ ContentInSelf p t) (c : CarriedAway p t) : ¬ OnePointed p t :=
  bg_2_44 p t (bg_3_16 p t w n).2.2 c

/-! ## Block 3: acting with nothing left to gain (3.17–3.26) -/

/-- 3.18 with 2.51: the person of steady wisdom is wise and released. Chapter 2 alone
does not yield this; 3.18 supplies that they seek no result.
Uses `Ch02.steady_has_yoga`, `bg_2_51` and `bg_2_51_wise`.
Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`. -/
theorem steady_is_released [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (s : Steady p t) : Enlightened p t ∧ Released p t :=
  have y := (steady_has_yoga p t s).1
  have n := bg_3_18 p t (interp_2_55_marks p t s).2
  ⟨bg_2_51_wise p t y n, bg_2_51 p t y n⟩

/-- 3.17 with 3.25: the steady have no duty left for their own sake, and still ought to do
their obligatory work. This is the chapter's answer to Arjuna's question in 3.1.
Bridges: `interp_2_55_marks`, `interp_disciplined_is_yoga`. -/
theorem steady_still_acts [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (a : Act)
    (t : Time) (s : Steady p t) (ob : Obligatory p a) (oc : Occasion p a t) :
    ¬ NeedsToDo p a t ∧ Ought p a t :=
  ⟨bg_3_17 p t (interp_2_55_marks p t s).2 a, bg_3_25 p a t (steady_is_released p t s).1 ob oc⟩

omit [GunaVocab] in
/-- Why `NeedsToDo` is not `Ought`. Suppose 3.17's "no duty" meant that there is nothing one
ought to do. Then Arjuna could never do as told on an occasion of battle: with yoga and
without attachment he would be steady, hence content in the Self, hence not obliged to fight,
although 2.37 says he ought to. Uses `bg_2_57` and `Ch02.bg_2_37_therefore_fight`.
Bridges: `interp_2_55_marks`, `interp_ought`, `interp_arjuna_kshatriya`. -/
theorem no_need_is_not_no_ought [Ch02.Textual] [Ch02.Interp]
    (misreading : ∀ p t, ContentInSelf p t → ∀ a, ¬ Ought p a t) :
    ¬ ∃ t, Occasion arjuna battle t ∧ KarmaYoga arjuna t ∧ Unattached arjuna t := by
  rintro ⟨t, oc, k, u⟩
  exact misreading _ t (interp_2_55_marks _ t (karma_yogi_is_steady _ t k u)).2 _
    (bg_2_37_therefore_fight t oc)

/-- 3.19 with 2.59: duty done without attachment leads to realization of the Absolute, where
even the taste for objects is gone. Uses `bg_2_59_vision`. -/
theorem bg_3_19_taste_ends [Ch02.Textual] [Textual] (p : Person) (a : Act) (t : Time)
    (ob : Obligatory p a) (h : Performs p a t) (u : Unattached p t) :
    ∃ t', t ≼ t' ∧ SeenSupreme p t' ∧ ∀ o, ¬ Taste p o t' :=
  let ⟨t', l, s⟩ := bg_3_19 p a t ob h u
  ⟨t', l, s, bg_2_59_vision p t' s⟩

/-- 3.22: Krishna has no duty and seeks nothing, yet continues in action. "Continues in action"
follows from 3.5. -/
theorem bg_3_22 [Textual] (t : Time) :
    (∀ a, ¬ NeedsToDo krishna a t ∧ ¬ SeeksResult krishna a t) ∧ ∃ a, Performs krishna a t :=
  ⟨fun a => ⟨bg_3_22_no_duty a t, bg_3_22_nothing_sought a t⟩, bg_3_5 _ t⟩

/-! ## Block 4: the gunas act (3.27–3.35) -/

/-- 3.27 with 2.72: one established in Brahman never again thinks "I am the doer". Uses
`bg_2_72_undeluded`. -/
theorem brahman_ends_doership [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (b : InBrahman p t) (t' : Time) (l : t ≼ t') : ¬ ThinksDoer p t' :=
  fun d => bg_2_72_undeluded p t b t' l (bg_3_27 p t' d)

/-- 3.27, 3.29: whoever thinks "I am the doer" is attached to some act, and so is bound by action.
Bridge: `interp_bg_3_clinging_binds`. -/
theorem doership_binds [Textual] [Interp] (p : Person) (t : Time) (d : ThinksDoer p t) :
    (∃ a, ClingsToAct p a t) ∧ BoundByAction p t :=
  have ⟨a, h⟩ := bg_3_29 p t (bg_3_27 p t d)
  ⟨⟨a, h⟩, interp_bg_3_clinging_binds p a t h⟩

/-- 3.28–29 with 3.27: the knower of the gunas is not deluded and does not think "I am the
doer". -/
theorem bg_3_28_not_doer [Textual] (p : Person) (t : Time) (k : KnowsGunas p t) :
    ¬ Deluded p t ∧ ¬ ThinksDoer p t :=
  have nd : ¬ Deluded p t := fun d => let ⟨a, h⟩ := bg_3_29 p t d; (bg_3_28 p t k).acts a h
  ⟨nd, fun d => nd (bg_3_27 p t d)⟩

omit [GunaVocab] in
/-- 3.30, "engage in battle": when the battle is before him, an Arjuna who follows the rest of
3.30 does fight. Uses `bg_2_53` and `Ch02.arjuna_in_yoga_fights`. -/
theorem bg_3_30_fights [Ch02.Textual] (t : Time) (oc : Occasion arjuna battle t)
    (h : Teaching arjuna t) : Performs arjuna battle t :=
  arjuna_in_yoga_fights t oc (bg_2_53 t h.intent_on_self)

/-- 3.35 with 2.31: for Arjuna, fighting is better than anything not his own duty.
Bridge: `interp_arjuna_kshatriya`. -/
theorem bg_3_35_battle [Ch02.Textual] [Ch02.Interp] [Textual] (a : Act)
    (n : ¬ Svadharma arjuna a) : BetterFor arjuna battle a :=
  bg_3_35 _ _ _ bg_2_31.1 n

/-- 3.35 answers 2.5: fighting is better for Arjuna than living on alms.
Bridges: `interp_arjuna_kshatriya`, `interp_bg_3_alms_not_kshatriya`. -/
theorem battle_better_than_alms [Ch02.Textual] [Ch02.Interp] [Textual] [Interp] :
    BetterFor arjuna battle alms :=
  bg_3_35_battle _ (interp_bg_3_alms_not_kshatriya _ interp_arjuna_kshatriya)

/-! ## Block 5: desire, the enemy (3.36–3.43) -/

/-- 3.37 read backward: without desire there is no sin. -/
theorem no_desire_no_sin [Textual] (p : Person) (t : Time) (n : ∀ o, ¬ Desires p o t) :
    ¬ IncursSin p t :=
  fun s => let ⟨o, d⟩ := bg_3_37_sin p t s; n o d

/-- 3.37–40 with 2.70: whoever sins is under rajas, veiled in knowledge, deluded and without
peace. Uses `bg_2_70`. -/
theorem anatomy_of_sin [Ch02.Textual] [Textual] (p : Person) (t : Time) (s : IncursSin p t) :
    GunaVocab.Predominates p .rajas t ∧ KnowledgeCovered p t ∧ Deluded p t ∧ ¬ Peaceful p t :=
  have ⟨o, d⟩ := bg_3_37_sin p t s
  have c := bg_3_39 p o t d
  ⟨bg_3_37_rajas p o t d, c, bg_3_40 p t c, bg_2_70 p o t d⟩

/-- 3.37 with 2.33: if Arjuna refused the battle, some desire would be present in the refusal.
This does not say that compassion is absent. Uses `bg_2_33_sin`. -/
theorem refusal_is_desire [Ch02.Textual] [Textual] (t : Time) (oc : Occasion arjuna battle t)
    (n : ¬ Performs arjuna battle t) : ∃ o, Desires arjuna o t :=
  bg_3_37_sin _ t (bg_2_33_sin t oc n)

/-- 3.37 with 2.45: where sattva predominates there is neither desire nor sin.
Bridge: `interp_bg_3_sattva_excludes_rajas`. -/
theorem sattva_is_sinless [Textual] [Interp] (p : Person) (t : Time)
    (s : GunaVocab.Predominates p .sattva t) : (∀ o, ¬ Desires p o t) ∧ ¬ IncursSin p t :=
  have n : ∀ o, ¬ Desires p o t :=
    fun o d => interp_bg_3_sattva_excludes_rajas p t s (bg_3_37_rajas p o t d)
  ⟨n, no_desire_no_sin p t n⟩

/-- 3.41, "first controlling the organs, renounce this one": control of the senses does remove
desire, and sin with it. Uses `bg_2_61`. Bridge: `interp_2_55_marks`. -/
theorem bg_3_41 [Ch02.Textual] [Ch02.Interp] [Textual] (p : Person) (t : Time)
    (c : SensesControlled p t) : (∀ o, ¬ Desires p o t) ∧ ¬ IncursSin p t :=
  have n := (interp_2_55_marks p t (bg_2_61 p t c)).1
  ⟨n, no_desire_no_sin p t n⟩

/-- Ranked above, directly or through intermediate ranks. -/
inductive Above : Faculty → Faculty → Prop
  | direct {x y} : HigherThan x y → Above x y
  | step {x y z} : HigherThan x y → Above y z → Above x z

/-- 3.42: the Self is above every other faculty. -/
theorem bg_3_42 [Textual] (f : Faculty) (n : f ≠ .self) : Above .self f := by
  have i : Above .self .intellect := .direct bg_3_42_self
  have m : Above .self .mind := .step bg_3_42_self (.direct bg_3_42_intellect)
  have o : Above .self .organs :=
    .step bg_3_42_self (.step bg_3_42_intellect (.direct bg_3_42_mind))
  have b : Above .self .body :=
    .step bg_3_42_self (.step bg_3_42_intellect (.step bg_3_42_mind (.direct bg_3_42_organs)))
  cases f
  · exact b
  · exact o
  · exact m
  · exact i
  · exact absurd rfl n

/-- 3.43 with 3.37 and 2.55: for one who knows the Self beyond the intellect and is established
in it, a time comes when desire and sin are gone; if then content in the Self, they are steady.
Uses `bg_2_55`. -/
theorem bg_3_43_victory [Ch02.Textual] [Textual] (p : Person) (t : Time)
    (k : KnowsSelfBeyondIntellect p t) (s : SteadfastInSelf p t) :
    ∃ t', t ≼ t' ∧ (∀ o, ¬ Desires p o t') ∧ ¬ IncursSin p t' ∧ (ContentInSelf p t' → Steady p t') :=
  let ⟨t', l, n⟩ := bg_3_43 p t k s
  ⟨t', l, n, no_desire_no_sin p t' n, bg_2_55 p t' n⟩

/-! ## Verses recorded as data -/

/-- 3.3: the two kinds of steadfastness, and for whom each was taught. -/
def bg_3_3_paths : List (String × String) :=
  [("Yoga of Knowledge", "the men of realization"), ("Yoga of Action", "the yogis")]

/-- Verses kept as data. -/
def recorded : List RecordedVerse := [
  ⟨3, 1, .arjuna, "If wisdom is superior, why urge him to this horrible action?"⟩,
  ⟨3, 2, .arjuna, "Finds the teaching seemingly conflicting; asks for one certain path."⟩,
  ⟨3, 3, .krishna, "Two kinds of steadfastness were taught: by knowledge and by action."⟩,
  ⟨3, 10, .krishna, "Prajapati created beings together with sacrifice, to prosper by it."⟩,
  ⟨3, 11, .krishna, "Gods and humans nourish one another through sacrifice."⟩,
  ⟨3, 12, .krishna, "Whoever enjoys the gods' gifts without offering in return is a thief."⟩,
  ⟨3, 20, .krishna, "Janaka and others attained perfection by action; act for the world's sake."⟩,
  ⟨3, 23, .krishna, "Were he ever not to act, people would follow his example."⟩,
  ⟨3, 24, .krishna, "Were he not to act, the worlds would be ruined."⟩,
  ⟨3, 26, .krishna, "The enlightened should not unsettle the ignorant, but set an example."⟩,
  ⟨3, 33, .krishna, "Even the wise act by their own nature; what can restraint do?"⟩,
  ⟨3, 34, .krishna, "Attraction and repulsion attend all objects; do not be swayed by them."⟩,
  ⟨3, 36, .arjuna, "What compels a person to sin even against their will?"⟩,
  ⟨3, 38, .krishna, "As smoke veils fire, dirt a mirror and the womb a fetus, so is this veiled."⟩]

end Gita.Ch03
