import Gita.Core

/-!
# Chapter 2: Sāṅkhya Yoga

* `Textual` holds the premises stated in verses. Fields are named `bg_2_<verse>`.
* `Interp` holds bridge premises the text does not state. Fields are named `interp_…`, and
  each says why it is needed.
* A theorem whose signature has only `[Textual]` cannot depend on a bridge. One that also has
  `[Interp]` uses at least one, and its docstring names it.
* `recorded` lists the verses kept as data.

Verses were read from `data/gita.json`. Docstrings paraphrase them.

**Tense.** Where a verse says "when A, then B" or "A becomes B", both sides are placed at the
same time, except in 2.62–63, where "from A arises B" is read as "B at that time or later".
The outcome of the battle in 2.37 may likewise come later than the fighting.
-/

namespace Gita.Ch02

open Gita

variable [World]

/-! ## Definitions taken from definitional verses -/

/-- 2.48: "Equanimity is called Yoga." The verse names success and failure. We extend it to
every pair of opposites, following 2.38 and 2.45 ("free from the pairs of duality"). -/
def Yoga (p : Person) (t : Time) : Prop := ∀ d, EvenIn p d t

/-- 2.47–48: what is enjoined on the one who acts in yoga. -/
structure KarmaYoga (p : Person) (t : Time) : Prop where
  even : Yoga p t
  no_result_seeking : ∀ a, ¬ SeeksResult p a t
  no_inaction : ¬ InclinedToInaction p t

/-- 2.71: all desires rejected, free from hankering, without "me" and "mine", without pride. -/
structure Relinquished (p : Person) (t : Time) : Prop where
  no_desire : ∀ o, ¬ Desires p o t
  no_longing : ¬ Longs p t
  no_mine : ¬ MeAndMine p t
  no_pride : ¬ Proud p t

/-! ## Textual premises -/

class Textual : Prop where
  -- The Self and the body
  /-- 2.12: Krishna, Arjuna and these rulers never were not, and never shall cease to be. -/
  bg_2_12 : ∀ p, p = krishna ∨ p = arjuna ∨ Ruler p → Eternal (.atman (selfOf p))
  /-- 2.14: contacts of organs with objects produce cold and heat, happiness and sorrow. -/
  bg_2_14_produce : ∀ f, ∃ c, Produces c f
  /-- 2.14: they begin, end and are transient. -/
  bg_2_14_transient : ∀ c, Transient (.contact c)
  /-- 2.15: whom these do not torment, the same in sorrow and happiness, is fit for
  immortality. -/
  bg_2_15 : ∀ p t, (∀ c, ¬ Tormented p c t) → EvenIn p .happinessSorrow t →
    FitForImmortality p t
  /-- 2.16: there is no being of the unreal. -/
  bg_2_16_unreal : ∀ e, ¬ Real e → ∀ t, ¬ HasBeing e t
  /-- 2.16: the real has no non-existence. -/
  bg_2_16_real : ∀ e, Real e → ∀ t, HasBeing e t
  /-- 2.17: that by which all this is pervaded is indestructible; none can destroy it. -/
  bg_2_17 : ∀ a, Omnipresent a → Indestructible (.atman a)
  /-- 2.19: this One does not kill. (That It is not killed is proved, `bg_2_19`.) -/
  bg_2_19_not_killer : ∀ a x t, ¬ Destroys (.atman a) x t
  /-- 2.22 (with 2.13 and 2.27, "the rebirth of the dead is certain"): rejecting a worn-out body, the
  embodied one takes up another, new one.

  **Interpretive restriction.** The verse has no exception for the released. We add
  `¬ Released p t`, because without it the verse contradicts 2.51; see
  `unrestricted_rebirth_contradicts_release`.

  **When it applies.** "Worn-out" and "the dead" are read as life's end, `AtLifesEnd`. An earlier
  version applied to anyone unreleased at *any* moment of a life, and so ruled out being freed
  within that life; see `rebirth_from_any_moment_excludes_freedom_in_this_life`. Corrected at the
  project author's decision. -/
  bg_2_22 : ∀ p b t, AtLifesEnd p t → Wears p b t → ¬ Released p t →
    ∃ t' b', t ≼ t' ∧ ¬ Wears p b t' ∧ Wears p b' t' ∧ ¬ Wears p b' t
  /-- 2.23: weapons, fire, water and air do not affect It. -/
  bg_2_23 : ∀ i a, ¬ Affects i (.atman a)
  /-- 2.24: It is omnipresent. -/
  bg_2_24_omnipresent : ∀ a, Omnipresent a
  /-- 2.25: It is unmanifest. -/
  bg_2_25_unmanifest : ∀ a t, ¬ ManifestAt (.atman a) t
  /-- 2.27: the death of anyone born is certain. "Anyone born" is read as the body. -/
  bg_2_27_death : ∀ b t, ManifestAt (.body b) t → ∃ t', t ≼ t' ∧ ¬ ManifestAt (.body b) t'
  /-- 2.27: one should not grieve over the inevitable. -/
  bg_2_27_grief : ∀ e, BoundToPerish e → ¬ Grievable e
  /-- 2.28: beings are unmanifest, then manifest, then unmanifest. "Beings" (*bhūtāni*) is
  read as bodies, since 2.25 calls the Self always unmanifest. -/
  bg_2_28 : ∀ b, Transient (.body b)
  -- One's own duty
  /-- 2.31: a righteous battle is a kshatriya's own duty. -/
  bg_2_31_duty : ∀ p a, OfVarna p .kshatriya → RighteousBattle a → Svadharma p a
  /-- 2.31: nothing is better for a kshatriya than a righteous battle. -/
  bg_2_31_best : ∀ p a, OfVarna p .kshatriya → RighteousBattle a → ∀ a', ¬ BetterFor p a' a
  /-- 2.33: "this righteous battle". -/
  bg_2_33_righteous : RighteousBattle battle
  /-- 2.33: not fighting it, Arjuna will incur sin. -/
  bg_2_33_sin : ∀ t, Occasion arjuna battle t → ¬ Performs arjuna battle t → IncursSin arjuna t
  /-- 2.33–34: and he will lose his fame. -/
  bg_2_34 : ∀ t, Occasion arjuna battle t → ¬ Performs arjuna battle t → Infamous arjuna t
  /-- 2.37: if he fights and is killed, then or later, he attains heaven. -/
  bg_2_37_slain : ∀ t t', Performs arjuna battle t → t ≼ t' → SlainIn arjuna battle t' →
    AttainsHeaven arjuna
  /-- 2.37: if he fights and wins, then or later, he enjoys the earth. -/
  bg_2_37_wins : ∀ t t', Performs arjuna battle t → t ≼ t' → WinsIn arjuna battle t' →
    EnjoysEarth arjuna
  /-- 2.38: fighting with equanimity toward happiness and sorrow, gain and loss, conquest and
  defeat, he incurs no sin. -/
  bg_2_38 : ∀ t, Performs arjuna battle t → EvenIn arjuna .happinessSorrow t →
    EvenIn arjuna .gainLoss t → EvenIn arjuna .conquestDefeat t → ¬ IncursSin arjuna t
  -- Action without attachment to results
  /-- 2.42–43: those engrossed in rites aim at enjoyment and affluence. -/
  bg_2_43_enjoyment : ∀ p t, Ritualist p t → DelightsInEnjoyment p t
  /-- 2.42–43: their minds are full of desires. -/
  bg_2_43_desire : ∀ p t, Ritualist p t → ∃ o, Desires p o t
  /-- 2.44: one-pointed conviction is not established in those who delight in enjoyment *and* whose minds are carried
  away by that speech.

  An earlier version left out the second condition. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_2_44 : ∀ p t, DelightsInEnjoyment p t → CarriedAway p t → ¬ OnePointed p t
  /-- 2.47: "Your right is only to act." -/
  bg_2_47_action : HasRight arjuna .action
  /-- 2.47: "not to the results." -/
  bg_2_47_result : ¬ HasRight arjuna .result
  /-- 2.49: those who thirst for rewards are pitiable. -/
  bg_2_49 : ∀ p a t, SeeksResult p a t → Pitiable p t
  /-- 2.50: one possessed of wisdom casts off (*jahāti*) both virtue and vice. "Possessed of wisdom"
  (*buddhi-yukta*) is read as possessing the Yoga of 2.48. One such moment is enough as this is written; the verse does
  not say how long. "Here" (*iha*) is not encoded.

  To cast off is to be rid of what one has. An earlier version said only that no more is added. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_2_50 : ∀ p t, Yoga p t → FreeOfVirtue p t ∧ FreeOfSin p t
  /-- 2.51: "the wise" (*manīṣiṇaḥ*) is read as the verse's name for those who are endowed with wisdom and give up the fruits.
  It describes them, at that same time. The English of the data has them "becoming" wise by giving up the fruits; the
  Sanskrit and the other six translators do not. Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_2_51_wise : ∀ p t, Yoga p t → (∀ a, ¬ SeeksResult p a t) → Enlightened p t
  /-- 2.51: endowed with wisdom and giving up the fruits of action, they are freed from the bondage of birth. One
  such moment is enough as this is written; the verse does not say how long. That they "reach the state beyond evils" (*padam anāmayam*)
  is not encoded.

  **Accepted by the project author.** -/
  bg_2_51 : ∀ p t, Yoga p t → (∀ a, ¬ SeeksResult p a t) → Released p t
  /-- 2.51: what "freed from the bondage of birth" means: no new body from then on. -/
  bg_2_51_unborn : ∀ p t, Released p t → ∀ t' b, t ≼ t' → Wears p b t' → Wears p b t
  /-- 2.52: when Arjuna's mind passes beyond delusion he will acquire dispassion. -/
  bg_2_52 : ∀ t, ¬ Deluded arjuna t → Dispassionate arjuna t
  /-- 2.53: when his mind is steadfast in the Self he will attain Yoga. -/
  bg_2_53 : ∀ t, SteadfastInSelf arjuna t → Yoga arjuna t
  -- The person of steady wisdom
  /-- 2.55: renouncing all desires and satisfied in the Self alone, one is called steady. -/
  bg_2_55 : ∀ p t, (∀ o, ¬ Desires p o t) → ContentInSelf p t → Steady p t
  /-- 2.56: unperturbed in sorrow, free from longing, beyond attachment, fear and anger. -/
  bg_2_56 : ∀ p t, ¬ Perturbed p t → ¬ Longs p t → (∀ o, ¬ AttachedTo p o t) →
    ¬ Fearful p t → ¬ Angry p t → Steady p t
  /-- 2.57: without attachment to anything, neither welcoming the good nor rejecting the bad. -/
  bg_2_57 : ∀ p t, (∀ o, ¬ AttachedTo p o t) → EvenIn p .goodBad t → Steady p t
  /-- 2.58: senses fully withdrawn, as a tortoise withdraws its limbs. -/
  bg_2_58 : ∀ p t, Withdrawn p t → Steady p t
  /-- 2.59: from the abstinent, objects recede, except for the taste. -/
  bg_2_59_taste : ∀ p t, Abstinent p t → ¬ SeenSupreme p t → ∃ o, Taste p o t
  /-- 2.59: even the taste falls away on realization of the Absolute. -/
  bg_2_59_vision : ∀ p t, SeenSupreme p t → ∀ o, ¬ Taste p o t
  /-- 2.61: the wisdom of one whose senses are under control is steadfast. -/
  bg_2_61 : ∀ p t, SensesControlled p t → Steady p t
  /-- 2.62: from dwelling on objects arises attachment. -/
  bg_2_62_attachment : ∀ p o t, DwellsOn p o t → ∃ t', t ≼ t' ∧ AttachedTo p o t'
  /-- 2.62: from attachment, hankering. -/
  bg_2_62_desire : ∀ p o t, AttachedTo p o t → ∃ t', t ≼ t' ∧ Desires p o t'
  /-- 2.62: from hankering, anger. -/
  bg_2_62_anger : ∀ p o t, Desires p o t → ∃ t', t ≼ t' ∧ Angry p t'
  /-- 2.63: from anger, delusion. -/
  bg_2_63_delusion : ∀ p t, Angry p t → ∃ t', t ≼ t' ∧ Deluded p t'
  /-- 2.63: from delusion, failure of memory. -/
  bg_2_63_memory : ∀ p t, Deluded p t → ∃ t', t ≼ t' ∧ MemoryFailed p t'
  /-- 2.63: from failure of memory, loss of understanding. -/
  bg_2_63_understanding : ∀ p t, MemoryFailed p t → ∃ t', t ≼ t' ∧ UnderstandingLost p t'
  /-- 2.63: from loss of understanding, one perishes. -/
  bg_2_63_ruin : ∀ p t, UnderstandingLost p t → ∃ t', t ≼ t' ∧ Ruined p t'
  /-- 2.64: with organs controlled and free from attraction and repulsion, one attains
  serenity. -/
  bg_2_64 : ∀ p t, SensesControlled p t → FreeOfLikesDislikes p t → Serene p t
  /-- 2.65: in serenity all sorrows are eradicated. -/
  bg_2_65_sorrow : ∀ p t, Serene p t → ¬ Sorrowful p t
  /-- 2.65: the wisdom of the serene *soon* (*āśu*) becomes established. Read as: then or later.

  An earlier version dropped "soon" and said "at once". Corrected at the project author's
  decision, after the comparison with the seven translators.

  **Accepted by the project author.** -/
  bg_2_65_steady : ∀ p t, Serene p t → ∃ t', t ≼ t' ∧ Steady p t'
  /-- 2.66: for the unsteady there is no wisdom. -/
  bg_2_66_wisdom : ∀ p t, ¬ Disciplined p t → ¬ Steady p t
  /-- 2.66: nor meditation. -/
  bg_2_66_meditation : ∀ p t, ¬ Disciplined p t → ¬ Meditative p t
  /-- 2.66: for the unmeditative there is no peace. -/
  bg_2_66_peace : ∀ p t, ¬ Meditative p t → ¬ Peaceful p t
  /-- 2.66: without peace, how can there be happiness? Read as: there is none. -/
  bg_2_66_happiness : ∀ p t, ¬ Peaceful p t → ¬ Happy p t
  /-- 2.67: the mind that follows the wandering senses carries wisdom away. -/
  bg_2_67 : ∀ p t, FollowsSenses p t → ¬ Steady p t
  /-- 2.70: one desirous of objects does not attain peace. -/
  bg_2_70 : ∀ p o t, Desires p o t → ¬ Peaceful p t
  /-- 2.71: whoever has relinquished desire, longing, "mine" and pride attains peace. -/
  bg_2_71 : ∀ p t, Relinquished p t → Peaceful p t
  /-- 2.72: this is the state of being established in Brahman. "This" is read as 2.71's
  condition. -/
  bg_2_72_state : ∀ p t, Relinquished p t → InBrahman p t
  /-- 2.72: having attained it, one does not become deluded. -/
  bg_2_72_undeluded : ∀ p t, InBrahman p t → ∀ t', t ≼ t' → ¬ Deluded p t'
  /-- 2.72: established in it even at life's end, one attains identification with Brahman. -/
  bg_2_72_end : ∀ p t, InBrahman p t → AtLifesEnd p t → OneWithBrahman p t

/-! ## Interpretive bridges -/

class Interp : Prop where
  /-- 2.12 speaks only of those present. 2.20 and 2.30 speak of the Self in everyone. This
  carries the claim over, and in the weakest form that suffices: every Self has being at
  *some* time. 2.16 does the rest. -/
  interp_2_12_generalizes :
    (∀ p, p = krishna ∨ p = arjuna ∨ Ruler p → Eternal (.atman (selfOf p))) →
      ∀ a, ∃ t, HasBeing (.atman a) t
  /-- 2.25 and 2.30 say "therefore you ought not to grieve" without saying why permanence
  excludes grief. The missing premise: only what can cease to be is a fit object of grief. -/
  interp_grief_needs_loss : ∀ e, Grievable e → CeasesToBe e
  /-- 2.11 passes from "not to be grieved for" to "the learned do not grieve". The missing
  premise: the learned grieve only for what merits it. -/
  interp_learned_grieve_rightly : ∀ p e t, Learned p → Grieves p e t → Grievable e
  /-- 2.31 applies the kshatriya's duty to Arjuna without saying that he is one. -/
  interp_arjuna_kshatriya : OfVarna arjuna .kshatriya
  /-- 2.37 is a dilemma with two horns, killed or victorious. It needs them to be exhaustive:
  once he fights, the battle ends for him, then or later, in one or the other.

  **Why surviving a defeat is left out** (project author's reading): Arjuna is the strongest
  warrior on his side, so while he lives the war is not over. It can end only with his death
  or his victory. This draws on the epic's setting and is not stated in chapter 2. It also
  takes for granted that he does not retreat or surrender. -/
  interp_battle_two_outcomes : ∀ t, Performs arjuna battle t →
    ∃ t', t ≼ t' ∧ (SlainIn arjuna battle t' ∨ WinsIn arjuna battle t')
  /-- 2.37–38 conclude "therefore fight" from facts about sin and duty. This is the step from
  "is" to "ought": when an act is one's own duty, when omitting it on any occasion is sinful,
  and when doing it in yoga never is, one ought to do it when the occasion arises.

  **Accepted by the project author.** -/
  interp_ought : ∀ p a, Svadharma p a →
    (∀ t, Occasion p a t → ¬ Performs p a t → IncursSin p t) →
    (∀ t, Occasion p a t → Performs p a t → Yoga p t → ¬ IncursSin p t) →
    ∀ t, Occasion p a t → Ought p a t
  /-- 2.47 says "your". This reads it as addressed to everyone. -/
  interp_2_47_universal : ∀ c, (HasRight arjuna c ↔ ∀ p, HasRight p c) ∧
    (¬ HasRight arjuna c ↔ ∀ p, ¬ HasRight p c)
  /-- 2.39 promises release from the bondage of *action*, 2.51 from the bondage of *birth*.
  This links them: whoever is bound by action is not yet released from birth. -/
  interp_action_bondage_is_rebirth : ∀ p t, BoundByAction p t → ¬ Released p t
  /-- 2.55 says when one *is called* steady (sufficient). Arjuna had asked in 2.54 for a
  description, so we also read its marks as holding of everyone who is steady (necessary).

  **Decided by the project author:** no one has steady wisdom while any desire remains. A
  consequence is that controlling the senses in the sense of 2.61 already excludes desire. -/
  interp_2_55_marks : ∀ p t, Steady p t → (∀ o, ¬ Desires p o t) ∧ ContentInSelf p t
  /-- 2.59 has a "taste" outlast abstinence, while 2.55 has all desires renounced. To connect
  them, the lingering taste is counted as a desire.

  **Chosen to fit `interp_2_55_marks`:** if no desire at all remains in the steady, a taste for
  objects should not remain either. The alternative, *rasa* as something subtler than *kāma*,
  would let the steady keep a taste, and `bg_2_59` would no longer follow. -/
  interp_taste_is_desire : ∀ p o t, Taste p o t → Desires p o t
  /-- 2.66's "unsteady" is *ayukta*, "without yoga". This identifies being *yukta* with having
  the Yoga that 2.48 defines. -/
  interp_disciplined_is_yoga : ∀ p t, Disciplined p t → Yoga p t
  /-- 2.72 ends in identification with Brahman, 2.51 in freedom from birth. This makes the
  first include the second. -/
  interp_nirvana_releases : ∀ p t, OneWithBrahman p t → Released p t

open Textual Interp

/-! ## Block 1: the Self and the body (2.11–2.30) -/

section
variable [Textual]

/-- From 2.16 alone: whatever has being at one time has it at every time. -/
theorem being_is_constant {e : Entity} {t : Time} (h : HasBeing e t) : Eternal e := by
  by_cases r : Real e
  · exact bg_2_16_real e r
  · exact absurd h (bg_2_16_unreal e r t)

/-- From 2.16 alone: nothing comes to be. -/
theorem nothing_comes_to_be (e : Entity) : ¬ ComesToBe e := by
  rintro ⟨t, t', _, h, h'⟩
  exact h (being_is_constant h' t)

/-- From 2.16 alone: nothing ceases to be. -/
theorem nothing_ceases_to_be (e : Entity) : ¬ CeasesToBe e := by
  rintro ⟨t, t', _, h, h'⟩
  exact h' (being_is_constant h t')

/-- 2.14 and 2.16 cannot use one notion of existence. If appearing were the same as having
being, 2.16 would make whatever appears permanent, while 2.14 speaks of contacts that begin
and end. This is why `ManifestAt` and `HasBeing` are separate. -/
theorem being_is_not_manifestation : ¬ ∀ e t, ManifestAt e t ↔ HasBeing e t := by
  intro same
  obtain ⟨c, _⟩ := bg_2_14_produce .happiness
  obtain ⟨t₁, t₂, _, _, _, n₁, m₂, _⟩ := bg_2_14_transient c
  exact n₁ ((same _ _).2 (being_is_constant ((same _ _).1 m₂) t₁))

/-- 2.14: every one of these feelings comes from something transient. -/
theorem bg_2_14 (f : Feeling) : ∃ c, Produces c f ∧ Transient (.contact c) :=
  let ⟨c, h⟩ := bg_2_14_produce f
  ⟨c, h, bg_2_14_transient c⟩

/-- 2.18, 2.30: the embodied Self is indestructible (from 2.17 and 2.24). -/
theorem bg_2_18_self (a : Atman) : Indestructible (.atman a) :=
  bg_2_17 a (bg_2_24_omnipresent a)

/-- 2.18: these bodies have an end (from 2.28). -/
theorem bg_2_18_bodies (b : Body) :
    ∃ t t', t ≼ t' ∧ ManifestAt (.body b) t ∧ ¬ ManifestAt (.body b) t' :=
  let ⟨_, t₂, t₃, _, h, _, m, n⟩ := bg_2_28 b
  ⟨t₂, t₃, h, m, n⟩

/-- 2.19: this One neither kills nor is It killed. -/
theorem bg_2_19 (a : Atman) (x : Entity) (t : Time) :
    ¬ Destroys (.atman a) x t ∧ ¬ Destroys x (.atman a) t :=
  ⟨bg_2_19_not_killer a x t, (bg_2_18_self a).2 x t⟩

/-- 2.20: It is not killed when the body is killed. The premise is not needed for the proof;
it is kept because the verse states it. -/
theorem bg_2_20_not_killed (p : Person) (b : Body) (t : Time) (_ : Wears p b t)
    (_ : ∃ x, Destroys x (.body b) t) : ¬ ∃ x, Destroys x (.atman (selfOf p)) t :=
  fun ⟨x, h⟩ => (bg_2_19 _ x t).2 h

/-- 2.21: "how can that person kill, or cause to be killed, whom?" "That person" is read as
their Self: it kills no one, and no one, by any agent, has their Self killed. The verse says
this of the one who knows; the facts hold regardless of who knows them. -/
theorem bg_2_21 (p : Person) :
    (¬ ∃ y t, Destroys (.atman (selfOf p)) y t) ∧
      ¬ ∃ (x : Entity) (q : Person) (t : Time), Destroys x (.atman (selfOf q)) t :=
  ⟨fun ⟨y, t, h⟩ => (bg_2_19 _ y t).1 h, fun ⟨x, _, t, h⟩ => (bg_2_19 _ x t).2 h⟩

/-- 2.26: *even if* this One is thought of as constantly dying, It should not be grieved for.
The proof uses only 2.27 and not the fact that 2.25 refutes the supposition. -/
theorem bg_2_26 (a : Atman) (supposed : BoundToPerish (.atman a)) : ¬ Grievable (.atman a) :=
  bg_2_27_grief _ supposed

/-- 2.27–28: bodies are not to be grieved for, because their end is inevitable. -/
theorem bg_2_28_no_grief (b : Body) : ¬ Grievable (.body b) := by
  obtain ⟨_, t, _, _, _, _, m, _⟩ := bg_2_28 b
  exact bg_2_27_grief _ ⟨⟨t, m⟩, bg_2_27_death b⟩

/-- 2.30: the Self in anyone's body can never be killed. -/
theorem bg_2_30_not_killed (p : Person) (x : Entity) (t : Time) :
    ¬ Destroys x (.atman (selfOf p)) t :=
  (bg_2_19 _ x t).2

/-- If 2.22 is read without exception, nobody can be released while still embodied. As 2.50
says wisdom does its work "here", we restrict 2.22 instead. -/
theorem unrestricted_rebirth_contradicts_release
    (unrestricted : ∀ p b t, Wears p b t →
      ∃ t' b', t ≼ t' ∧ ¬ Wears p b t' ∧ Wears p b' t' ∧ ¬ Wears p b' t) :
    ¬ ∃ p b t, Wears p b t ∧ Released p t := by
  rintro ⟨p, b, t, w, r⟩
  obtain ⟨t', b', le, _, w', n⟩ := unrestricted p b t w
  exact n (bg_2_51_unborn p t r t' b' le w')

/-- Why 2.22 speaks of life's end. Suppose instead that whoever is unreleased at *any* moment gets
another body. Then, if time is linear, someone unreleased is never freed within the same life: a new
birth comes first. The text does not say so, and 4.36 and 5.23 suggest otherwise. Uses
`bg_2_51_unborn`. -/
theorem rebirth_from_any_moment_excludes_freedom_in_this_life
    (any_moment : ∀ p b t, Wears p b t → ¬ Released p t →
      ∃ t' b', t ≼ t' ∧ ¬ Wears p b t' ∧ Wears p b' t' ∧ ¬ Wears p b' t)
    (linear : ∀ a b : Time, a ≼ b ∨ b ≼ a) (p : Person) (b : Body) (t u : Time)
    (w : Wears p b t) (n : ¬ Released p t) (l : t ≼ u) (r : Released p u) :
    ∃ v b', t ≼ v ∧ v ≼ u ∧ Wears p b' v ∧ ¬ Wears p b' t := by
  obtain ⟨t', b', l', _, w', n'⟩ := any_moment p b t w n
  rcases linear t' u with h | h
  · exact ⟨t', b', l', h, w', n'⟩
  · exact ⟨u, b', l, Sorts.le_refl u, bg_2_51_unborn p u r t' b' h w', n'⟩

variable [Interp]

/-- 2.20, 2.24: the Self is eternal. Bridge: `interp_2_12_generalizes`. -/
theorem bg_2_20_eternal (a : Atman) : Eternal (.atman a) :=
  let ⟨_, h⟩ := interp_2_12_generalizes bg_2_12 a
  being_is_constant h

/-- 2.16: hence the Self is real. Bridge: `interp_2_12_generalizes`. -/
theorem self_is_real (a : Atman) : Real (.atman a) := by
  obtain ⟨t, h⟩ := interp_2_12_generalizes bg_2_12 a
  exact Classical.byContradiction fun n => bg_2_16_unreal _ n t h

/-- 2.20: never born, never dying, eternal. Bridge: `interp_2_12_generalizes`. -/
theorem bg_2_20 (a : Atman) :
    ¬ ComesToBe (.atman a) ∧ ¬ CeasesToBe (.atman a) ∧ Eternal (.atman a) :=
  ⟨nothing_comes_to_be _, nothing_ceases_to_be _, bg_2_20_eternal a⟩

/-- 2.13: at life's end the embodied one, unless released, passes to another body, and the Self has being on both sides of
the change. The verse's comparison with boyhood, youth and old age is an illustration and is
not encoded. Bridge: `interp_2_12_generalizes`. -/
theorem bg_2_13 (p : Person) (b : Body) (t : Time) (e : AtLifesEnd p t) (w : Wears p b t)
    (r : ¬ Released p t) :
    ∃ t' b', t ≼ t' ∧ b' ≠ b ∧ Wears p b' t' ∧
      HasBeing (.atman (selfOf p)) t ∧ HasBeing (.atman (selfOf p)) t' := by
  obtain ⟨t', b', le, _, w', n⟩ := bg_2_22 p b t e w r
  exact ⟨t', b', le, fun e => n (e ▸ w), w', bg_2_20_eternal _ t, bg_2_20_eternal _ t'⟩

/-- 2.16 and the grief bridge together imply more than the text says: *nothing whatever* is a
fit object of grief. Bridge: `interp_grief_needs_loss`. -/
theorem nothing_is_grievable (e : Entity) : ¬ Grievable e :=
  fun g => nothing_ceases_to_be e (interp_grief_needs_loss e g)

/-- 2.25, 2.30: therefore you ought not to grieve for the Self. Argued from
indestructibility. Bridge: `interp_grief_needs_loss`. -/
theorem bg_2_30 (p : Person) : ¬ Grievable (.atman (selfOf p)) :=
  fun g => (bg_2_18_self (selfOf p)).1 (interp_grief_needs_loss _ g)

/-- 2.11: the learned grieve neither for anyone's Self nor for any body, departed or not.
Krishna's opening thesis is thus proved from the argument that follows it.
Bridges: `interp_grief_needs_loss`, `interp_learned_grieve_rightly`. -/
theorem bg_2_11 (p : Person) (l : Learned p) (t : Time) :
    (∀ q, ¬ Grieves p (.atman (selfOf q)) t) ∧ ∀ b, ¬ Grieves p (.body b) t :=
  ⟨fun q g => bg_2_30 q (interp_learned_grieve_rightly _ _ _ l g),
   fun b g => bg_2_28_no_grief b (interp_learned_grieve_rightly _ _ _ l g)⟩

end

/-! ## Block 2: one's own duty (2.31–2.38) -/

section
variable [Textual]

/-- 2.38: fighting in Yoga, Arjuna incurs no sin. -/
theorem bg_2_38_yoga (t : Time) (f : Performs arjuna battle t) (y : Yoga arjuna t) :
    ¬ IncursSin arjuna t :=
  bg_2_38 t f (y _) (y _) (y _)

/-- 2.33 with 2.50: an Arjuna possessed of yoga does fight. Refusing would be sin, and the one
with yoga incurs none. So yoga is not a way out of the battle. The text does not draw this
conclusion explicitly. -/
theorem arjuna_in_yoga_fights (t : Time) (o : Occasion arjuna battle t) (y : Yoga arjuna t) :
    Performs arjuna battle t :=
  Classical.byContradiction fun n => (bg_2_50 _ t y).2.incurs_none (bg_2_33_sin t o n)

variable [Interp]

/-- 2.31: this battle is Arjuna's own duty, and nothing is better for him.
Bridge: `interp_arjuna_kshatriya`. -/
theorem bg_2_31 : Svadharma arjuna battle ∧ ∀ a, ¬ BetterFor arjuna a battle :=
  ⟨bg_2_31_duty _ _ interp_arjuna_kshatriya bg_2_33_righteous,
   bg_2_31_best _ _ interp_arjuna_kshatriya bg_2_33_righteous⟩

/-- 2.37: if he fights, he gains heaven or the earth in the end. Bridge: `interp_battle_two_outcomes`. -/
theorem bg_2_37 (t : Time) (f : Performs arjuna battle t) :
    AttainsHeaven arjuna ∨ EnjoysEarth arjuna :=
  let ⟨t', l, h⟩ := interp_battle_two_outcomes t f
  h.imp (bg_2_37_slain t t' f l) (bg_2_37_wins t t' f l)

/-- 2.18, 2.37, 2.38: "therefore fight". Bridges: `interp_ought`, `interp_arjuna_kshatriya`. -/
theorem bg_2_37_therefore_fight (t : Time) (o : Occasion arjuna battle t) :
    Ought arjuna battle t :=
  interp_ought _ _ bg_2_31.1 bg_2_33_sin (fun t _ f y => bg_2_38_yoga t f y) t o

end

/-! ## Block 3: action without attachment to results (2.39–2.53) -/

section
variable [Textual]

/-- 2.42–44: those engrossed in rites, and carried away by that speech, lack one-pointed conviction. -/
theorem bg_2_44_ritualist (p : Person) (t : Time) (r : Ritualist p t) (c : CarriedAway p t) : ¬ OnePointed p t :=
  bg_2_44 p t (bg_2_43_enjoyment p t r) c

/-- 2.51 for the discipline of 2.47–48: the karma-yogi is wise and released, and has cast off
both virtue and sin. -/
theorem bg_2_51_karma_yoga (p : Person) (t : Time) (k : KarmaYoga p t) :
    Enlightened p t ∧ Released p t ∧ FreeOfVirtue p t ∧ FreeOfSin p t :=
  ⟨bg_2_51_wise p t k.even k.no_result_seeking, bg_2_51 p t k.even k.no_result_seeking, bg_2_50 p t k.even⟩

/-- 2.53 with 2.50: Arjuna steadfast in the Self is beyond virtue and vice. -/
theorem bg_2_53_beyond_sin (t : Time) (s : SteadfastInSelf arjuna t) :
    FreeOfVirtue arjuna t ∧ FreeOfSin arjuna t :=
  bg_2_50 _ t (bg_2_53 t s)

variable [Interp]

/-- 2.39: with this wisdom one gets rid of the bondage of action.
Bridge: `interp_action_bondage_is_rebirth`. -/
theorem bg_2_39 (p : Person) (t : Time) (k : KarmaYoga p t) : ¬ BoundByAction p t :=
  fun b => interp_action_bondage_is_rebirth p t b (bg_2_51_karma_yoga p t k).2.1

/-- 2.47 for everyone. Bridge: `interp_2_47_universal`. -/
theorem bg_2_47 (p : Person) : HasRight p .action ∧ ¬ HasRight p .result :=
  ⟨(interp_2_47_universal .action).1.1 bg_2_47_action p,
   (interp_2_47_universal .result).2.1 bg_2_47_result p⟩

end

/-! ## Block 4: the person of steady wisdom (2.54–2.72) -/

section
variable [Textual]

/-- 2.68 ("therefore"): wisdom is established when the senses are withdrawn, and the mind then
does not trail them (from 2.58 and 2.67). -/
theorem bg_2_68 (p : Person) (t : Time) (w : Withdrawn p t) :
    Steady p t ∧ ¬ FollowsSenses p t :=
  ⟨bg_2_58 p t w, fun f => bg_2_67 p t f (bg_2_58 p t w)⟩

/-- 2.62–63 from anger onward. -/
theorem anger_ruins (p : Person) (t : Time) (h : Angry p t) : ∃ t', t ≼ t' ∧ Ruined p t' := by
  obtain ⟨t₁, l₁, h⟩ := bg_2_63_delusion p t h
  obtain ⟨t₂, l₂, h⟩ := bg_2_63_memory p t₁ h
  obtain ⟨t₃, l₃, h⟩ := bg_2_63_understanding p t₂ h
  obtain ⟨t₄, l₄, h⟩ := bg_2_63_ruin p t₃ h
  exact ⟨t₄, Sorts.le_trans l₁ (Sorts.le_trans l₂ (Sorts.le_trans l₃ l₄)), h⟩

/-- 2.62 as far as anger. -/
theorem dwelling_angers (p : Person) (o : Obj) (t : Time) (h : DwellsOn p o t) :
    ∃ t', t ≼ t' ∧ Angry p t' := by
  obtain ⟨t₁, l₁, h⟩ := bg_2_62_attachment p o t h
  obtain ⟨t₂, l₂, h⟩ := bg_2_62_desire p o t₁ h
  obtain ⟨t₃, l₃, h⟩ := bg_2_62_anger p o t₂ h
  exact ⟨t₃, Sorts.le_trans l₁ (Sorts.le_trans l₂ l₃), h⟩

/-- 2.62–63, the whole chain: one who dwells on objects eventually perishes. -/
theorem bg_2_63 (p : Person) (o : Obj) (t : Time) (h : DwellsOn p o t) :
    ∃ t', t ≼ t' ∧ Ruined p t' := by
  obtain ⟨t₁, l₁, h⟩ := dwelling_angers p o t h
  obtain ⟨t₂, l₂, h⟩ := anger_ruins p t₁ h
  exact ⟨t₂, Sorts.le_trans l₁ l₂, h⟩

/-- 2.64–65: self-control without attraction or repulsion ends sorrow and steadies wisdom. By 2.65 alone the wisdom
becomes steady soon; that it is so at once is 2.61, since the senses are controlled. -/
theorem bg_2_65 (p : Person) (t : Time) (c : SensesControlled p t)
    (f : FreeOfLikesDislikes p t) : Serene p t ∧ ¬ Sorrowful p t ∧ Steady p t :=
  have s := bg_2_64 p t c f
  ⟨s, bg_2_65_sorrow p t s, bg_2_61 p t c⟩

/-- 2.66 read backward: the happy are peaceful, meditative and disciplined. -/
theorem bg_2_66 (p : Person) (t : Time) (h : Happy p t) :
    Peaceful p t ∧ Meditative p t ∧ Disciplined p t := by
  have pe := Classical.byContradiction fun n => bg_2_66_happiness p t n h
  have me := Classical.byContradiction fun n => bg_2_66_peace p t n pe
  exact ⟨pe, me, Classical.byContradiction fun n => bg_2_66_meditation p t n me⟩

/-- 2.70: the peaceful, and so the happy, desire no object. -/
theorem bg_2_70_happy (p : Person) (t : Time) (h : Happy p t) (o : Obj) : ¬ Desires p o t :=
  fun d => bg_2_70 p o t d (bg_2_66 p t h).1

/-- 2.72 with 2.62–63: one established in Brahman never again grows angry, desires, becomes
attached or dwells on objects, since each would lead to delusion. -/
theorem bg_2_72_no_relapse (p : Person) (t : Time) (b : InBrahman p t) (t' : Time)
    (l : t ≼ t') :
    ¬ Angry p t' ∧ ∀ o, ¬ Desires p o t' ∧ ¬ AttachedTo p o t' ∧ ¬ DwellsOn p o t' := by
  have noAnger : ∀ s, t ≼ s → ¬ Angry p s := fun s ls h =>
    let ⟨u, lu, d⟩ := bg_2_63_delusion p s h
    bg_2_72_undeluded p t b u (Sorts.le_trans ls lu) d
  have noDesire : ∀ o s, t ≼ s → ¬ Desires p o s := fun o s ls h =>
    let ⟨u, lu, a⟩ := bg_2_62_anger p o s h
    noAnger u (Sorts.le_trans ls lu) a
  refine ⟨noAnger t' l, fun o => ⟨noDesire o t' l, fun h => ?_, fun h => ?_⟩⟩
  · obtain ⟨u, lu, d⟩ := bg_2_62_desire p o t' h
    exact noDesire o u (Sorts.le_trans l lu) d
  · obtain ⟨u, lu, a⟩ := dwelling_angers p o t' h
    exact noAnger u (Sorts.le_trans l lu) a

/-- 2.71–72: having relinquished, one is at peace, established in Brahman, and at life's end
identified with Brahman. -/
theorem bg_2_72 (p : Person) (t : Time) (r : Relinquished p t) :
    Peaceful p t ∧ InBrahman p t ∧ (AtLifesEnd p t → OneWithBrahman p t) :=
  have b := bg_2_72_state p t r
  ⟨bg_2_71 p t r, b, bg_2_72_end p t b⟩

variable [Interp]

/-- 2.62 against 2.55: dwelling on objects eventually costs one steady wisdom.
Bridge: `interp_2_55_marks`. -/
theorem dwelling_unsteadies (p : Person) (o : Obj) (t : Time) (h : DwellsOn p o t) :
    ∃ t', t ≼ t' ∧ ¬ Steady p t' := by
  obtain ⟨t₁, l₁, h⟩ := bg_2_62_attachment p o t h
  obtain ⟨t₂, l₂, h⟩ := bg_2_62_desire p o t₁ h
  exact ⟨t₂, Sorts.le_trans l₁ l₂, fun s => (interp_2_55_marks p t₂ s).1 o h⟩

/-- 2.43 against 2.55: those engrossed in rites are not steady. Bridge: `interp_2_55_marks`. -/
theorem ritualist_not_steady (p : Person) (t : Time) (r : Ritualist p t) : ¬ Steady p t :=
  let ⟨o, d⟩ := bg_2_43_desire p t r
  fun s => (interp_2_55_marks p t s).1 o d

/-- 2.58–59: for the abstinent, full withdrawal of the senses presupposes realization of the
Absolute. Otherwise a taste remains (2.59), which the steady do not have (2.55, 2.58). So
"abstinent" and "withdrawn" cannot mean the same.
Bridges: `interp_2_55_marks`, `interp_taste_is_desire`. -/
theorem bg_2_59 (p : Person) (t : Time) (a : Abstinent p t) (w : Withdrawn p t) :
    SeenSupreme p t :=
  Classical.byContradiction fun n =>
    let ⟨o, h⟩ := bg_2_59_taste p t a n
    (interp_2_55_marks p t (bg_2_58 p t w)).1 o (interp_taste_is_desire p o t h)

/-- 2.66 with 2.48 and 2.50: the steady have Yoga, and so are beyond virtue and vice. This
joins blocks 3 and 4. Bridge: `interp_disciplined_is_yoga`. -/
theorem steady_has_yoga (p : Person) (t : Time) (s : Steady p t) :
    Yoga p t ∧ FreeOfVirtue p t ∧ FreeOfSin p t :=
  have y := interp_disciplined_is_yoga p t
    (Classical.byContradiction fun n => bg_2_66_wisdom p t n s)
  ⟨y, bg_2_50 p t y⟩

/-- 2.71 with 2.55: the steady who lack longing, "mine" and pride are at peace.
Bridge: `interp_2_55_marks`. -/
theorem steady_attains_peace (p : Person) (t : Time) (s : Steady p t) (l : ¬ Longs p t)
    (m : ¬ MeAndMine p t) (q : ¬ Proud p t) : Peaceful p t :=
  bg_2_71 p t ⟨(interp_2_55_marks p t s).1, l, m, q⟩

/-- 2.71–72 with 2.51: one who has relinquished at life's end takes no new body.
Bridge: `interp_nirvana_releases`. -/
theorem relinquished_not_reborn (p : Person) (t : Time) (r : Relinquished p t)
    (e : AtLifesEnd p t) (t' : Time) (l : t ≼ t') (b : Body) (w : Wears p b t') :
    Wears p b t :=
  bg_2_51_unborn p t (interp_nirvana_releases p t ((bg_2_72 p t r).2.2 e)) t' b l w

end

/-! ## Verses recorded as data -/

/-- 2.45: the object of the Vedas' ritual portion is the three qualities. -/
def bg_2_45_objects : List Guna := [.sattva, .rajas, .tamas]

/-- Verses kept as data: narrative, simile, exhortation, or claims that no argument encoded
here uses. -/
def recorded : List RecordedVerse := [
  ⟨2, 1, .sanjaya, "Krishna addresses the sorrowing, tearful Arjuna."⟩,
  ⟨2, 2, .krishna, "Asks where this dejection has come from at such a moment."⟩,
  ⟨2, 3, .krishna, "Urges him to cast off weakness and arise."⟩,
  ⟨2, 4, .arjuna, "Asks how he can fight Bhishma and Drona, whom he reveres."⟩,
  ⟨2, 5, .arjuna, "Would rather live on alms than kill his elders."⟩,
  ⟨2, 6, .arjuna, "Does not know whether winning or losing would be better."⟩,
  ⟨2, 7, .arjuna, "Confused about duty, asks for instruction as a disciple."⟩,
  ⟨2, 8, .arjuna, "Sees nothing, not even sovereignty, that would remove his sorrow."⟩,
  ⟨2, 9, .sanjaya, "Arjuna says he will not fight and falls silent."⟩,
  ⟨2, 10, .sanjaya, "Krishna, as if mocking, replies between the two armies."⟩,
  ⟨2, 29, .krishna, "The Self is seen, told and heard of as a wonder, and still not known."⟩,
  ⟨2, 32, .krishna, "Fortunate the kshatriyas to whom such a battle comes unsought."⟩,
  ⟨2, 35, .krishna, "The great warriors will think Arjuna withdrew from fear."⟩,
  ⟨2, 36, .krishna, "His enemies will disparage his strength."⟩,
  ⟨2, 40, .krishna, "No effort is wasted here; even a little saves from great fear."⟩,
  ⟨2, 41, .krishna, "Conviction is single; the thoughts of the irresolute branch endlessly."⟩,
  ⟨2, 45, .krishna, "The Vedas treat the three qualities; be free of the dualities."⟩,
  ⟨2, 46, .krishna, "To the realized, the Vedas are as a well amid a flood."⟩,
  ⟨2, 54, .arjuna, "Asks how the person of steady wisdom speaks, sits and moves."⟩,
  ⟨2, 60, .krishna, "The senses can carry off the mind even of the wise who strive."⟩,
  ⟨2, 69, .krishna, "What is night to all beings is waking to the sage, and conversely."⟩]

end Gita.Ch02
