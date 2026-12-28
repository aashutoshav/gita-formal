import Gita.Ch01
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
import Gita.Ch18

/-!
# Consistency of the premises of chapters 1 to 18

Every premise of `Ch01` to `Ch18`, textual and interpretive, holds in the concrete worlds built
here, so no contradiction follows from them (`Ch18.consistent`).

The world has four persons: Krishna, Arjuna, an unnamed sage, and a stranger who worships other
deities. At any time a person may be *lost*: deluded, seeking results and subject to rebirth,
alternating between a phase of equanimity and a phase of sin. Which quality predominates is a further
choice (`mood`); the lost desire only under rajas, seek the results of ordinary work only in the phase of sin, and rajas always rules them when they sin. Whoever is not lost is
steady, knowing, at peace and released, and stays so. Krishna is never lost; his forms come and go
with the phases. The devoted are those for whom a time of freedom always lies ahead. All are always
at some ordinary work, as 3.5 requires. This is a device for checking consistency, not a claim
about what the Gita means.

**Arjuna is freed in every model here.** From chapter 7 on this is forced: 4.3 calls him a devotee
and by 7.23 devotees attain Krishna (`Ch07.arjuna_will_be_released`). The stranger is never freed,
so the premises do not say that everyone will be.

The construction takes time, the Selves, and who is lost when as parameters, which gives:

* `finite_model`: every sort is finite. Time is two wheels, one after the other: within a wheel each
  moment is "later" than the other. Endless rebirth in finitely many moments requires such a cycle.
* `linear_time_model`: time is the natural numbers, so consistency does not rest on the cycle.
* `one_self_model`, `many_selves_model`: all persons share one Self, or no two do. Hence the
  premises as encoded leave that question open.
* `held_as_self_model`: a man of Knowledge whom Krishna holds to be the Self itself (7.18), although
  no two persons share a Self. So 7.18 as encoded does not settle the question either.
* `obedient_arjuna_model`: Arjuna is lost at first, with past lives as 4.5 says, and is then
  freed. From then on he fights in yoga, unattached and with Knowledge, as he is told to, and
  has at the same time renounced all actions mentally (5.13), taken refuge in Krishna and come to
  know him (7.1). At every later time he both thinks of Krishna and fights (8.7). So the teaching
  can be followed without contradiction.
* `fallen_yogi_model`: in the same world, Arjuna once died fallen from yoga (6.37), was reborn, and is
  now released. So 6.40–45 are not true merely because nobody falls.
* `never_freed_model`: someone worships other deities, and so, by the wrong method, Krishna (9.23), but
  never adores him and is never released.
* `sinner_devotee_model`: Arjuna, standing for anyone, was once of very bad conduct and sinning while he
  worshipped Krishna alone (9.30). Now he is at peace, sinless and released, as 9.31 promises.
* `dark_course_model`: Arjuna, a practicing yogi, once died by the dark course (8.25), was reborn, and
  is now released. So 8.25 is not true merely because nobody goes that way.
* `freed_in_this_life_model`: Arjuna sins, desires and falls from yoga, and is freed later in the same
  body. Before 2.22 and 6.41 were limited to life's end, the premises ruled this out when time is linear.
* `grace_model`: Arjuna, ever devoted and with his mind on Krishna, but still desiring and in ignorance,
  is later given wisdom and the lamp of knowledge, and is released (10.7–11). So 10.11 has some darkness
  to destroy, and knowing Krishna's majesty (10.7) need not bring yoga at once.
* `vision_model`: Arjuna, devoted to Krishna alone, once saw the cosmic form and was afraid, desiring and not
  released. Now he knows Krishna, fights, wins and does not really do anything (11.24, 11.33, 11.54), while
  another warrior falls whether or not he fights (11.32).
* `deliverance_model`: Arjuna once dedicated all his actions to Krishna, his mind absorbed in him (12.6–7), while still
  desiring and not released; now he is delivered. So the path of 12.6–7 is open to one who desires, unlike that of 12.4.
* `dear_warrior_model`: Arjuna has every mark of 12.13–19 at once, hating no one, homeless, every undertaking renounced,
  and he fights, wins and enjoys the earth.
* `seeker_is_very_dear_model`: a faithful devotee who still desires is very dear to Krishna (12.20).
* `off_the_ladder_model`: someone who never takes any step of 12.8–11, and is never released.
* `one_knower_model`, `two_knowers_model`: every body has exactly one knower, and all persons share one Self; or no two persons share a
  Self, and a body has two knowers, its owner's Self and Krishna's. Both fit 13.2–3, so these verses as encoded do not decide the
  question.
* `field_knower_model`: Arjuna once was attached to the qualities, died and was reborn. Now he has all the marks of 13.8–12, knows the
  field and its knower, still experiences a quality without being attached, and fights, while his Self does nothing.
* `hearer_model`: Arjuna once only followed what he had heard, desiring and without Knowledge, and is now immortal (13.26).
* `death_in_each_quality_model`: Arjuna once died under any quality we choose, bound by it and not released, and was reborn; now
  he is beyond the qualities (14.14–15). So one can die in sattva, without desire, and still be born again.
* `beyond_the_qualities_model`: Arjuna has all the marks of 14.22–25 while any quality we choose predominates, tamas and its sign
  delusion included, and he fights.
* `immortality_model`: every premise of chapters 2 to 18 holds except one bridge of chapter 13, and someone immortal is not
  released. So 14.20 does not make that bridge superfluous.
* `prepared_arjuna_model`: Arjuna once strove with unprepared self and died, taking his senses along; now he sees the soul, has understood the teaching,
  has nothing left to do, and fights (15.5–20). Another ought to seek the state of 15.4 and does not.
* `demoniac_later_freed_model`: Arjuna was once demoniac, died, was cast into a demoniac womb, and later turned to Krishna and attained him, while another is demoniac
  at all times and never does (16.19–20). `lost_forever_model`: whoever is ever demoniac never attains him. So the premises leave the question open.
* `divine_warrior_model`: Arjuna shows all the divine qualities of 16.1–3 and does what scripture enjoins, which here is the battle.
* `scripture_silent_model`: scripture enjoins nothing, and yet Arjuna ought to fight. So chapter 16 does not say that scripture enjoins the battle.
* `scripture_question_is_open`: those of 17.1, who cast scripture aside but have faith, can be of sattvic faith without desire and not be perfect, and can also be perfect and released.
* `faith_by_birth_is_open`: everyone's faith can be the same at all times, and it can change. Someone driven by desire can sacrifice to the gods with sattvic faith.
* `sattvic_deed_is_not_release_model`: Arjuna's sacrifice, gift and austerity were sattvic, and he died bound by sattva and was born again.
* `lower_kinds_model`: the rajasic and tamasic kinds, the harsh ascetics of 17.5–6 and deeds without faith all occur. The harsh ascetic is later released.
* `clinging_bridge_is_independent`: a bridge of chapter 3 does not follow from the rest. Everything else holds in a world where Arjuna, deluded and attached to an act in a sattvic moment, is not bound.
* `despondent_then_free_model`: Arjuna holds every step of his argument of chapter 1, sorrows and lays down his bow; later, in the same body, he holds none of it and fights without sin.
* `sincere_refusal_model`: he desires neither victory, nor a kingdom, nor pleasures (1.32), and still desires something, refuses and sins.
* `greedy_warrior_model`: he fights out of greed and sins (1.45), and fights the same battle with equanimity and does not. In neither case is the battle the source of the sin (18.47).
* `family_chain_is_open`: each step about the ruin of the family (1.38–44) can be true, and each can be false.
* `the_whole_way_model`: Arjuna goes from grief, his whole argument, a refusal and sin to 18.73, and fights without sin, in the same life; at that moment he has also taken refuge and given up all *dharmas*, whatever that means (18.66).
* `still_one_or_many`: with seers of the one entity (18.20) and seers of many (18.21), everyone may have one Self, and no two may share one.
* `threefold_lists_model`: the kinds of giving up, action and agent of chapter 18 all occur, and Arjuna is on the way of 18.51–53 while he fights.
* `goal_link_is_an_assumption`: with everything except the bridge of chapter 15, someone at the highest Goal has not attained Krishna yet, and the other way round. So the
  verses as encoded do not prove that the two are one.
* `no_return_alone_is_not_release`: a world where every premise of chapters 2 to 18 holds except the two
  bridges "attaining Krishna releases" and "the highest Goal is release", and where someone in the
  middle of a life has attained both and is not released yet. So 8.16 and 8.21 do not prove those
  bridges.
-/

namespace Gita.Model

inductive Pers | krishna | arjuna | sage | stranger
  deriving DecidableEq, Repr

/-- Acts: the battle, living on alms, ordinary work, and creating the castes. -/
inductive Deed | battle | alms | work | classification
  deriving DecidableEq, Repr

/-- What the construction leaves open. -/
structure Params where
  T : Type
  start : T
  le : T → T → Prop
  le_refl : ∀ t, le t t
  le_trans : ∀ {a b c}, le a b → le b c → le a c
  /-- Which of two alternating phases a moment is in. -/
  phase : T → Bool
  /-- Both phases always lie ahead. -/
  recurs : ∀ t b, ∃ t', le t t' ∧ phase t' = b
  A : Type
  selfOf : Pers → A
  /-- Who is lost, and when. -/
  lost : Pers → T → Prop
  /-- Once freed, always free. -/
  freed_for_good : ∀ {p t t'}, ¬ lost p t → le t t' → ¬ lost p t'
  krishna_never_lost : ∀ t, ¬ lost .krishna t
  /-- Someone other than Krishna is freed (7.3). -/
  someone_free : ∃ p t, p ≠ .krishna ∧ ¬ lost p t
  /-- Who has a body at all. Krishna does not: he takes forms instead. -/
  embodied : Pers → Prop
  arjuna_embodied : embodied .arjuna
  lost_embodied : ∀ {p t}, lost p t → embodied p
  someone_lost : ∃ p t, lost p t ∧ phase t = false
  /-- The lost come to sin again before they are freed. -/
  lost_sins : ∀ {p t}, lost p t → ∃ t', le t t' ∧ lost p t' ∧ phase t' = false
  /-- The body a person has, if embodied. -/
  bodyOf : Pers → T → Bool
  /-- When a lost person is at life's end. -/
  dying : Pers → T → Prop
  lost_reborn : ∀ {p t}, lost p t → dying p t → ∃ t', le t t' ∧ bodyOf p t' ≠ bodyOf p t
  freed_not_reborn : ∀ {p t t'}, ¬ lost p t → le t t' → bodyOf p t' = bodyOf p t
  someone_reborn : ∃ p t, embodied p ∧ ∃ t', le t t' ∧ bodyOf p t' ≠ bodyOf p t
  /-- Which quality predominates in a person (14.10). -/
  mood : Pers → T → Guna
  /-- The lost sin only under rajas (3.37). -/
  mood_sin : ∀ {p t}, lost p t → phase t = false → mood p t = .rajas
  /-- Who has turned to Krishna, and when. Such a person will be freed. -/
  turned : Pers → T → Prop
  turned_destined : ∀ {p t}, turned p t → ∀ t', le t t' → ∃ u, le t' u ∧ ¬ lost p u
  /-- Whoever has not turned to him is lost and under rajas, and in this model is one of the demoniac (7.15, 16.10). -/
  unturned : ∀ {p t}, ¬ turned p t → lost p t ∧ mood p t = .rajas
  /-- Who has attained Krishna, and when. Whoever is free attains him, then or later. -/
  arrived : Pers → T → Prop
  arrives : ∀ {p t}, ¬ lost p t → ∃ t', le t t' ∧ arrived p t'
  arrived_unborn : ∀ {p t t'}, arrived p t → le t t' → bodyOf p t' = bodyOf p t
  /-- Who has reached the highest Goal, and when. The same as `arrived`, by the bridge of chapter 15, except in
  `goal_link_is_an_assumption`. -/
  atGoal : Pers → T → Prop
  reaches : ∀ {p t}, ¬ lost p t → ∃ t', le t t' ∧ atGoal p t'
  atGoal_unborn : ∀ {p t t'}, atGoal p t → le t t' → bodyOf p t' = bodyOf p t
  /-- The moment Krishna speaks, and an earlier one in another phase, when Arjuna had another
  body (4.5). -/
  now : T
  earlier : T
  earlier_le : le earlier now
  earlier_phase : phase earlier ≠ phase now
  earlier_body : bodyOf .arjuna earlier ≠ bodyOf .arjuna now
  /-- However late it gets after the earlier moment, a time when Arjuna is free lies ahead (4.3, 7.23). -/
  arjuna_destined : ∀ t', le earlier t' → ∃ u, le t' u ∧ ¬ lost .arjuna u
  /-- When Arjuna fights although lost and in the phase of sin. Never, except in `greedy_warrior_model`. -/
  eager : T → Prop := fun _ => False
  /-- Who is greedy, and when: the lost, except in `greedy_warrior_model`. -/
  greedy : Pers → T → Prop := lost
  greedy_lost : ∀ {p t}, greedy p t → lost p t := by exact fun h => h
  unturned_greedy : ∀ {p t}, ¬ turned p t → lost p t → greedy p t := by exact fun _ h => h
  /-- Who is unbound although lost: nobody, except in `clinging_bridge_is_independent`. It can only be someone in whom rajas does not
  predominate, and who will be freed. -/
  unbound : Pers → T → Prop := fun _ _ => False
  unbound_calm : ∀ {p t}, unbound p t → mood p t ≠ .rajas := by exact fun h => h.elim
  unbound_hopeful : ∀ {p t}, unbound p t → ∀ t', le t t' → ∃ u, le t' u ∧ ¬ lost p u := by exact fun h => h.elim
  /-- Which of the two objects the lost dwell on and desire: both, except in `sincere_refusal_model`. -/
  wants : Bool → Prop := fun _ => True
  wants_first : wants false := by exact trivial

/-- What two bridges of chapters 4 and 6 need: those who have arrived are free. Only `no_return_alone_is_not_release` uses a world that lacks it. -/
def Params.ArrivedFree (P : Params) : Prop :=
  (∀ {p t}, P.arrived p t → ¬ P.lost p t) ∧ ∀ {p t}, P.atGoal p t → ¬ P.lost p t

/-- What the bridge of chapter 15 needs: the highest Goal is attaining Krishna. Only `goal_link_is_an_assumption` uses worlds that lack it. -/
def Params.OneGoal (P : Params) : Prop := ∀ p t, P.atGoal p t ↔ P.arrived p t

/-- What the worlds used to prove consistency have. -/
def Params.Regular (P : Params) : Prop := P.ArrivedFree ∧ P.OneGoal ∧ ∀ p t, ¬ P.unbound p t

variable (P : Params)

/-- Whoever will not be freed is always under rajas. -/
theorem Params.mood_hopeless {p : Pers} {t : P.T} (h : ¬ (∀ t', P.le t t' → ∃ u, P.le t' u ∧ ¬ P.lost p u)) :
    P.mood p t = .rajas :=
  (P.unturned fun x => h (P.turned_destined x)).2

@[reducible] def sorts : Sorts where
  Time := P.T
  le := P.le
  le_refl := P.le_refl
  le_trans := P.le_trans
  Atman := P.A
  Body := Bool
  Contact := Unit
  Obj := Bool

/-- Case analysis on an entity, with the sorts passed implicitly. -/
@[reducible] def onEntity [Sorts] (self : Atman → Prop) (body : Body → Prop)
    (contact : Contact → Prop) : Entity → Prop
  | .atman a => self a
  | .body b => body b
  | .contact c => contact c

@[reducible] def cosmos : Cosmos where
  toSorts := sorts P
  Real := @onEntity (sorts P) (fun _ => True) (fun _ => False) (fun _ => False)
  HasBeing := fun e _ =>
    @onEntity (sorts P) (fun _ => True) (fun _ => False) (fun _ => False) e
  ManifestAt := fun e t =>
    @onEntity (sorts P) (fun _ => False) (fun _ => P.phase t = true) (fun _ => P.phase t = true) e
  Pervades := fun _ _ => True
  -- bodies destroy bodies, and nothing else destroys or is destroyed
  Destroys := fun x y _ =>
    @onEntity (sorts P) (fun _ => False) (fun _ => True) (fun _ => False) x ∧
    @onEntity (sorts P) (fun _ => False) (fun _ => True) (fun _ => False) y
  Affects := fun _ e =>
    @onEntity (sorts P) (fun _ => False) (fun _ => True) (fun _ => True) e
  Produces := fun _ _ => True
  Grievable := fun _ => False

@[reducible] def agency : Agency where
  toCosmos := cosmos P
  Person := Pers
  selfOf := P.selfOf
  krishna := .krishna
  arjuna := .arjuna
  Ruler := fun _ => True
  OfVarna := fun p v => p = .arjuna ∧ v = .kshatriya
  Wears := fun p b t => P.embodied p ∧ P.bodyOf p t = b
  Released := fun p t => ¬ P.lost p t
  BoundByAction := fun p t => P.lost p t ∧ ¬ P.unbound p t
  Act := Deed
  battle := .battle
  RighteousBattle := fun a => a = .battle
  Svadharma := fun p a => p = .arjuna ∧ a = .battle
  BetterFor := fun p a a' => (p = .arjuna ∧ a = .battle) ∧ a' ≠ .battle
  Occasion := fun p a _ => a = .work ∨ (p = .arjuna ∧ a = .battle)
  Performs := fun p a t =>
    a = .work ∨ (p = .krishna ∧ a = .classification) ∨
      (p = .arjuna ∧ a = .battle ∧ (P.lost p t → P.phase t = true ∨ P.eager t))
  Ought := fun p a _ => a = .work ∨ (p = .arjuna ∧ a = .battle)
  SlainIn := fun p a _ => p = .stranger ∧ a = .battle
  WinsIn := fun p a t => p = .arjuna ∧ a = .battle ∧ (P.lost p t → P.phase t = true ∨ P.eager t)
  AttainsHeaven := fun _ => False
  EnjoysEarth := fun p => p = .arjuna
  IncursSin := fun p t => P.lost p t ∧ P.phase t = false
  BearsSin := fun p t => P.lost p t ∧ P.phase t = false
  AccruesVirtue := fun p t => P.lost p t ∧ P.phase t = false
  BearsVirtue := fun p t => P.lost p t ∧ P.phase t = false
  Infamous := fun p t => P.lost p t ∧ P.phase t = false
  HasRight := fun _ c => c = .action

@[reducible] def world : World where
  toAgency := agency P
  Learned := fun p => ∀ t, ¬ P.lost p t
  Grieves := fun p _ t => P.lost p t
  Tormented := fun p _ t => P.lost p t
  EvenIn := fun p _ t => P.lost p t → P.phase t = true
  FitForImmortality := fun p t => ¬ P.lost p t
  -- the lost seek the results of ordinary work only in the phase of sin, and of any other act always
  SeeksResult := fun p a t => P.lost p t ∧ (a = .work → P.phase t = false)
  InclinedToInaction := fun p t => P.lost p t ∧ P.phase t = false
  Pitiable := fun p t => P.lost p t
  Enlightened := fun p t => ¬ P.lost p t
  OnePointed := fun p t => ¬ P.lost p t
  Ritualist := fun p t => P.lost p t ∧ P.mood p t = .rajas
  DelightsInEnjoyment := fun p t => P.lost p t
  CarriedAway := fun p t => P.lost p t
  Dispassionate := fun p t => ¬ P.lost p t
  SteadfastInSelf := fun p t => ¬ P.lost p t
  Steady := fun p t => ¬ P.lost p t
  Disciplined := fun p t => ¬ P.lost p t
  ContentInSelf := fun p t => ¬ P.lost p t
  DwellsOn := fun p o t => P.lost p t ∧ P.wants o
  AttachedTo := fun p o t => P.lost p t ∧ P.wants o
  Desires := fun p o t => P.lost p t ∧ P.mood p t = .rajas ∧ P.wants o
  Taste := fun p o t => P.lost p t ∧ P.mood p t = .rajas ∧ P.wants o
  Longs := fun p t => P.lost p t
  Perturbed := fun p t => P.lost p t
  Fearful := fun p t => P.lost p t
  Angry := fun p t => P.lost p t
  Deluded := fun p t => P.lost p t
  MemoryFailed := fun p t => P.lost p t
  UnderstandingLost := fun p t => P.lost p t
  Ruined := fun p t => P.lost p t
  Abstinent := fun p t => P.lost p t → P.mood p t = .rajas
  Withdrawn := fun p t => ¬ P.lost p t
  SensesControlled := fun p t => ¬ P.lost p t
  FollowsSenses := fun p t => P.lost p t
  FreeOfLikesDislikes := fun p t => ¬ P.lost p t
  SeenSupreme := fun p t => ¬ P.lost p t
  Serene := fun p t => ¬ P.lost p t
  Sorrowful := fun p t => P.lost p t
  Meditative := fun p t => ¬ P.lost p t
  Peaceful := fun p t => ¬ P.lost p t
  Happy := fun p t => ¬ P.lost p t
  MeAndMine := fun p t => P.lost p t
  Proud := fun p t => P.lost p t
  InBrahman := fun p t => ¬ P.lost p t
  AtLifesEnd := fun p t => ¬ P.lost p t ∨ P.dying p t
  OneWithBrahman := fun p t => ¬ P.lost p t

variable {P} in
/-- Whoever seeks no result at all is not lost. That one does not seek the result of ordinary work is not enough. -/
theorem free_of_results {p : Pers} {t : P.T} (h : ∀ a, ¬ @World.SeeksResult (world P) p a t) : ¬ P.lost p t :=
  fun l => h Deed.battle ⟨l, nofun⟩

@[reducible] def gunas : @GunaVocab (world P) :=
  @GunaVocab.mk (world P) fun p g t => g = P.mood p t

/-- However late it gets, a time when the person is not lost still lies ahead. This is how the
model tells a yogi who has fallen from someone who never tried. -/
def Destined (p : Pers) (t : P.T) : Prop := ∀ t', P.le t t' → ∃ u, P.le t' u ∧ ¬ P.lost p u

/-- The vocabulary of chapter 3. -/
@[reducible] def action : @Ch03.ActionVocab (world P) :=
  @Ch03.ActionVocab.mk (world P)
    (Obligatory := fun p a => a = .work ∨ (p = .arjuna ∧ a = .battle))
    (NeedsToDo := fun p a t => P.lost p t ∧ a = .work)
    (ForSacrifice := fun p _ t => Destined P p t)
    (ForGod := fun p _ t => Destined P p t)
    (Impels := fun g p _ t => (P.lost p t ∧ g = .rajas) ∨ (¬ P.lost p t ∧ g = .sattva))
    (ThinksDoer := fun p t => P.lost p t)
    (KnowsGunas := fun p t => ¬ P.lost p t)
    (OrgansRestrained := fun p t => P.lost p t ∧ P.phase t = false)
    (Hypocrite := fun p t => P.lost p t ∧ P.phase t = false)
    (Excels := fun p t => ¬ P.lost p t)
    (EatsRemnants := fun p t => ¬ P.lost p t)
    (CooksForSelf := fun p t => P.lost p t ∧ P.phase t = false)
    (FollowsWheel := fun p t => P.lost p t → P.phase t = true)
    (LivesInVain := fun p t => P.lost p t ∧ P.phase t = false)
    (Superior := fun p => p = .sage)
    (FaultFinder := fun p t => P.lost p t)
    (ClingsToAct := fun p _ t => P.lost p t)
    (KnowledgeCovered := fun p t => P.lost p t)
    (KnowsSelfBeyondIntellect := fun p t => ¬ P.lost p t)
    (alms := .alms)
    (ArisesFrom := fun x y => (x, y) ∈ [(.creatures, .food), (.food, .rain),
      (.rain, .sacrifice), (.sacrifice, .action), (.action, .brahma), (.brahma, .immutable)])
    (HigherThan := fun x y => (x, y) ∈ [(.organs, .body), (.mind, .organs),
      (.intellect, .mind), (.self, .intellect)])

/-- A new body lies ahead. -/
def Reborn (p : Pers) (t : P.T) : Prop :=
  P.embodied p ∧ ∃ t', P.le t t' ∧ P.bodyOf p t' ≠ P.bodyOf p t

variable {P} in
theorem Destined.later {p : Pers} {t t' : P.T} (d : Destined P p t) (l : P.le t t') :
    Destined P p t' :=
  fun u lu => d u (P.le_trans l lu)

variable {P} in
theorem Destined.of_freed {p : Pers} {t : P.T} (h : ¬ P.lost p t) : Destined P p t :=
  fun t' l => ⟨t', P.le_refl t', P.freed_for_good h l⟩

theorem not_destined_lost {p : Pers} {t : P.T} (h : ¬ Destined P p t) : P.lost p t :=
  Classical.byContradiction fun n => h (.of_freed n)

/-- Whoever is destined to be freed arrives, then or later. -/
theorem destined_arrives {p : Pers} {t : P.T} (d : Destined P p t) :
    ∃ t', P.le t t' ∧ P.arrived p t' :=
  let ⟨_, l, n⟩ := d t (P.le_refl t)
  let ⟨v, l', a⟩ := P.arrives n
  ⟨v, P.le_trans l l', a⟩

/-- And reaches the highest Goal, then or later. -/
theorem destined_reaches {p : Pers} {t : P.T} (d : Destined P p t) :
    ∃ t', P.le t t' ∧ P.atGoal p t' :=
  let ⟨_, l, n⟩ := d t (P.le_refl t)
  let ⟨v, l', a⟩ := P.reaches n
  ⟨v, P.le_trans l l', a⟩

@[reducible] def devotion : @DevotionVocab (world P) :=
  @DevotionVocab.mk (world P) (Destined P)

/-- The vocabulary of chapter 4. -/
@[reducible] def knowledge : @Ch04.KnowledgeVocab (world P) :=
  @Ch04.KnowledgeVocab.mk (world P)
    (now := P.now)
    (TakesForm := fun b t => P.phase t = b)
    (VirtueDeclines := fun t => P.phase t = false)
    (KnowsPastLives := fun p _ => p = .krishna)
    (KnowsDivineBirth := fun p t => ¬ P.lost p t)
    (KnowsUntainted := fun p t => ¬ P.lost p t)
    (AttainsKrishna := P.arrived)
    (Purified := fun p t => ¬ P.lost p t)
    (classification := .classification)
    (ReallyDoes := fun p _ t => P.lost p t)
    (SeesInactionInAction := fun p t => ¬ P.lost p t)
    (SeesActionInInaction := fun p t => ¬ P.lost p t)
    (Burned := fun p _ t => ¬ P.lost p t)
    (HasKnowledge := fun p t => ¬ P.lost p t)
    (SeesOfferingAsBrahman := fun p t => ¬ P.lost p t)
    (SeesAllInSelf := fun p t => ¬ P.lost p t)
    (Faithful := fun p t => p = .stranger → P.phase t = true)
    (Diligent := fun p t => ¬ P.lost p t)
    (Doubting := fun p t => P.lost p t)

/-- The vocabulary of chapter 5. -/
@[reducible] def renunciation : @Ch05.RenunciationVocab (world P) :=
  @Ch05.RenunciationVocab.mk (world P)
    (RenouncesActions := fun p t => ¬ P.lost p t)
    (PathExcels := fun x y => x = .karmaYoga ∧ y = .renunciation)
    (FollowsSankhya := fun p t => ¬ P.lost p t)
    (CallsPathsDifferent := fun p => ∃ t, P.lost p t)
    (RenouncesMentally := fun p t => ¬ P.lost p t)
    (CausesToAct := fun _ _ _ _ => False)
    (ForPurification := fun p _ t => ¬ P.lost p t)
    (CreatesFor := fun _ _ _ => False)
    (AcceptsSin := fun _ _ => False)
    (AcceptsVirtue := fun _ _ => False)
    (Ignorant := fun p t => P.lost p t)
    (AbsorbedInThat := fun p t => ¬ P.lost p t)
    (SeesSameness := fun p t => ¬ P.lost p t)
    (MeditatesOnBrahman := fun p t => ¬ P.lost p t)
    (CanWithstandImpulse := fun p t => ¬ P.lost p t)
    (PleasureWithin := fun p t => ¬ P.lost p t)
    (LightWithin := fun p t => ¬ P.lost p t)
    (DoesGoodToAll := fun p t => ¬ P.lost p t)
    (KnowsLordAndFriend := fun p t => ¬ P.lost p t)

/-- The vocabulary of chapter 6. -/
@[reducible] def meditation : @Ch06.MeditationVocab (world P) :=
  @Ch06.MeditationVocab.mk (world P)
    (Monk := fun p t => ¬ P.lost p t)
    (HasExpectations := fun p t => P.lost p t)
    (WishesToAscend := fun p t => P.lost p t)
    (IsMeansFor := fun p m t => (P.lost p t ∧ m = .action) ∨ (¬ P.lost p t ∧ m = .calm))
    (OwnFriend := fun p t => ¬ P.lost p t)
    (OwnEnemy := fun p t => P.lost p t)
    (SelfComposed := fun p t => ¬ P.lost p t)
    (Practices := Destined P)
    (MindControlled := fun p t => ¬ P.lost p t)
    (AbidesInKrishna := Destined P)
    (HasPeaceInKrishna := fun p t => ¬ P.lost p t)
    (GivenTo := fun p _ t => P.lost p t)
    (SeesSelf := fun p t => ¬ P.lost p t)
    (AbsoluteBliss := fun p t => ¬ P.lost p t)
    (SeesSelfInAll := fun p t => ¬ P.lost p t)
    (SeesKrishnaInAll := fun p t => ¬ P.lost p t)
    (LostToKrishna := fun p t => P.lost p t)
    (EstablishedInUnity := fun p t => ¬ P.lost p t)
    (FeelsAsOwn := fun p t => ¬ P.lost p t)
    (BestYogi := Destined P)
    (MindOnKrishna := Destined P)
    (Strives := Destined P)
    (Deflected := fun p t => P.lost p t ∧ Destined P p t)
    (EngagedInGood := Destined P)
    (DeplorableEnd := fun p t => ¬ Destined P p t)
    (InRighteousWorlds := fun _ _ => True)
    (BornInto := fun p _ t => Destined P p t)
    (RegainsWisdom := Destined P)
    (AtHighestGoal := P.atGoal)
    (YogiHigherThan := fun _ => True)

/-- The vocabulary of chapter 7. -/
@[reducible] def seeker : @Ch07.SeekerVocab (world P) :=
  @Ch07.SeekerVocab.mk (world P)
    (KnowsKrishna := fun p t => ¬ P.lost p t)
    (NothingLeftToKnow := fun p t => ¬ P.lost p t)
    (TakesRefuge := P.turned)
    (SourceOf := fun _ _ => True)
    (OfHigherNature := fun _ => True)
    (FromKrishna := fun _ => True)
    (EndsInKrishna := fun _ => True)
    (HigherThanKrishna := fun _ => False)
    (InKrishna := fun _ => True)
    (ContainsKrishna := fun _ => False)
    (MadeOf := fun e _ => @onEntity (sorts P) (fun _ => False) (fun _ => True) (fun _ => True) e)
    (CrossedMaya := fun p t => ¬ P.lost p t)
    (EvilDoer := fun p t => ¬ P.turned p t)
    (VirtuousDeeds := Destined P)
    (Afflicted := fun p t => P.lost p t)
    (SeeksKnowledge := fun p t => P.lost p t)
    (SeeksWealth := fun p t => P.lost p t)
    (DearToKrishna := Destined P)
    (HeldAsSelf := fun p t => ¬ P.lost p t)
    (SeesKrishnaAsAll := fun p t => ¬ P.lost p t)
    (ResortsToOthers := fun p t => ¬ Destined P p t)
    (GodsGift := fun _ _ t => P.phase t = true)
    (WithGods := fun _ _ => True)
    (ThinksBecameManifest := fun p t => P.lost p t)
    (KnownToKrishna := fun _ => True)
    (AtBirth := fun p t => P.lost p t ∧ P.phase t = false)
    (KnowsBrahmanAndAction := fun p t => ¬ P.lost p t)
    (KnowsInAllPlanes := fun p t => ¬ P.lost p t)

/-- The vocabulary of chapter 8. Brahma's night is the phase in which nothing is manifest. -/
@[reducible] def departure : @Ch08.DepartureVocab (world P) :=
  @Ch08.DepartureVocab.mk (world P)
    (KnowsBrahman := fun p t => ¬ P.lost p t)
    (ThinksOfEntity := fun _ _ _ => True)
    (GoesToEntity := fun _ _ _ => True)
    (EngrossedIn := fun _ _ _ => True)
    (UttersOm := fun _ _ => True)
    (HoldsBreathInYoga := fun _ _ => True)
    (InBrahmaWorld := fun _ _ => True)
    (Night := fun t => P.phase t = false)
    (EmergesFrom := fun _ u => u = .source)
    (DissolvedIn := fun _ u t => u = .source ∧ P.phase t = false)
    (Persists := fun u t => u = .supreme ∨ P.phase t = false)
    (DepartsBy := fun p c t =>
      (c = .bright ∧ ¬ P.lost p t) ∨ (c = .dark ∧ P.lost p t ∧ P.dying p t))
    (InLunarLight := fun p t => P.lost p t)
    (KnowsCourses := fun p t => ¬ P.lost p t)

/-- The vocabulary of chapter 9. Projecting the world is here the same deed as creating the castes. -/
@[reducible] def immanence : @Ch09.ImmanenceVocab (world P) :=
  @Ch09.ImmanenceVocab.mk (world P)
    (DisregardsDharma := fun p t => ¬ Destined P p t)
    (DwellsInKrishna := fun _ => False)
    (SustainedByKrishna := fun _ => True)
    (InPrakriti := fun _ t => P.phase t = false)
    (projection := .classification)
    (DisregardsKrishna := fun p t => ¬ Destined P p t)
    (Noble := Destined P)
    (KnowsAsSource := Destined P)
    (WorshipsAs := fun p _ t => Destined P p t)
    (CaredFor := Destined P)
    (WorshipsWrongly := fun p t => ¬ Destined P p t)
    (WorshipsLesser := fun p _ t => ¬ Destined P p t)
    (WithLesser := fun _ _ _ => True)
    (Offers := fun p _ t => Destined P p t)
    (AcceptsGift := fun p _ t => Destined P p t)
    (Detested := fun _ _ => False)
    (Favored := fun _ _ => False)
    (KrishnaIn := Destined P)
    (BadConduct := fun p t => P.lost p t ∧ P.phase t = false)
    (HeldGood := Destined P)
    (VirtuousMind := fun p t => ¬ P.lost p t)

/-- The vocabulary of chapter 10. -/
@[reducible] def vibhuti : @Ch10.VibhutiVocab (world P) :=
  @Ch10.VibhutiVocab.mk (world P)
    (Comprehends := fun p _ => p = .krishna)
    (KnowsBirthless := fun p t => ¬ P.lost p t)
    (DispositionFromKrishna := fun _ => True)
    (KnowsMajesty := Destined P)
    (RejoicesInKrishna := Destined P)
    (GivenWisdom := fun p t => ¬ P.lost p t)
    (Illumined := fun p t => ¬ P.lost p t)
    (Majestic := fun _ => True)
    (FromPartOfPower := fun _ => True)
    (SustainedByPart := fun _ => True)

/-- The vocabulary of chapter 11. The stranger is the warrior whose death is settled. -/
@[reducible] def vision : @Ch11.VisionVocab (world P) :=
  @Ch11.VisionVocab.mk (world P)
    (SeesCosmicForm := Destined P)
    (HasDivineEye := Destined P)
    (SlainByKrishna := fun p => p = .stranger)

/-- The vocabulary of chapter 12. -/
@[reducible] def devotee : @Ch12.DevoteeVocab (world P) :=
  @Ch12.DevoteeVocab.mk (world P)
    (MeditatesOn := fun _ u _ => u = .supreme)
    (DeliveredByKrishna := fun p t => ¬ P.lost p t)
    (Perfected := fun p t => ¬ P.lost p t)
    (Surpasses := fun x y => (x, y) ∈ [(.knowledge, .practice), (.meditation, .knowledge),
      (.renunciationOfResults, .meditation)])
    (HasTrait := fun p _ t => ¬ P.lost p t)
    (FollowsNectar := Destined P)
    (VeryDear := Destined P)

/-- The field and its knowers (13.2–3): a body is known by Krishna's Self, and by the Self of whoever ever has it. -/
@[reducible] def field : @FieldVocab (world P) :=
  @FieldVocab.mk (world P)
    (InField := @onEntity (sorts P) (fun _ => False) (fun _ => True) (fun _ => True))
    (KnowerOf := fun a b => a = P.selfOf .krishna ∨ ∃ p t, (P.embodied p ∧ P.bodyOf p t = b) ∧ a = P.selfOf p)

/-- The vocabulary of chapter 13. -/
@[reducible] def knower : @Ch13.KnowerVocab (world P) :=
  @Ch13.KnowerVocab.mk (world P)
    (PartOfField := fun _ => True)
    (BornOfNature := fun _ => True)
    (KnowsField := fun p t => ¬ P.lost p t)
    (HasMark := fun p _ t => ¬ P.lost p t)
    (RealizesKnowable := fun p t => ¬ P.lost p t)
    (Immortal := fun p t => ¬ P.lost p t)
    (Experiences := fun p g t => g = P.mood p t)
    (AttachedToGunas := fun p t => P.lost p t)
    (KnowsPersonAndNature := fun p t => ¬ P.lost p t)
    (FollowsHearing := Destined P)
    (SeesLordAlike := Destined P)
    (InjuresSelf := fun p t => ¬ Destined P p t)
    (SelfDoes := fun _ _ _ => False)
    (SelfTainted := fun _ _ => False)
    (SeesAllRootedInOne := fun p t => ¬ P.lost p t)
    (Illuminates := fun a b =>
      a = P.selfOf .krishna ∨ ∃ p t, (P.embodied p ∧ P.bodyOf p t = b) ∧ a = P.selfOf p)

/-- The vocabulary of chapter 14. To be beyond the qualities is here not to be lost. The signs of a quality appear wherever it
predominates, in the lost and in the free. -/
@[reducible] def quality : @Ch14.QualityVocab (world P) :=
  @Ch14.QualityVocab.mk (world P)
    (BeyondGunas := fun p t => ¬ P.lost p t)
    (Binds := fun g p t => P.lost p t ∧ g = P.mood p t)
    (ClingsTo := fun p _ t => P.lost p t)
    (Appears := fun p s t => Ch14.qualityOf s = P.mood p t)
    (InPureWorlds := fun _ _ => True)
    (BornAmong := fun _ _ _ => True)
    (AtLevel := fun _ _ _ => True)
    (KnowsBeyondGunas := fun p t => ¬ P.lost p t)
    (Dislikes := fun p _ t => P.lost p t)
    (LongsForSign := fun p _ t => P.lost p t)
    (ShakenByGunas := fun p t => P.lost p t)
    (SameToGold := fun p t => ¬ P.lost p t)
    (FitForBrahman := fun p t => ¬ P.lost p t)

/-- The vocabulary of chapter 15. The mutable are the bodies, the supreme is Krishna's Self, and nothing is said to be the immutable. The sage ought to seek the
state of 15.4 and does not, so that the ought is not mistaken for a fact. -/
@[reducible] def supreme : @Ch15.SupremeVocab (world P) :=
  @Ch15.SupremeVocab.mk (world P)
    (KnowsTree := fun p t => ¬ P.lost p t)
    (KnowsVedas := fun p t => ¬ P.lost p t)
    (OughtToSeek := fun p t => p ≠ .krishna ∧ ¬ P.lost p t)
    (SeeksState := fun p t => P.turned p t ∧ p ≠ .sage)
    (PartOfKrishna := fun _ => True)
    (BringsSenses := fun p t t' => P.bodyOf p t' ≠ P.bodyOf p t)
    (PresidesOver := fun p s _ => P.embodied p ∧ s = .eye)
    (ExperiencesObject := fun p _ _ => P.embodied p)
    (SeesSoul := fun p t => ¬ P.lost p t)
    (Unprepared := fun p t => P.lost p t)
    (RecollectionFromKrishna := fun _ => True)
    (Includes := fun x => @onEntity (sorts P) (fun a => x = .supreme ∧ a = P.selfOf .krishna) (fun _ => x = .mutable) (fun _ => x = .mutable))
    (Transcends := fun x y => x = .supreme ∧ y ≠ .supreme)
    (KnowsSupremePerson := fun p t => ¬ P.lost p t)
    (KnowsAll := fun p t => ¬ P.lost p t)
    (UnderstandsTeaching := Destined P)

/-- The vocabulary of chapter 16. The demoniac are those who have not turned to Krishna, and whoever is lost was born to that nature. Everyone but Krishna ought to
forsake the three gates, whether or not anyone does. What scripture enjoins, and who has cast it aside, are left as choices, `E` and `C`; it forbids Arjuna to live on
alms. -/
@[reducible] def natureOf (E : Pers → Deed → Prop) (C : Pers → P.T → Prop) : @Ch16.NatureVocab (world P) :=
  @Ch16.NatureVocab.mk (world P)
    (BornTo := fun n p t => match n with
      | .divine => Destined P p t
      | .demoniac => P.lost p t)
    (HasNature := fun n p t => match n with
      | .divine => P.turned p t
      | .demoniac => ¬ P.turned p t)
    (MeantFor := fun n x => (n, x) ∈ [(.divine, .liberation), (.demoniac, .bondage)])
    (HasQuality := fun p _ t => ¬ P.lost p t)
    (HasVice := fun p _ t => P.lost p t)
    (KnowsWhatToDo := fun p t => ¬ P.lost p t)
    (GoodConduct := fun p t => ¬ P.lost p t)
    (HoldsFalseNotions := fun p t => P.lost p t)
    (HatesKrishna := fun p t => ¬ P.turned p t)
    (EntersHell := fun p t => ¬ P.turned p t ∧ P.dying p t)
    (CastByKrishna := fun p t => ¬ P.turned p t ∧ P.dying p t)
    (InDemoniacWomb := fun p _ => P.embodied p)
    (InLowerState := fun p t => P.lost p t)
    (Greedy := P.greedy)
    (OughtToForsake := fun p _ _ => p ≠ .krishna)
    (PracticesOwnGood := fun p t => ¬ P.lost p t)
    (CastsAsideScripture := C)
    (ScriptureEnjoins := E)
    (ScriptureForbids := fun p a => p = .arjuna ∧ a = .alms)

/-- The same, with scripture enjoining the battle and ordinary work on Arjuna, and cast aside by the lost. -/
@[reducible] def nature : @Ch16.NatureVocab (world P) := natureOf P (fun p a => p = .arjuna ∧ (a = .battle ∨ a = .work)) P.lost

/-- The vocabulary of chapter 17. Ordinary work counts as sacrifice, gift and austerity. Of what kind a person's faith is, is left as a choice, `F`. Arjuna and the stranger
sacrifice to those to whom such faith goes; the sage has faith and sacrifices to nobody. The lost practice austerity only in the phase of equanimity. -/
@[reducible] def faithOf (F : Pers → P.T → Guna) : @Ch17.FaithVocab (world P) :=
  @Ch17.FaithVocab.mk (world P)
    (FaithOf := fun p g t => g = F p t)
    (SacrificesTo := fun p r t => (p = .arjuna ∨ p = .stranger) ∧ Ch17.kindOf r = F p t)
    (TerribleAusterity := fun p t => P.lost p t)
    (TormentsBody := fun p t => P.lost p t)
    (TormentsKrishna := fun p t => P.lost p t)
    (DemoniacResolve := fun p t => P.lost p t)
    (FoodDear := fun p g t => g = F p t)
    (IsSacrifice := fun a => a = .work)
    (IsGift := fun a => a = .work)
    (austerity := fun _ => .work)
    (Keeps := fun p _ t => P.lost p t → P.phase t = true)
    (HoldsAsDuty := fun _ _ _ => True)
    (DoneWith := fun p _ _ _ => p ≠ .stranger)
    (SteadfastIn := fun p _ t => P.lost p t → P.phase t = true)
    (ForHonor := fun p _ t => P.lost p t)
    (TormentsSelf := fun p _ t => P.lost p t)
    (ToDestroyAnother := fun p _ t => P.lost p t)
    (ToNonReturner := fun _ _ _ => True)
    (RightlyPlaced := fun _ _ t => P.phase t = true)
    (ForReturn := fun p _ t => P.lost p t)
    (Grudging := fun p _ t => P.lost p t)
    (Contemptuous := fun p _ t => P.lost p t)
    (ExpoundsVeda := fun _ _ => True)
    (UttersTat := fun _ _ => True)
    (AspiresToLiberation := fun p t => P.lost p t → P.phase t = true)
    (MeantForThese := fun _ _ _ => True)
    (IsSat := fun p _ t => p = .stranger → P.phase t = true)
    (Avails := fun p _ _ t => p = .stranger → P.phase t = true)

/-- The same, with everyone's faith of the kind that predominates in him. -/
@[reducible] def faith : @Ch17.FaithVocab (world P) := faithOf P P.mood

/-- The vocabulary of chapter 18. Arjuna answers at `u`. The battle is never the source of a sin; ordinary work is, when one sins. The three qualities are present in everyone. Giving up all
*dharmas* is here the same as being free. Of the joys, there is one of each kind. -/
@[reducible] def renounceOf (u : P.T) : @Ch18.RenounceVocab (world P) :=
  @Ch18.RenounceVocab.mk (world P)
    (DesireAct := fun a => a = .alms)
    (FindsPainful := fun p _ t => P.lost p t)
    (FearsTrouble := fun p t => P.lost p t)
    (Agreeable := fun _ a _ => a = .work)
    (HatesAct := fun p _ t => P.lost p t)
    (Accrues := fun p _ t => P.lost p t)
    (CauseOf := fun _ _ _ _ => True)
    (SeesSelfAsSoleAgent := fun p t => P.lost p t)
    (SeesRightly := fun p t => ¬ P.lost p t)
    (IntellectUntainted := fun p t => ¬ P.lost p t)
    (SeesOneInAll := fun p t => ¬ P.lost p t)
    (SeesManyDistinct := fun p t => P.lost p t)
    (ClingsToOneEffect := fun p t => P.lost p t)
    (FromLikeOrDislike := fun p _ t => P.lost p t)
    (Strenuous := fun p _ t => P.lost p t)
    (Disregards := fun p _ _ t => P.lost p t)
    (HasAgentMark := fun p m t => (m = .diligent ∧ ¬ P.lost p t) ∨ (m ≠ .diligent ∧ P.lost p t))
    (Understands := fun p _ t => ¬ P.lost p t)
    (Inverts := fun p t => P.lost p t)
    (HoldsByYoga := fun p t => ¬ P.lost p t)
    (HoldsOnTo := fun p _ t => P.lost p t)
    (DoesNotGiveUp := fun p _ t => P.lost p t)
    (Joy := Guna)
    (AtFirst := fun j s => (j = .sattva ∧ s = .poison) ∨ (j = .rajas ∧ s = .nectar))
    (InTheEnd := fun j s => (j = .sattva ∧ s = .nectar) ∨ (j = .rajas ∧ s = .poison))
    (ByPractice := fun j => j = .sattva)
    (FromSerenity := fun j => j = .sattva)
    (FromContact := fun j _ => j = .rajas)
    (DeludesThroughout := fun j => j = .tamas)
    (FromSleep := fun j => j = .tamas)
    (GunaPresent := fun _ _ _ => True)
    (NaturalTo := fun p d => p = .arjuna ∧ Ch18.dutyOf d = .kshatriya)
    (DevotedToWork := fun p _ t => Destined P p t)
    (SourceOfSin := fun p a t => P.lost p t ∧ P.phase t = false ∧ ¬ (p = .arjuna ∧ a = .battle))
    (HasEvil := fun _ => True)
    (HasWayMark := fun p _ t => ¬ P.lost p t)
    (DevotionSupreme := fun p t => ¬ P.lost p t)
    (ByGrace := Destined P)
    (CrossedDifficulties := fun p t => ¬ P.lost p t)
    (WillNotListen := fun p t => P.lost p t)
    (ResolvesNot := fun p a t => p = .arjuna ∧ a = .battle ∧ P.lost p t ∧ P.phase t = false)
    (Helplessly := fun _ _ t => P.phase t = true)
    (Turned := fun _ _ => True)
    (LeftToChoose := fun p _ => p = .arjuna)
    (GivesUpDharmas := fun p t => ¬ P.lost p t)
    (FreedByKrishna := fun p t => ¬ P.lost p t)
    (HearsThis := fun p _ => p = .arjuna)
    (answer := u)

/-- A moment, now or later, at which Arjuna is free. -/
theorem free_later : ∃ u, P.le P.now u ∧ ¬ P.lost .arjuna u := P.arjuna_destined P.now P.earlier_le

/-- The same, with Arjuna answering at some moment at which he is free. -/
@[reducible] noncomputable def renounce : @Ch18.RenounceVocab (world P) := renounceOf P (Classical.choose (free_later P))

/-- Off, on, off: the phases realize every transient thing. -/
theorem off_on_off (b : Bool) : ∃ t₁ t₂ t₃, P.le t₁ t₂ ∧ P.le t₂ t₃ ∧
    ¬ P.phase t₁ = b ∧ P.phase t₂ = b ∧ ¬ P.phase t₃ = b := by
  obtain ⟨t₁, _, h₁⟩ := P.recurs P.start (!b)
  obtain ⟨t₂, l₂, h₂⟩ := P.recurs t₁ b
  obtain ⟨t₃, l₃, h₃⟩ := P.recurs t₂ (!b)
  exact ⟨t₁, t₂, t₃, l₂, l₃, by simp [h₁], h₂, by simp [h₃]⟩

/-- Unfold the vocabulary to its meaning in `world P`, then simplify. -/
macro "compute" : tactic => `(tactic| simp_all [world, agency, cosmos, sorts, onEntity,
    Sorts.le, Cosmos.Real, Cosmos.HasBeing, Cosmos.ManifestAt, Cosmos.Pervades,
    Cosmos.Destroys, Cosmos.Affects, Cosmos.Produces, Cosmos.Grievable, Agency.selfOf,
    Agency.krishna, Agency.arjuna, Agency.Ruler, Agency.OfVarna, Agency.Wears,
    Agency.Released, Agency.BoundByAction, Agency.battle, Agency.RighteousBattle,
    Agency.Svadharma, Agency.BetterFor, Agency.Occasion, Agency.Performs, Agency.Ought,
    Agency.SlainIn, Agency.WinsIn, Agency.AttainsHeaven, Agency.EnjoysEarth,
    Agency.IncursSin, Agency.BearsSin, Agency.AccruesVirtue, Agency.BearsVirtue, Agency.Infamous, Agency.HasRight, World.Learned,
    World.Grieves, World.Tormented, World.EvenIn, World.FitForImmortality,
    World.SeeksResult, World.InclinedToInaction, World.Pitiable, World.Enlightened,
    World.OnePointed, World.Ritualist, World.DelightsInEnjoyment, World.CarriedAway, World.Dispassionate,
    World.SteadfastInSelf, World.Steady, World.Disciplined, World.ContentInSelf,
    World.DwellsOn, World.AttachedTo, World.Desires, World.Taste, World.Longs,
    World.Perturbed, World.Fearful, World.Angry, World.Deluded, World.MemoryFailed,
    World.UnderstandingLost, World.Ruined, World.Abstinent, World.Withdrawn,
    World.SensesControlled, World.FollowsSenses, World.FreeOfLikesDislikes,
    World.SeenSupreme, World.Serene, World.Sorrowful, World.Meditative, World.Peaceful,
    World.Happy, World.MeAndMine, World.Proud, World.InBrahman, World.AtLifesEnd,
    World.OneWithBrahman])

theorem textual : @Ch02.Textual (world P) := by
  apply @Ch02.Textual.mk (world P)
  case bg_2_12 => exact fun _ _ _ => trivial
  case bg_2_14_produce => exact fun _ => ⟨(), trivial⟩
  case bg_2_14_transient => exact fun _ => off_on_off P true
  case bg_2_15 => exact fun _ _ h _ => h ()
  case bg_2_16_unreal => exact fun e => by cases e <;> compute
  case bg_2_16_real => exact fun e => by cases e <;> compute
  case bg_2_17 => exact fun _ _ => ⟨fun ⟨_, _, _, _, h⟩ => h trivial, fun _ _ h => h.2⟩
  case bg_2_19_not_killer => exact fun _ _ _ h => h.1
  case bg_2_22 =>
    rintro p b t e ⟨k, w⟩ r
    obtain ⟨t', l, h⟩ := P.lost_reborn (Classical.not_not.1 r) (e.resolve_left r)
    exact ⟨t', P.bodyOf p t', l, fun h' => h (h'.2.trans w.symm), ⟨k, rfl⟩,
      fun h' => h h'.2.symm⟩
  case bg_2_23 => exact fun _ _ h => h
  case bg_2_24_omnipresent => exact fun _ _ => trivial
  case bg_2_25_unmanifest => exact fun _ _ h => h
  case bg_2_27_death =>
    intro b t _
    obtain ⟨t', l, h⟩ := P.recurs t false
    exact ⟨t', l, by compute⟩
  case bg_2_27_grief => exact fun _ _ h => h
  case bg_2_28 => exact fun _ => off_on_off P true
  case bg_2_51_unborn =>
    exact fun p t r t' b l w => ⟨w.1, (P.freed_not_reborn r l).symm.trans w.2⟩
  case bg_2_72_undeluded => exact fun _ _ h _ l => P.freed_for_good h l
  -- "from A arises B": here B already holds at the same moment
  case bg_2_62_attachment => exact fun _ _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_62_desire => exact fun _ _ _ h => let ⟨t', l, h', f⟩ := P.lost_sins h.1; ⟨t', l, h', P.mood_sin h' f, h.2⟩
  case bg_2_62_anger => exact fun _ _ t h => ⟨t, P.le_refl t, h.1⟩
  case bg_2_63_delusion => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_memory => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_understanding => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_ruin => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_71 => exact fun _ _ h => @Ch02.Relinquished.no_longing (world P) _ _ h
  case bg_2_72_state => exact fun _ _ h => @Ch02.Relinquished.no_longing (world P) _ _ h
  case bg_2_43_desire => exact fun _ _ h => ⟨false, h.1, h.2, P.wants_first⟩
  case bg_2_57 => exact fun _ _ h _ x => h false ⟨x, P.wants_first⟩
  case bg_2_59_taste => exact fun _ _ a h => ⟨false, Classical.not_not.1 h, a (Classical.not_not.1 h), P.wants_first⟩
  case bg_2_53 => exact fun _ h _ e => absurd e h
  case bg_2_33_sin =>
    intro t _ n
    have n : ¬ (P.lost .arjuna t → P.phase t = true) :=
      fun h => n (.inr (.inr ⟨rfl, rfl, fun l => .inl (h l)⟩))
    exact Classical.not_imp.1 n |>.imp id (by simp)
  case bg_2_34 =>
    intro t _ n
    have n : ¬ (P.lost .arjuna t → P.phase t = true) :=
      fun h => n (.inr (.inr ⟨rfl, rfl, fun l => .inl (h l)⟩))
    exact Classical.not_imp.1 n |>.imp id (by simp)
  case bg_2_50 =>
    intro p t y
    have y : P.lost p t → P.phase t = true := y .gainLoss
    have n : ¬ (P.lost p t ∧ P.phase t = false) := by rintro ⟨e, h⟩; simp [y e] at h
    exact ⟨@FreeOfVirtue.mk (agency P) p t n n, @FreeOfSin.mk (agency P) p t n n⟩
  case bg_2_51_wise => exact fun _ _ _ h => free_of_results h
  case bg_2_51 => exact fun _ _ _ h => free_of_results h
  case bg_2_65_steady => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  all_goals (intros; compute)

theorem interp : @Ch02.Interp (world P) := by
  apply @Ch02.Interp.mk (world P)
  case interp_2_12_generalizes => exact fun _ _ => ⟨P.start, trivial⟩
  case interp_battle_two_outcomes =>
    rintro t (h | h | h)
    · cases h
    · cases h.1
    · exact ⟨t, P.le_refl t, .inr h⟩
  case interp_learned_grieve_rightly => exact fun _ _ t l g => absurd g (l t)
  case interp_disciplined_is_yoga => exact fun _ _ h _ e => absurd e h
  case interp_2_47_universal =>
    exact fun _ => ⟨⟨fun h _ => h, fun h => h .arjuna⟩, ⟨fun h _ => h, fun h => h .arjuna⟩⟩
  all_goals (intros; compute)

/-- `compute`, with the vocabulary of chapter 3 as well. -/
macro "compute₃" : tactic => `(tactic| simp_all [world, agency, cosmos, sorts, onEntity, gunas,
    action, Agency.Performs, Agency.Occasion, Agency.Ought, Agency.IncursSin, Agency.BearsSin, Agency.Svadharma,
    Agency.BetterFor, Agency.OfVarna, Agency.BoundByAction, Agency.krishna, Agency.arjuna,
    Agency.battle, World.Deluded, World.Ruined, World.Desires, World.DwellsOn, World.Enlightened,
    World.ContentInSelf, World.SeeksResult, World.SeenSupreme, World.DelightsInEnjoyment,
    World.SteadfastInSelf, World.AttachedTo,
    GunaVocab.Predominates, Ch03.ActionVocab.Obligatory, Ch03.ActionVocab.NeedsToDo,
    Ch03.ActionVocab.ForSacrifice, Ch03.ActionVocab.ForGod, Ch03.ActionVocab.ClingsToAct, Ch03.ActionVocab.Impels, Ch03.ActionVocab.ThinksDoer,
    Ch03.ActionVocab.KnowsGunas, Ch03.ActionVocab.OrgansRestrained,
    Ch03.ActionVocab.Hypocrite, Ch03.ActionVocab.Excels, Ch03.ActionVocab.EatsRemnants,
    Ch03.ActionVocab.CooksForSelf, Ch03.ActionVocab.FollowsWheel,
    Ch03.ActionVocab.LivesInVain, Ch03.ActionVocab.Superior, Ch03.ActionVocab.FaultFinder,
    Ch03.ActionVocab.KnowledgeCovered, Ch03.ActionVocab.KnowsSelfBeyondIntellect,
    Ch03.ActionVocab.alms, Ch03.ActionVocab.ArisesFrom, Ch03.ActionVocab.HigherThan])

theorem karma_yoga (p : Pers) (t : P.T) (h : ¬ P.lost p t) : @Ch02.KarmaYoga (world P) p t :=
  @Ch02.KarmaYoga.mk (world P) _ _ (fun _ e => absurd e h) (fun _ x => h x.1) (fun e => h e.1)

/-- The free carry no sin and incur none. -/
theorem free_of_sin {p : Pers} {t : P.T} (h : ¬ P.lost p t) : @FreeOfSin (agency P) p t :=
  @FreeOfSin.mk (agency P) p t (fun s => h s.1) (fun s => h s.1)

theorem unattached_iff (p : Pers) (t : P.T) :
    @Ch03.Unattached (world P) (action P) p t ↔ ¬ P.lost p t :=
  ⟨fun u => free_of_results (@Ch03.Unattached.results (world P) (action P) p t u),
   fun h => @Ch03.Unattached.mk (world P) (action P) p t (fun _ x => h x.1) (fun _ x => h x.1) (fun _ x => h x)⟩

theorem textual₃ : @Ch03.Textual (world P) (gunas P) (action P) := by
  apply @Ch03.Textual.mk (world P) (gunas P) (action P)
  case bg_3_4 => exact fun h => let ⟨p, t, l, e⟩ := P.someone_lost; h p t ⟨l, e⟩ ⟨l, fun u => P.unbound_calm u (P.mood_sin l e)⟩
  case bg_3_5 => exact fun _ _ => ⟨.work, .inl rfl⟩
  case bg_3_5_gunas =>
    intro p _ t _
    by_cases h : P.lost p t
    · exact ⟨.rajas, .inl ⟨h, rfl⟩⟩
    · exact ⟨.sattva, .inr ⟨h, rfl⟩⟩
  case bg_3_7 => exact fun _ _ h _ _ => h
  case bg_3_9 => exact fun _ _ _ _ h => ⟨not_destined_lost P h, fun u => h (P.unbound_hopeful u)⟩
  case bg_3_19 => exact fun p _ t _ _ u => ⟨t, P.le_refl t, (unattached_iff P p t).1 u⟩
  case bg_3_21 =>
    rintro p a t e (h | h | h)
    · have e : p = .sage := e
      subst e
      exact ⟨Pers.arjuna, t, nofun, P.le_refl t, .inl h⟩
    · exact absurd (e.symm.trans h.1) nofun
    · exact absurd (e.symm.trans h.1) nofun
  case bg_3_22_no_duty => exact fun _ t h => P.krishna_never_lost t h.1
  case bg_3_22_nothing_sought => exact fun _ t h => P.krishna_never_lost t h.1
  case bg_3_28 => exact fun p t h => (unattached_iff P p t).2 h
  case bg_3_13_remnants => exact fun _ _ h => free_of_sin P h
  case bg_3_29 => exact fun _ _ h => ⟨.battle, h⟩
  case bg_3_31 => exact fun p t h b => free_of_results (@Ch03.Teaching.no_expectation (world P) (action P) p t (h t (P.le_refl t))) b.1
  case bg_3_43 => exact fun _ t _ s => ⟨t, P.le_refl t, fun _ d => s d.1⟩
  case bg_3_37_sin => exact fun _ _ h => ⟨false, h.1, P.mood_sin h.1 h.2, P.wants_first⟩
  case bg_3_37_rajas => exact fun _ _ _ h => h.2.1.symm
  all_goals (intros; compute₃)

/-- The three bridges of chapter 3 other than `interp_bg_3_clinging_binds`. -/
structure OtherBridges₃ (W : World) (G : @GunaVocab W) (V : @Ch03.ActionVocab W) : Prop where
  own_duty_obligatory : ∀ p a, W.Svadharma p a → @Ch03.ActionVocab.Obligatory W V p a
  alms_not_kshatriya : ∀ p, W.OfVarna p .kshatriya → ¬ W.Svadharma p (@Ch03.ActionVocab.alms W V)
  sattva_excludes_rajas : ∀ p t, @GunaVocab.Predominates W G p .sattva t → ¬ @GunaVocab.Predominates W G p .rajas t

theorem otherBridges₃ : OtherBridges₃ (world P) (gunas P) (action P) := by
  constructor
  case sattva_excludes_rajas => exact fun _ _ h h' => nomatch (h.trans h'.symm : Guna.sattva = Guna.rajas)
  all_goals (intros; compute₃)

theorem interp₃ (b : ∀ p t, ¬ P.unbound p t) : @Ch03.Interp (world P) (gunas P) (action P) := by
  apply @Ch03.Interp.mk (world P) (gunas P) (action P)
  case interp_bg_3_clinging_binds => exact fun p _ t h => ⟨h, b p t⟩
  case interp_bg_3_sattva_excludes_rajas => exact fun _ _ h h' => nomatch (h.trans h'.symm : Guna.sattva = Guna.rajas)
  all_goals (intros; compute₃)

theorem textual₄ :
    @Ch04.Textual (world P) (devotion P) (action P) (knowledge P) := by
  apply @Ch04.Textual.mk (world P) (devotion P) (action P) (knowledge P)
  case bg_4_3 => exact fun t' l => P.arjuna_destined t' (P.le_trans P.earlier_le l)
  case bg_4_5_krishna => exact ⟨P.earlier, _, P.earlier_le, rfl, P.earlier_phase.symm⟩
  case bg_4_5_arjuna =>
    exact ⟨P.earlier, _, P.earlier_le, ⟨P.arjuna_embodied, rfl⟩, fun h => P.earlier_body h.2.symm⟩
  case bg_4_5_knows => exact rfl
  case bg_4_5_not_knows => exact nofun
  case bg_4_7 => exact fun _ _ => ⟨_, rfl⟩
  case bg_4_8 =>
    intro t
    obtain ⟨t', l, h⟩ := P.recurs t (!P.phase t)
    exact ⟨t', !P.phase t, l, h, fun e : P.phase t = !P.phase t => by
      cases h' : P.phase t <;> simp [h'] at e⟩
  case bg_4_9_no_rebirth => exact fun _ _ h => h
  case bg_4_9_attains => exact fun _ _ h => P.arrives h
  case bg_4_10 =>
    obtain ⟨p, t, k, n⟩ := P.someone_free
    exact ⟨p, t, k, fun _ h => n h.1, n, n, .of_freed n, n, P.arrives n⟩
  case bg_4_13_agent => exact ⟨P.now, .inr (.inl ⟨rfl, rfl⟩)⟩
  case bg_4_13_non_agent => exact fun _ t => P.krishna_never_lost t
  case bg_4_14_untainted => exact fun t b => P.krishna_never_lost t b.1
  case bg_4_14_knower => exact fun _ _ h b => h b.1
  case bg_4_18 => exact fun _ _ h _ => ⟨h, h⟩
  case bg_4_19 =>
    exact fun _ d _ t h => let ⟨t', _, h', f⟩ := P.lost_sins h; d false t' ⟨h', P.mood_sin h' f, P.wants_first⟩
  case bg_4_20 => exact fun _ _ _ h _ => h
  case bg_4_23 => exact fun _ _ _ h _ _ _ _ => h
  case bg_4_24 => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_4_31 => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_4_35_undeluded => exact fun _ _ h _ l => P.freed_for_good h l
  case bg_4_35_sees => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_4_36 => exact fun _ _ h _ l s => P.freed_for_good h l s.1
  case bg_4_37 => exact fun _ _ h _ _ => h
  case bg_4_38 =>
    exact fun p t h => ⟨t, P.le_refl t, free_of_results (@Ch02.KarmaYoga.no_result_seeking (world P) p t (h t (P.le_refl t)))⟩
  case bg_4_39_knowledge => exact fun _ t _ h _ => ⟨t, P.le_refl t, h⟩
  case bg_4_39_peace => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_4_40_ruin => exact fun _ _ _ _ h => h
  case bg_4_40_unhappy => exact fun _ _ h n => n h
  case bg_4_42 => exact fun _ _ h => h

theorem interp₄ (r : P.ArrivedFree) : @Ch04.Interp (world P) (knowledge P) :=
  @Ch04.Interp.mk (world P) (knowledge P)
    (fun _ _ h => r.1 h) (fun _ _ h b => h .work (.inl rfl) b.1)

theorem textual₅ :
    @Ch05.Textual (world P) (action P) (knowledge P) (renunciation P) := by
  apply @Ch05.Textual.mk (world P) (action P) (knowledge P) (renunciation P)
  case bg_5_2_renunciation => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_5_2_excels => exact ⟨rfl, rfl⟩
  case bg_5_4_fools => exact fun _ ⟨t, h⟩ l => l t h
  case bg_5_6 => exact fun _ t h _ => ⟨t, P.le_refl t, h⟩
  case bg_5_10 => exact fun p t _ u s => (unattached_iff P p t).1 u s.1
  case bg_5_11 => exact fun p _ t _ u _ => (unattached_iff P p t).1 u
  case bg_5_12_peace => exact fun _ t h _ => ⟨t, P.le_refl t, h⟩
  case bg_5_12_bound => exact fun _ _ h d _ => ⟨Classical.not_not.1 h, fun u => let ⟨_, d⟩ := d; P.unbound_calm u d.2.1⟩
  case bg_5_13_happy => exact fun _ _ h _ => h
  case bg_5_13_not_causing => exact fun _ _ _ _ _ _ h => h
  case bg_5_14 => exact fun _ _ _ h => h
  case bg_5_15_sin => exact fun _ _ _ h => h
  case bg_5_15_virtue => exact fun _ _ _ h => h
  case bg_5_15_covered => exact fun _ _ h => h
  case bg_5_16 => exact fun _ _ h => h
  case bg_5_17 => exact fun _ t h _ => ⟨t, P.le_refl t, h⟩
  case bg_5_18 => exact fun _ l => ⟨P.start, fun t' _ => l t'⟩
  case bg_5_19 => exact fun _ _ h => h
  case bg_5_20 => exact fun _ _ h e => absurd e h
  case bg_5_21_self => exact fun _ t h => ⟨t, P.le_refl t, fun x => h false ⟨x, P.wants_first⟩⟩
  case bg_5_21_undying =>
    exact fun _ t h => ⟨t, P.le_refl t, fun _ l => P.freed_for_good h l⟩
  case bg_5_22_sorrow => exact fun _ _ => trivial
  case bg_5_22_wise => exact fun _ _ h => h
  case bg_5_23 => exact fun _ _ _ h => ⟨h, h⟩
  case bg_5_24_become => exact fun _ _ h _ _ => h
  case bg_5_24_absorbed => exact fun _ t h _ _ => ⟨t, P.le_refl t, h⟩
  case bg_5_25 => exact fun _ t _ _ h _ => ⟨t, P.le_refl t, h⟩
  case bg_5_26 => exact fun _ _ h _ _ _ => h
  case bg_5_29 => exact fun _ t h => ⟨t, P.le_refl t, h⟩

theorem interp₅ : @Ch05.Interp (world P) (renunciation P) :=
  @Ch05.Interp.mk (world P) (renunciation P) (fun _ _ h => h)

theorem textual₆ : @Ch06.Textual (world P) (devotion P) (gunas P) (action P) (knowledge P)
    (renunciation P) (meditation P) := by
  apply @Ch06.Textual.mk (world P) (devotion P) (gunas P) (action P) (knowledge P)
    (renunciation P) (meditation P)
  case bg_6_1 => exact fun _ _ _ _ _ h => free_of_results h
  case bg_6_2_same => exact fun _ _ => Iff.rfl
  case bg_6_2_expectations => exact fun _ _ h => h
  case bg_6_3_wishes => exact fun _ _ h => .inl ⟨h, rfl⟩
  case bg_6_3_ascended =>
    exact fun _ _ h => .inr ⟨@Ch06.Ascended.no_thought (world P) (action P) (meditation P) _ _ h, rfl⟩
  case bg_6_6_friend => exact fun _ _ h => h
  case bg_6_6_enemy => exact fun _ _ h => Classical.not_not.1 h
  case bg_6_7_composed => exact fun _ _ h _ => h
  case bg_6_7_poised => exact fun _ _ h _ _ => h
  case bg_6_9 => exact fun _ _ h => h
  case bg_6_15 => exact fun _ t h _ => ⟨t, P.le_refl t, h, h, t, P.le_refl t, h⟩
  case bg_6_16 => exact fun _ _ _ h n => n h
  case bg_6_18 => exact fun _ _ _ h _ => h
  case bg_6_21_happy => exact fun _ _ h => h
  case bg_6_21_unswerving =>
    exact fun _ _ h _ l => P.freed_for_good
      (@Ch06.Absorption.bliss (world P) (meditation P) _ _ h) l
  case bg_6_22 =>
    exact fun _ _ h => @Ch06.Absorption.bliss (world P) (meditation P) _ _ h
  case bg_6_23 => exact fun _ _ h => h
  case bg_6_24 => exact fun _ _ _ h => h.1
  case bg_6_27 => exact fun _ t h _ _ _ => ⟨t, P.le_refl t, h⟩
  case bg_6_28 => exact fun _ t h _ => h t (P.le_refl t) t (P.le_refl t)
  case bg_6_29 => exact fun _ _ h _ => h
  case bg_6_30 => exact fun _ _ h => h
  case bg_6_31 => exact fun _ _ _ d => d
  case bg_6_32 => exact fun _ _ h _ => .of_freed h
  case bg_6_35 => exact fun _ t _ h => ⟨t, P.le_refl t, h⟩
  case bg_6_36 => exact fun _ t h => ⟨t, P.le_refl t, (h t (P.le_refl t)).2⟩
  case bg_6_40 => exact fun _ _ h _ l n => n (h.later l)
  case bg_6_41 =>
    intro p t e f
    obtain ⟨h, d⟩ := @Ch06.FallenFromYoga.deflected (world P) (knowledge P) (meditation P) _ _ f
    obtain ⟨t', l, n⟩ := P.lost_reborn h (e.resolve_left fun n => n h)
    exact .inl ⟨t, t', P.le_refl t, l, trivial, d.later l, P.bodyOf p t',
      ⟨P.lost_embodied h, rfl⟩, fun w => n w.2.symm⟩
  case bg_6_43 => exact fun _ _ _ _ _ _ _ b _ => ⟨b, b⟩
  case bg_6_45 =>
    exact fun _ t h => let ⟨_, l, n⟩ := h t (P.le_refl t) t (P.le_refl t)
      let ⟨v, l', g⟩ := P.reaches n
      ⟨v, P.le_trans l l', free_of_sin P (P.freed_for_good n l'), g⟩
  case bg_6_46 => exact fun _ => trivial
  case bg_6_47 => exact fun _ _ h _ _ _ => .of_freed h

theorem interp₆ (r : P.ArrivedFree) : @Ch06.Interp (world P) (knowledge P) (meditation P) := by
  apply @Ch06.Interp.mk (world P) (knowledge P) (meditation P)
  case interp_bg_6_constant_renouncer_is_monk => exact fun _ _ h => h
  case interp_bg_6_seeking_is_expecting => exact fun _ _ _ h => h.1
  case interp_bg_6_yoga_is_good =>
    exact fun _ _ f =>
      (@Ch06.FallenFromYoga.deflected (world P) (knowledge P) (meditation P) _ _ f).2
  case interp_bg_6_highest_goal_releases => exact fun _ _ h => r.2 h

theorem textual₇ : @Ch07.Textual (world P) (devotion P) (action P) (knowledge P) (meditation P)
    (seeker P) := by
  apply @Ch07.Textual.mk (world P) (devotion P) (action P) (knowledge P) (meditation P) (seeker P)
  case bg_7_1 => exact fun t h _ _ => h t (P.le_refl t)
  case bg_7_2 => exact fun _ _ h => h
  case bg_7_3 => exact P.someone_free
  case bg_7_5 => exact fun _ _ => trivial
  case bg_7_6_source => exact fun _ _ => trivial
  case bg_7_6_origin => exact fun _ _ _ => ⟨trivial, trivial⟩
  case bg_7_7_highest => exact fun _ h => h
  case bg_7_7_strung => exact fun _ => trivial
  case bg_7_12 => exact fun _ _ _ => ⟨trivial, fun h => h⟩
  case bg_7_13 => exact fun _ _ h n => n h
  case bg_7_14 => exact fun _ t h _ => P.turned_destined h t (P.le_refl t)
  case bg_7_15_deprived => exact fun _ _ h => (P.unturned h).1
  case bg_7_15_no_refuge => exact fun _ _ h => h
  case bg_7_16 =>
    intro p t h
    refine ⟨h, ?_⟩
    by_cases l : P.lost p t
    · exact ⟨.afflicted, l⟩
    · exact ⟨.knower, l⟩
  case bg_7_17_steadfast => exact fun _ _ _ h _ l => P.freed_for_good h l
  case bg_7_17_excels => exact fun _ _ _ h => h
  case bg_7_17_dear => exact fun _ _ d _ => d
  case bg_7_18_self => exact fun _ _ _ h => h
  case bg_7_18_set => exact fun _ _ d _ => d
  case bg_7_19 => exact fun _ _ h => let ⟨u, l, a⟩ := P.arrives h; ⟨u, l, a, P.freed_for_good h l⟩
  case bg_7_20 => exact fun _ _ h => ⟨false, not_destined_lost P h, P.mood_hopeless h, P.wants_first⟩
  case bg_7_22 => exact fun _ _ t _ _ _ => P.recurs t true
  case bg_7_23_limited =>
    exact fun _ _ t _ => let ⟨t', l, h⟩ := P.recurs t false
      ⟨t', l, fun h' : P.phase t' = true => nomatch h.symm.trans h'⟩
  case bg_7_23_gods => exact fun _ t _ => ⟨t, P.le_refl t, trivial⟩
  case bg_7_23_devotees => exact fun _ _ h => destined_arrives P h
  case bg_7_24 => exact fun _ _ h n => n h
  case bg_7_25 => exact let ⟨p, t, h, _⟩ := P.someone_lost; ⟨p, t, fun n => n h⟩
  case bg_7_26_knows => exact fun _ _ _ => trivial
  case bg_7_26_unknown => exact fun _ _ _ h n => n (P.unturned h).1
  case bg_7_27 => exact fun _ _ h => ⟨h.1, fun n => n h.1⟩
  case bg_7_28 =>
    intro p t _ _ s
    have n : ¬ P.lost p t := fun h => let ⟨t', l, h'⟩ := P.lost_sins h; s t' l h'
    exact ⟨n, .of_freed n⟩
  case bg_7_29 => exact fun _ t _ h => P.turned_destined h t (P.le_refl t)
  case bg_7_30 => exact fun _ _ h _ _ l _ => P.freed_for_good h l

theorem interp₇ : @Ch07.Interp (world P) (knowledge P) (seeker P) :=
  @Ch07.Interp.mk (world P) (knowledge P) (seeker P) (fun _ _ h => h) (fun _ _ h => h)

theorem returns_iff (p : Pers) (t : P.T) : @Ch08.Returns (world P) p t ↔ Reborn P p t :=
  ⟨fun ⟨t', l, _, w, n⟩ => ⟨w.1, t', l, fun h => n ⟨w.1, h.symm.trans w.2⟩⟩,
    fun ⟨e, t', l, n⟩ => ⟨t', l, P.bodyOf p t', ⟨e, rfl⟩, fun w => n w.2.symm⟩⟩

/-- Whoever has arrived does not return. -/
theorem arrived_no_return (p : Pers) (t : P.T) (a : P.arrived p t) :
    ¬ @Ch08.Returns (world P) p t :=
  fun h => have ⟨_, _, l, n⟩ := (returns_iff P p t).1 h
  n (P.arrived_unborn a l)

theorem goal_no_return (p : Pers) (t : P.T) (a : P.atGoal p t) :
    ¬ @Ch08.Returns (world P) p t :=
  fun h => have ⟨_, _, l, n⟩ := (returns_iff P p t).1 h
  n (P.atGoal_unborn a l)

theorem textual₈ : @Ch08.Textual (world P) (knowledge P) (meditation P) (seeker P)
    (departure P) := by
  apply @Ch08.Textual.mk (world P) (knowledge P) (meditation P) (seeker P) (departure P)
  case bg_8_6 =>
    intro p x t _ h
    refine ⟨trivial, ?_⟩
    cases x
    · exact destined_arrives P h
    · exact ⟨t, P.le_refl t, trivial⟩
  case bg_8_8 =>
    exact fun _ t h => destined_arrives P (h t (P.le_refl t)).2
  case bg_8_13 => exact fun _ _ h => destined_reaches P (@Ch08.DepartsInYoga.mind (world P) (meditation P) (departure P) _ _ h)
  case bg_8_14 =>
    exact fun _ t h => destined_arrives P (h t (P.le_refl t)).2
  case bg_8_16_worlds =>
    intro w all
    obtain ⟨p, t, h⟩ := P.someone_reborn
    refine all p t ?_ ((returns_iff P p t).2 h)
    cases w <;> trivial
  case bg_8_16 => exact arrived_no_return P
  case bg_8_17 =>
    exact fun t => ⟨P.recurs t false, let ⟨t', l, h⟩ := P.recurs t true
      ⟨t', l, fun h' : P.phase t' = false => nomatch h.symm.trans h'⟩⟩
  case bg_8_18_emerge => exact fun _ _ _ => rfl
  case bg_8_18_dissolve =>
    intro e t t' _ (n : P.phase t' = false)
    refine ⟨⟨rfl, n⟩, ?_⟩
    cases e
    · exact id
    · exact fun h : P.phase t' = true => nomatch h.symm.trans n
    · exact fun h : P.phase t' = true => nomatch h.symm.trans n
  case bg_8_19 =>
    intro p t h
    obtain ⟨t', l, h'⟩ := P.recurs t true
    exact ⟨t', l, (fun n : P.phase t' = false => nomatch h'.symm.trans n),
      _, P.lost_embodied (Classical.not_not.1 h), rfl⟩
  case bg_8_20 => exact fun _ => .inl rfl
  case bg_8_21 => exact goal_no_return P
  case bg_8_24 => exact fun _ t h _ => ⟨t, P.le_refl t, h⟩
  case bg_8_25 =>
    rintro p t _ (⟨⟨⟩, _⟩ | ⟨_, h, e⟩)
    obtain ⟨t', l, n⟩ := (returns_iff P p t).2 ⟨P.lost_embodied h, P.lost_reborn h e⟩
    exact ⟨t, t', P.le_refl t, l, h, n⟩
  case bg_8_26_bright =>
    rintro p t (⟨_, h⟩ | ⟨⟨⟩, _⟩) n
    have ⟨_, _, l, n⟩ := (returns_iff P p t).1 n
    exact n (P.freed_not_reborn h l)
  case bg_8_26_dark =>
    rintro p t (⟨⟨⟩, _⟩ | ⟨_, h, e⟩)
    exact (returns_iff P p t).2 ⟨P.lost_embodied h, P.lost_reborn h e⟩
  case bg_8_27 => exact fun _ _ _ h => h
  case bg_8_28 => exact fun _ _ _ h => P.reaches h

theorem interp₈ : @Ch08.Interp (world P) (seeker P) (departure P) :=
  @Ch08.Interp.mk (world P) (seeker P) (departure P) (fun _ _ h => h)

/-- At life's end the lost are born again. -/
theorem dying_returns {p : Pers} {t : P.T} (h : P.lost p t) (e : (world P).AtLifesEnd p t) :
    @Ch08.Returns (world P) p t :=
  (returns_iff P p t).2 ⟨P.lost_embodied h, P.lost_reborn h (e.resolve_left fun n => n h)⟩

theorem textual₉ : @Ch09.Textual (world P) (devotion P) (action P) (knowledge P) (meditation P)
    (seeker P) (departure P) (immanence P) := by
  apply @Ch09.Textual.mk (world P) (devotion P) (action P) (knowledge P) (meditation P) (seeker P)
    (departure P) (immanence P)
  case bg_9_3 => exact fun _ _ e h => dying_returns P (not_destined_lost P h) e
  case bg_9_4 => exact fun _ h => h
  case bg_9_5_dwell => exact fun _ h => h
  case bg_9_5_sustain => exact fun _ => trivial
  case bg_9_7_return => exact fun _ _ n => n
  case bg_9_7_project =>
    exact fun t _ => let ⟨t', l, h⟩ := P.recurs t true
      ⟨t', l, (fun h' : P.phase t' = false => nomatch h.symm.trans h'), .inr (.inl ⟨rfl, rfl⟩)⟩
  case bg_9_9 => exact fun _ => P.krishna_never_lost
  case bg_9_12 => exact fun _ _ h x => h (P.turned_destined x)
  case bg_9_13 =>
    exact fun _ _ d => ⟨@Ch07.SoleDevotion.mk (world P) (devotion P) (seeker P) _ _ d fun n => n d, d⟩
  case bg_9_14 => exact fun _ _ d => d
  case bg_9_15 => exact fun _ _ _ d => d
  case bg_9_21 =>
    intro p t e h
    have ⟨t', l, n⟩ := dying_returns P h.1 e
    exact ⟨t, t', P.le_refl t, l, trivial, n⟩
  case bg_9_22 =>
    exact fun _ _ h t' l => @Ch07.SoleDevotion.devoted (world P) (devotion P) (seeker P) _ _ (h t' l).1
  case bg_9_23 => exact fun _ _ h _ => h
  case bg_9_25 => exact fun _ _ t _ => ⟨t, P.le_refl t, trivial⟩
  case bg_9_26 => exact fun _ _ _ d _ => d
  case bg_9_28 =>
    intro t o
    obtain ⟨u, l, h⟩ := o .work (.inl rfl) t (P.le_refl t)
    exact ⟨u, l, fun b => h b.1, P.arrives h⟩
  case bg_9_29_impartial => exact fun _ _ => ⟨id, id⟩
  case bg_9_29_mutual => exact fun _ _ d => ⟨d, d⟩
  case bg_9_30 =>
    exact fun _ _ _ d => @Ch07.SoleDevotion.devoted (world P) (devotion P) (seeker P) _ _ d
  case bg_9_31_peace =>
    intro p t _ d
    obtain ⟨u, l, n⟩ :=
      @Ch07.SoleDevotion.devoted (world P) (devotion P) (seeker P) _ _ d t (P.le_refl t)
    exact ⟨u, l, n, fun _ l' => P.freed_for_good n l'⟩
  case bg_9_31_devotee => exact fun _ _ d _ l n => n (d.later l)
  case bg_9_32 => exact fun _ _ h => destined_reaches P (P.turned_destined h)

theorem textual₁₀ : @Ch10.Textual (world P) (devotion P) (knowledge P) (renunciation P)
    (meditation P) (immanence P) (vibhuti P) := by
  apply @Ch10.Textual.mk (world P) (devotion P) (knowledge P) (renunciation P) (meditation P)
    (immanence P) (vibhuti P)
  case bg_10_3 => exact fun _ _ h => h
  case bg_10_3_sins => exact fun _ _ h s => h s.1
  case bg_10_5 => exact fun _ => trivial
  case bg_10_7 =>
    exact fun _ t h => let ⟨u, l, n⟩ := h t (P.le_refl t); ⟨u, l, fun _ l' => P.freed_for_good n l'⟩
  case bg_10_2_alone => exact fun _ _ h => h
  case bg_10_8 => exact fun _ _ d => d
  case bg_10_9 => exact fun _ _ d => ⟨d, d⟩
  case bg_10_10_given => exact fun _ t d => d t (P.le_refl t) t (P.le_refl t)
  case bg_10_10_leads => exact fun _ _ h => P.arrives h
  case bg_10_11_lamp => exact fun _ t d => d t (P.le_refl t) t (P.le_refl t)
  case bg_10_11_darkness => exact fun _ _ h _ l => P.freed_for_good h l
  case bg_10_41 => exact fun _ _ => trivial
  case bg_10_42 => exact fun _ _ _ => trivial

/-- At the earlier moment, when Arjuna had another body, he was lost. -/
theorem arjuna_was_lost : P.lost .arjuna P.earlier :=
  Classical.byContradiction fun n => P.earlier_body (P.freed_not_reborn n P.earlier_le).symm

theorem sole_devotion {p : Pers} {t : P.T} (d : Destined P p t) :
    @Ch07.SoleDevotion (world P) (devotion P) (seeker P) p t :=
  @Ch07.SoleDevotion.mk (world P) (devotion P) (seeker P) _ _ d (fun n => n d)

theorem textual₁₁ : @Ch11.Textual (world P) (devotion P) (seeker P) (vision P) := by
  apply @Ch11.Textual.mk (world P) (devotion P) (seeker P) (vision P)
  case bg_11_8 => exact fun _ _ d => d
  case bg_11_24 =>
    exact ⟨P.earlier, P.arjuna_destined, arjuna_was_lost P, fun n => n (arjuna_was_lost P)⟩
  case bg_11_32 => exact fun _ h => ⟨P.now, h, rfl⟩
  case bg_11_34_slain => exact ⟨.stranger, rfl⟩
  case bg_11_34_conquers =>
    exact fun t f => ⟨t, P.le_refl t, by
      rcases f with h | ⟨h, _⟩ | h
      · exact nomatch h
      · exact nomatch h
      · exact h⟩
  case bg_11_53 => exact fun _ t d => ⟨t, P.le_refl t, sole_devotion P d⟩
  case bg_11_54_known => exact fun _ t d =>
    @Ch07.SoleDevotion.devoted (world P) (devotion P) (seeker P) _ _ d t (P.le_refl t)

/-- In this world the steps of 12.8–10 lead everyone who takes them where they led Arjuna. -/
theorem ladder (p : Pers) :
    @Ch12.Ladder (world P) (action P) (meditation P) (devotee P) p :=
  @Ch12.Ladder.mk (world P) (action P) (meditation P) (devotee P) p
    (fun t m => ⟨t, P.le_refl t, m⟩)
    (fun t o => o .work (.inl rfl) t (P.le_refl t))

theorem textual₁₂ : @Ch12.Textual (world P) (devotion P) (action P) (knowledge P) (renunciation P)
    (meditation P) (seeker P) (devotee P) := by
  apply @Ch12.Textual.mk (world P) (devotion P) (action P) (knowledge P) (renunciation P) (meditation P)
    (seeker P) (devotee P)
  case bg_12_2 => exact fun _ _ d _ _ => d
  case bg_12_4 => exact fun _ _ h => P.arrives <|
    (@Ch12.UnmanifestMeditator.controlled (world P) (renunciation P) (devotee P) _ _ h)
  case bg_12_5 => exact fun _ _ h => P.reaches <|
    (@Ch12.UnmanifestMeditator.controlled (world P) (renunciation P) (devotee P) _ _ h)
  case bg_12_7 =>
    intro p t h
    obtain ⟨u, l, n⟩ := @Ch12.AbsorbedInKrishna.mind (world P) (devotion P) (action P)
      (meditation P) (seeker P) _ _ h t (P.le_refl t)
    exact ⟨u, l, n, n⟩
  case bg_12_8 =>
    exact @Ch12.Ladder.mind (world P) (action P) (meditation P) (devotee P) _ (ladder P .arjuna)
  case bg_12_10 =>
    exact @Ch12.Ladder.works (world P) (action P) (meditation P) (devotee P) _ (ladder P .arjuna)
  case bg_12_12_knowledge => simp [Ch12.DevoteeVocab.Surpasses]
  case bg_12_12_meditation => simp [Ch12.DevoteeVocab.Surpasses]
  case bg_12_12_renunciation => simp [Ch12.DevoteeVocab.Surpasses]
  case bg_12_12_peace =>
    exact fun _ _ h => @Ch12.RenouncesResults.controlled (world P) (meditation P) _ _ h
  case bg_12_14 =>
    exact fun _ _ h => @Ch12.FriendOfAll.devoted (world P) (devotion P) (meditation P) (devotee P) _ _ h
  case bg_12_15 => exact fun _ _ h => .of_freed (@Ch12.Untroubled.fearless (world P) (devotee P) _ _ h)
  case bg_12_16 => exact fun _ _ h => @Ch12.Detached.devoted (world P) (devotion P) (devotee P) _ _ h
  case bg_12_17 =>
    exact fun _ _ h => @Ch12.BeyondGoodAndBad.devoted (world P) (devotion P) (devotee P) _ _ h
  case bg_12_19 =>
    exact fun _ _ h => @Ch12.SameToAll.devoted (world P) (devotion P) (renunciation P) (devotee P) _ _ h
  case bg_12_20 => exact fun _ _ d _ _ => ⟨d, d⟩

theorem interp₁₂ : @Ch12.Interp (world P) (action P) (meditation P) (devotee P) :=
  @Ch12.Interp.mk (world P) (action P) (meditation P) (devotee P) fun _ => ladder P

/-- The freed are not born again. -/
theorem freed_no_return {p : Pers} {t : P.T} (h : ¬ P.lost p t) : ¬ @Ch08.Returns (world P) p t :=
  fun n => let ⟨_, _, l, x⟩ := (returns_iff P p t).1 n
    x (P.freed_not_reborn h l)

theorem textual₁₃ : @Ch13.Textual (world P) (devotion P) (knowledge P) (renunciation P) (meditation P) (seeker P)
    (devotee P) (field P) (knower P) := by
  apply @Ch13.Textual.mk (world P) (devotion P) (knowledge P) (renunciation P) (meditation P) (seeker P) (devotee P)
    (field P) (knower P)
  case bg_13_2_field => exact fun _ => trivial
  case bg_13_2_knower => exact fun p _ t w => .inr ⟨p, t, w, rfl⟩
  case bg_13_3 => exact fun _ => .inl rfl
  case bg_13_3_knowledge => exact fun _ _ h => h
  case bg_13_7 => exact fun _ => trivial
  case bg_13_12 => exact fun _ _ h =>
    @Ch13.MarksOfKnowledge.controlled (world P) (devotion P) (seeker P) (devotee P) (knower P) _ _ h
  case bg_13_13 => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_13_20_born => exact fun _ => trivial
  case bg_13_22_experiences => exact fun p _ t _ => ⟨P.mood p t, rfl⟩
  case bg_13_22_cause => exact fun _ _ e =>
    ⟨fun n => Classical.byContradiction fun h => freed_no_return P h n, fun h => dying_returns P h e⟩
  case bg_13_24 => exact fun _ _ h _ l => freed_no_return P (P.freed_for_good h l)
  case bg_13_25_meditation =>
    exact let ⟨p, t, _, n⟩ := P.someone_free; ⟨p, t, fun _ l => (Destined.of_freed n).later l, t, P.le_refl t, n⟩
  case bg_13_25_sankhya => exact let ⟨p, t, _, n⟩ := P.someone_free; ⟨p, t, n, t, P.le_refl t, n⟩
  case bg_13_25_karma => exact let ⟨p, t, _, n⟩ := P.someone_free; ⟨p, t, karma_yoga P p t n, t, P.le_refl t, n⟩
  case bg_13_26 => exact fun _ t h => h t (P.le_refl t)
  case bg_13_29_injury => exact fun _ _ d n => n d
  case bg_13_29_goal => exact fun _ _ d => destined_reaches P d
  case bg_13_31 => exact fun _ _ h => h
  case bg_13_32_acts => exact fun _ _ _ h => h
  case bg_13_32_tainted => exact fun _ _ h => h
  case bg_13_34 => exact fun _ _ h => h
  case bg_13_35_distinct => exact fun _ h => h

theorem interp₁₃ : @Ch13.Interp (world P) (knower P) := @Ch13.Interp.mk (world P) (knower P) fun _ _ h => h

/-- Chapter 14, for any word `K` for the knower that agrees with `knower P` in what chapter 14 says of immortality. -/
theorem textual₁₄_of (K : @Ch13.KnowerVocab (world P))
    (i : ∀ p t, ¬ P.lost p t → @Ch13.Immortal (world P) K p t) :
    @Ch14.Textual (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (seeker P) (departure P)
      (devotee P) K (quality P) := by
  apply @Ch14.Textual.mk (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (seeker P)
    (departure P) (devotee P) K (quality P)
  case bg_14_2_pain => exact fun _ _ _ k l _ _ l' _ _ => P.freed_for_good (P.freed_for_good k l) l'
  case bg_14_5 => exact fun _ _ _ _ n => ⟨_, Classical.not_not.1 n, rfl⟩
  case bg_14_6 => exact fun _ _ h => ⟨h.1, h.1⟩
  case bg_14_7 => exact fun _ _ h => ⟨.battle, h.1⟩
  case bg_14_8 => exact fun _ _ h => ⟨h.1, h.1, h.1⟩
  case bg_14_9 => exact fun _ _ _ n h => ⟨Classical.not_not.1 n, h⟩
  case bg_14_10 => exact fun _ _ _ _ h n h' => n (h'.trans h.symm)
  case bg_14_11 => exact fun _ _ h => h
  case bg_14_12 => exact fun _ _ _ e h => e.trans h
  case bg_14_13 => exact fun _ _ _ e h => e.trans h
  case bg_14_17_sattva => exact fun _ _ h => h
  case bg_14_17_tamas => exact fun _ _ n _ => Classical.not_not.1 n
  case bg_14_16 => exact fun _ t n _ => ⟨t, P.le_refl t, Classical.not_not.1 n⟩
  case bg_14_14 => exact fun _ t _ _ _ => ⟨t, P.le_refl t, trivial⟩
  case bg_14_15_rajas => exact fun _ _ e n _ =>
    let ⟨t', l, b⟩ := dying_returns P (Classical.not_not.1 n) e; ⟨t', l, b, trivial⟩
  case bg_14_15_tamas => exact fun _ _ e n _ =>
    let ⟨t', l, b⟩ := dying_returns P (Classical.not_not.1 n) e; ⟨t', l, b, trivial⟩
  case bg_14_18 => exact fun _ _ t _ _ _ => ⟨t, P.le_refl t, trivial⟩
  case bg_14_19 => exact fun _ _ h => P.arrives <|
    (@Ch14.SeesBeyond.knows_beyond (world P) (action P) (quality P) _ _ h)
  case bg_14_20_free => exact fun _ _ h => h
  case bg_14_20_sorrow => exact fun _ _ h => h
  case bg_14_20_immortal => exact i
  case bg_14_25 => exact fun _ _ h =>
    @Ch14.MarksOfBeyond.unshaken (world P) (action P) (renunciation P) (devotee P) (quality P) _ _ h
  case bg_14_26 => exact fun _ t d =>
    let ⟨u, l, n⟩ := @Ch07.SoleDevotion.devoted (world P) (devotion P) (seeker P) _ _ d t (P.le_refl t)
    ⟨u, l, n, n⟩

theorem textual₁₄ : @Ch14.Textual (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (seeker P)
    (departure P) (devotee P) (knower P) (quality P) :=
  textual₁₄_of P (knower P) fun _ _ h => h

theorem interp₁₄ : @Ch14.Interp (world P) (knower P) (quality P) :=
  @Ch14.Interp.mk (world P) (knower P) (quality P) fun _ _ _ h => h.1

theorem textual₁₅ : @Ch15.Textual (world P) (devotion P) (action P) (meditation P) (seeker P) (knower P) (supreme P) := by
  apply @Ch15.Textual.mk (world P) (devotion P) (action P) (meditation P) (seeker P) (knower P) (supreme P)
  case bg_15_1 => exact fun _ _ h => h
  case bg_15_4 => exact fun _ _ n h => ⟨n, fun x => h false ⟨x, P.wants_first⟩⟩
  case bg_15_4_refuge => exact fun _ _ h => h.1
  case bg_15_5 => exact fun _ _ h => P.reaches <|
    (@Ch15.MarksOfUndeluded.undeluded (world P) (knower P) _ _ h)
  case bg_15_7 => exact fun _ _ => trivial
  case bg_15_8 => exact fun _ _ _ _ _ ⟨_, w, n⟩ e => n ⟨w.1, e.symm.trans w.2⟩
  case bg_15_9 => exact fun _ _ _ h => ⟨.eye, h, rfl⟩
  case bg_15_10_deluded => exact fun _ _ h n => n h
  case bg_15_10_eye => exact fun _ _ h => h
  case bg_15_11_yogis => exact fun _ _ _ h => h
  case bg_15_11_unprepared => exact fun _ _ h n => n h
  case bg_15_15 => exact fun _ => trivial
  case bg_15_15_vedas => exact P.krishna_never_lost
  case bg_15_16 => exact fun _ => rfl
  case bg_15_17_krishna => exact ⟨rfl, rfl⟩
  case bg_15_17_other =>
    rintro (a | b | c) h
    · exact ⟨fun x => (nomatch x.1), fun x => (nomatch x.1)⟩
    · exact nomatch h
    · exact nomatch h
  case bg_15_18_mutable => exact ⟨rfl, nofun⟩
  case bg_15_18_immutable => exact ⟨rfl, nofun⟩
  case bg_15_19_all => exact fun _ _ _ h => h
  case bg_15_19_adores => exact fun _ _ _ h => .of_freed h
  case bg_15_20 => exact fun _ t h => let ⟨u, l, n⟩ := h t (P.le_refl t); ⟨u, l, n, fun _ x => n x.1⟩

theorem interp₁₅ (r : P.OneGoal) : @Ch15.Interp (world P) (knowledge P) (meditation P) :=
  @Ch15.Interp.mk (world P) (knowledge P) (meditation P) r

theorem shows_divine {E : Pers → Deed → Prop} {C : Pers → P.T → Prop} {p : Pers} {t : P.T} (h : ¬ P.lost p t) (q : Ch16.DivineQuality) :
    @Ch16.ShowsDivine (world P) (devotee P) (knower P) (natureOf P E C) p t q := by
  cases q <;> exact h

theorem shows_demoniac {E : Pers → Deed → Prop} {C : Pers → P.T → Prop} {p : Pers} {t : P.T} (h : P.lost p t) (v : Ch16.DemoniacQuality) :
    @Ch16.ShowsDemoniac (world P) (renunciation P) (knower P) (natureOf P E C) p t v := by
  cases v <;> first | exact h | exact fun n => n h

/-- Chapter 16, for any scripture that enjoins on Arjuna nothing but the battle and ordinary work, whoever has cast it aside. -/
theorem textual₁₆_of (E : Pers → Deed → Prop) (C : Pers → P.T → Prop) (i : ∀ a, E .arjuna a → a = .battle ∨ a = .work) :
    @Ch16.Textual (world P) (action P) (knowledge P) (renunciation P) (meditation P) (devotee P) (knower P) (natureOf P E C) := by
  apply @Ch16.Textual.mk (world P) (action P) (knowledge P) (renunciation P) (meditation P) (devotee P) (knower P) (natureOf P E C)
  case bg_16_3 => exact fun _ t h q => let ⟨u, l, n⟩ := h t (P.le_refl t); ⟨u, l, shows_divine P n q⟩
  case bg_16_4 => exact fun _ t h v => ⟨t, P.le_refl t, shows_demoniac P h v⟩
  case bg_16_5 => simp [Ch16.NatureVocab.MeantFor]
  case bg_16_5_demoniac => simp [Ch16.NatureVocab.MeantFor]
  case bg_16_5_arjuna => exact Destined.later P.arjuna_destined P.earlier_le
  case bg_16_7_knows => exact fun _ _ h n => n (P.unturned h).1
  case bg_16_7_lacks => exact fun _ _ h => ⟨fun n => n (P.unturned h).1, fun n => n (P.unturned h).1, fun n => n (P.unturned h).1⟩
  case bg_16_10_desire => exact fun _ _ h => ⟨false, (P.unturned h).1, (P.unturned h).2, P.wants_first⟩
  case bg_16_10_notions => exact fun _ _ h => ⟨fun n => n (P.unturned h).1, fun n => n (P.unturned h).1, (P.unturned h).1⟩
  case bg_16_15 => exact fun _ _ h => (P.unturned h).1
  case bg_16_16_engrossed => exact fun _ _ h => (P.unturned h).1
  case bg_16_16_hell => exact fun _ _ e h => ⟨h, e.resolve_left fun n => n (P.unturned h).1⟩
  case bg_16_18_resort => exact fun _ _ h => ⟨(P.unturned h).1, (P.unturned h).1⟩
  case bg_16_18_hate => exact fun _ _ h => ⟨h, (P.unturned h).1⟩
  case bg_16_19 => exact fun p _ e h =>
    let x := (P.unturned h).1
    let ⟨t', l, b⟩ := dying_returns P x e
    ⟨⟨h, e.resolve_left fun n => n x⟩, t', l, b, P.lost_embodied x⟩
  case bg_16_20 => exact fun _ t _ _ h _ => ⟨t, P.le_refl t, h⟩
  case bg_16_21_gate => exact fun _ _ h => ⟨.greed, P.unturned_greedy h.1 (P.unturned h.1).1⟩
  case bg_16_21_greed => exact fun _ t h => ⟨t, P.le_refl t, P.greedy_lost h⟩
  case bg_16_21_ought => exact fun _ _ _ h => h
  case bg_16_22_good => exact fun _ t h => h t (P.le_refl t) .anger
  case bg_16_22_goal => exact fun _ _ _ h => P.reaches h
  case bg_16_23 => exact fun _ _ _ ⟨_, d⟩ n => n d.1
  case bg_16_24_enjoined => exact fun a _ h _ => (i a h).elim (fun e => .inr ⟨rfl, e⟩) .inl
  case bg_16_24_forbidden => rintro _ _ ⟨_, rfl⟩ (h | ⟨_, h⟩) <;> exact nomatch h

theorem textual₁₆ : @Ch16.Textual (world P) (action P) (knowledge P) (renunciation P) (meditation P) (devotee P) (knower P) (nature P) :=
  textual₁₆_of P _ _ fun _ h => h.2

theorem interp₁₆ : @Ch16.Interp (world P) (seeker P) (nature P) := @Ch16.Interp.mk (world P) (seeker P) (nature P) fun _ _ => Iff.rfl

/-- Chapter 17, for any scripture and whoever has cast it aside, for any kinds of faith, and for any word `K` for the knower whose marks agree with `knower P`. -/
theorem textual₁₇_of (K : @Ch13.KnowerVocab (world P)) (k : ∀ p m t, @Ch13.HasMark (world P) K p m t ↔ ¬ P.lost p t)
    (E : Pers → Deed → Prop) (C : Pers → P.T → Prop) (F : Pers → P.T → Guna) :
    @Ch17.Textual (world P) (knowledge P) (renunciation P) (departure P) (devotee P) K (natureOf P E C) (faithOf P F) := by
  apply @Ch17.Textual.mk (world P) (knowledge P) (renunciation P) (departure P) (devotee P) K (natureOf P E C) (faithOf P F)
  case bg_17_2 => exact fun p _ t _ => ⟨F p t, rfl⟩
  case bg_17_4 => exact fun _ _ _ _ f h => h.2.trans f.symm
  case bg_17_6_torments => exact fun _ _ h => have x := @Ch17.HarshAscetic.austerity (world P) (renunciation P) K (natureOf P E C) (faithOf P F) _ _ h; ⟨x, x⟩
  case bg_17_6_resolve => exact fun _ _ h => @Ch17.HarshAscetic.austerity (world P) (renunciation P) K (natureOf P E C) (faithOf P F) _ _ h
  case bg_17_7 => exact fun _ _ _ h => h
  case bg_17_18 =>
    intro p q t h
    obtain ⟨t', l, x, n⟩ := P.lost_sins <|
      @Ch17.RajasicAusterity.for_honor (world P) (renunciation P) (devotee P) K (natureOf P E C) (faithOf P F) _ _ _ h
    refine ⟨t', l, ?_⟩
    cases q
    case rectitude => exact fun y => (k _ _ _).1 y x
    case nonInjury => exact fun y => (k _ _ _).1 y x
    case purity => exact fun y => y x
    case truthfulSpeech => exact fun y => y x
    case study => exact fun y => y x
    case serenity => exact fun y => y x
    case silence => exact fun y => y x
    case selfRestraint => exact fun y => y x
    all_goals exact fun y => nomatch n.symm.trans (y x)
  case bg_17_24 => exact fun _ _ _ _ _ _ _ => trivial
  case bg_17_25 =>
    intro p a t m i _
    have e : a = .work := i.elim id fun i => i.elim id fun ⟨_, e⟩ => e
    exact ⟨trivial, fun s => nomatch (s.2 e).symm.trans (m s.1)⟩
  case bg_17_27_steadfast => exact fun _ _ _ _ _ f => f
  case bg_17_27_meant => exact fun _ _ _ _ _ f => f
  case bg_17_28_asat => exact fun _ _ _ _ n => n
  case bg_17_28_avail => exact fun _ _ _ _ n _ => n

theorem textual₁₇ :
    @Ch17.Textual (world P) (knowledge P) (renunciation P) (departure P) (devotee P) (knower P) (nature P) (faith P) :=
  textual₁₇_of P _ (fun _ _ _ => Iff.rfl) _ _ _

/-- Chapter 18, for any scripture, any kinds of faith and any moment `u` at which Arjuna answers and is free, and for any word `K` for the knower. -/
theorem textual₁₈_of (K : @Ch13.KnowerVocab (world P)) (E : Pers → Deed → Prop) (C : Pers → P.T → Prop) (F : Pers → P.T → Guna) {u : P.T}
    (l : P.le P.now u) (n : ¬ P.lost .arjuna u) :
    @Ch18.Textual (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (meditation P) (seeker P) (devotee P) K (quality P)
      (natureOf P E C) (faithOf P F) (renounceOf P u) := by
  apply @Ch18.Textual.mk (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (meditation P) (seeker P) (devotee P) K (quality P)
      (natureOf P E C) (faithOf P F) (renounceOf P u)
  case bg_18_5_ought => exact fun _ _ _ _ o => o
  case bg_18_5_purify => exact fun _ _ t e _ _ => ⟨t, P.le_refl t, e⟩
  case bg_18_7 => exact fun _ _ _ _ o => o
  case bg_18_8 => exact fun _ _ _ h x => x (@Ch18.RajasicTyaga.fear (world P) (renounceOf P u) _ _ _ h)
  case bg_18_10 => exact fun _ _ _ _ _ d => ⟨fun _ => d, fun _ => d⟩
  case bg_18_12_accrues =>
    exact fun p t _ h => ⟨t, .mixed, P.le_refl t, Classical.byContradiction fun x => h fun _ s => x s.1⟩
  case bg_18_12_never => exact fun _ _ _ h _ _ l' => P.freed_for_good (free_of_results h) l'
  case bg_18_14 => exact fun _ _ _ _ _ => trivial
  case bg_18_16 => exact fun _ _ h x => x h
  case bg_18_17_kills => exact fun _ _ _ h _ _ => h
  case bg_18_17_bound => exact fun _ _ h _ b => h b.1
  case bg_18_40 => exact fun _ _ _ _ _ => trivial
  case bg_18_41 => exact fun _ _ h => h
  case bg_18_45 => exact fun _ _ t _ d => d t (P.le_refl t)
  case bg_18_46 => exact fun _ _ t _ _ d => d t (P.le_refl t)
  case bg_18_47_niyata => exact fun _ _ h => .inr h
  case bg_18_47 => exact fun _ _ _ s _ h => h.2.2 s
  case bg_18_48 => exact fun _ => trivial
  case bg_18_50 => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_18_53 => exact fun _ _ h => @Ch18.WayToBrahman.dispassion (world P) (meditation P) K (natureOf P E C) (renounceOf P u) _ _ h
  case bg_18_54_becomes => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_18_54_serene => exact fun _ _ h => h
  case bg_18_54_same => exact fun _ _ h => h
  case bg_18_54_devotion => exact fun _ t h => ⟨t, P.le_refl t, @Ch18.SupremeDevotion.mk (world P) (devotion P) (renounceOf P u) _ _ (.of_freed h) h⟩
  case bg_18_56 => exact fun _ _ _ r l' _ => Destined.later (P.turned_destined r) l'
  case bg_18_58_crosses => exact fun t d => let ⟨v, l', f⟩ := d t (P.le_refl t); ⟨v, l', f, .of_freed f⟩
  case bg_18_58_ruin => exact fun t h => ⟨t, P.le_refl t, h⟩
  case bg_18_59 => exact fun t _ _ => let ⟨v, l', e⟩ := P.recurs t true; ⟨v, l', .inr (.inr ⟨rfl, rfl, fun _ => .inl e⟩), e⟩
  case bg_18_61 => exact fun _ _ _ _ => trivial
  case bg_18_62 => exact fun _ t r => P.turned_destined r t (P.le_refl t)
  case bg_18_63 => rfl
  case bg_18_64 => exact fun t l' => P.arjuna_destined t (P.le_trans P.earlier_le l')
  case bg_18_66 => exact fun t _ r _ => let ⟨v, l', f⟩ := P.turned_destined r t (P.le_refl t); ⟨v, l', f, free_of_sin P f⟩
  case bg_18_71 => exact fun _ t _ _ _ => ⟨t, P.le_refl t, trivial⟩
  case bg_18_73_after => exact l
  case bg_18_73_undeluded => exact n
  case bg_18_73_memory => exact n
  case bg_18_73_no_doubt => exact n
  case bg_18_73_grace => exact .of_freed n
  case bg_18_73_fights => exact ⟨u, P.le_refl u, .inr (.inr ⟨rfl, rfl, fun x => absurd x n⟩)⟩

theorem textual₁₈ : @Ch18.Textual (world P) (devotion P) (gunas P) (action P) (knowledge P) (renunciation P) (meditation P) (seeker P) (devotee P) (knower P)
    (quality P) (nature P) (faith P) (renounce P) :=
  let h := Classical.choose_spec (free_later P); textual₁₈_of P _ _ _ _ h.1 h.2

theorem interp₁₈ : @Ch18.Interp (world P) (renounce P) := @Ch18.Interp.mk (world P) (renounce P) (.inr ⟨rfl, rfl⟩)

/-! ## Instances -/

theorem parity_recurs (n : Nat) (b : Bool) : ∃ m, n ≤ m ∧ (m % 2 == 1) = b := by
  by_cases h : (n % 2 == 1) = b
  · exact ⟨n, Nat.le_refl n, h⟩
  · refine ⟨n + 1, Nat.le_succ n, ?_⟩
    have : n % 2 = 0 ∨ n % 2 = 1 := by omega
    rcases this with e | e
    · have : (n + 1) % 2 = 1 := by omega
      cases b <;> simp_all
    · have : (n + 1) % 2 = 0 := by omega
      cases b <;> simp_all

/-- Time as the natural numbers, alternating phase at each step. Arjuna is lost at
moments 0 to 2 and free from 3 on. He dies at 0 and is born again at 1, and keeps that body: so he is
freed in the same life in which he was still lost. The stranger is always lost and dies again and
again. -/
@[reducible] def line (A : Type) (s : Pers → A) : Params where
  T := Nat
  start := 0
  le := (· ≤ ·)
  le_refl := Nat.le_refl
  le_trans := Nat.le_trans
  phase := fun n => n % 2 == 1
  recurs := parity_recurs
  A := A
  selfOf := s
  lost := fun p n => (p = .arjuna ∧ n < 3) ∨ p = .stranger
  freed_for_good := fun h l h' => h (h'.imp (fun e => ⟨e.1, Nat.lt_of_le_of_lt l e.2⟩) id)
  krishna_never_lost := fun _ => by simp
  someone_free := ⟨.sage, 0, nofun, by simp⟩
  someone_lost := ⟨.arjuna, 0, .inl ⟨rfl, by decide⟩, rfl⟩
  lost_sins := by
    rintro p n (⟨rfl, h⟩ | rfl)
    · exact ⟨2, by omega, .inl ⟨rfl, by decide⟩, rfl⟩
    · obtain ⟨m, l, h⟩ := parity_recurs n false
      exact ⟨m, l, .inr rfl, h⟩
  embodied := fun p => p ≠ .krishna
  arjuna_embodied := nofun
  lost_embodied := by rintro p t (⟨rfl, _⟩ | rfl) <;> exact nofun
  bodyOf := fun p n => match p with
    | .arjuna => decide (1 ≤ n)
    | .stranger => n % 2 == 1
    | _ => true
  dying := fun p n => (p = .arjuna ∧ n = 0) ∨ p = .stranger
  lost_reborn := by
    rintro p n _ (⟨rfl, rfl⟩ | rfl)
    · exact ⟨1, by decide, by decide⟩
    · obtain ⟨m, l, h⟩ := parity_recurs n (!(n % 2 == 1))
      exact ⟨m, l, by simp only [h]; cases (n % 2 == 1) <;> simp⟩
  someone_reborn := ⟨.arjuna, 0, nofun, 1, by decide, by decide⟩
  freed_not_reborn := by
    intro p t t' h l
    cases p
    case arjuna =>
      have a : 3 ≤ t := Nat.le_of_not_lt fun x => h (.inl ⟨rfl, x⟩)
      have b : 3 ≤ t' := Nat.le_trans a l
      have a : 1 ≤ t := by omega
      have b : 1 ≤ t' := by omega
      simp [a, b]
    all_goals simp_all
  mood := fun p n => match p with
    | .arjuna => if n < 3 then .rajas else .sattva
    | .stranger => .rajas
    | _ => .sattva
  mood_sin := by rintro p n (⟨rfl, h⟩ | rfl) _ <;> simp_all
  turned := fun p _ => p ≠ .stranger
  turned_destined := fun {p _} h (t : Nat) _ => by
    refine ⟨(t + 3 : Nat), Nat.le_add_right t 3, ?_⟩
    rintro (⟨_, x⟩ | x)
    · exact absurd x (Nat.not_lt.2 (Nat.le_add_left 3 t))
    · exact h x
  unturned := fun {p _} h => by
    obtain rfl := Classical.not_not.1 h
    exact ⟨.inr rfl, rfl⟩
  arrived := fun p n => ¬ ((p = .arjuna ∧ n < 3) ∨ p = .stranger)
  arrives := fun h => ⟨_, Nat.le_refl _, h⟩
  arrived_unborn := by
    intro p t t' h l
    cases p
    case arjuna =>
      have a : 3 ≤ t := Nat.le_of_not_lt fun x => h (.inl ⟨rfl, x⟩)
      have a' : 1 ≤ t := by omega
      have b : 1 ≤ t' := Nat.le_trans a' l
      simp [a', b]
    all_goals simp_all
  atGoal := fun p n => ¬ ((p = .arjuna ∧ n < 3) ∨ p = .stranger)
  reaches := fun h => ⟨_, Nat.le_refl _, h⟩
  atGoal_unborn := by
    intro p t t' h l
    cases p
    case arjuna =>
      have a : 3 ≤ t := Nat.le_of_not_lt fun x => h (.inl ⟨rfl, x⟩)
      have a' : 1 ≤ t := by omega
      have b : 1 ≤ t' := Nat.le_trans a' l
      simp [a', b]
    all_goals simp_all
  now := 3
  earlier := 0
  earlier_le := by decide
  earlier_phase := by decide
  earlier_body := by decide
  arjuna_destined := fun t' _ => ⟨(t' + 3 : Nat), Nat.le_add_right t' 3, by
    rintro (⟨_, x⟩ | x)
    · exact absurd x (Nat.not_lt.2 (Nat.le_add_left 3 t'))
    · exact nomatch x⟩

/-- Two wheels of time, one after the other: `(false, _)` comes before `(true, _)`. Arjuna is
lost, and reborn, in the first and freed in the second. The stranger is always lost. -/
@[reducible] def twoEras (A : Type) (s : Pers → A) : Params where
  T := Bool × Bool
  start := (false, false)
  le := fun a b => a.1 = true → b.1 = true
  le_refl := fun _ => id
  le_trans := fun f g => g ∘ f
  phase := fun t => t.2
  recurs := fun t b => ⟨(t.1, b), id, rfl⟩
  A := A
  selfOf := s
  lost := fun p t => (p = .arjuna ∧ t.1 = false) ∨ p = .stranger
  freed_for_good := by
    rintro p ⟨a, _⟩ ⟨b, _⟩ h l
    cases a <;> cases b <;> simp_all
  krishna_never_lost := fun _ => by simp
  someone_free := ⟨.sage, (true, true), nofun, by simp⟩
  someone_lost := ⟨.arjuna, (false, false), .inl ⟨rfl, rfl⟩, rfl⟩
  lost_sins := fun {_ t} h => ⟨(t.1, false), id, h, rfl⟩
  embodied := fun p => p ≠ .krishna
  arjuna_embodied := nofun
  lost_embodied := by rintro p t (⟨rfl, _⟩ | rfl) <;> exact nofun
  bodyOf := fun p t => match p with
    | .arjuna => !t.1 && t.2
    | .stranger => t.2
    | _ => true
  dying := fun _ t => t.2 = true
  lost_reborn := by
    rintro p ⟨a, b⟩ (⟨rfl, h⟩ | rfl) _
    · exact ⟨(a, !b), id, by cases b <;> simp_all⟩
    · exact ⟨(a, !b), id, by cases b <;> simp⟩
  freed_not_reborn := by
    rintro p ⟨a, _⟩ ⟨b, _⟩ h l
    cases p <;> cases a <;> cases b <;> simp_all
  mood := fun p t => match p with
    | .arjuna => if t.1 then .sattva else .rajas
    | .stranger => .rajas
    | _ => .sattva
  mood_sin := by rintro p ⟨a, b⟩ (⟨rfl, h⟩ | rfl) _ <;> simp_all
  turned := fun p _ => p ≠ .stranger
  turned_destined := fun h _ _ => ⟨(true, false), fun _ => rfl, by simp [h]⟩
  unturned := fun {p _} h => by
    obtain rfl := Classical.not_not.1 h
    exact ⟨.inr rfl, rfl⟩
  arrived := fun p t => ¬ ((p = .arjuna ∧ t.1 = false) ∨ p = .stranger)
  arrives := fun {_ t} h => ⟨t, id, h⟩
  someone_reborn := ⟨.arjuna, (false, true), nofun, (false, false), id, nofun⟩
  arrived_unborn := by
    rintro p ⟨a, _⟩ ⟨b, _⟩ h l
    cases p <;> cases a <;> cases b <;> simp_all
  atGoal := fun p t => ¬ ((p = .arjuna ∧ t.1 = false) ∨ p = .stranger)
  reaches := fun {_ t} h => ⟨t, id, h⟩
  atGoal_unborn := by
    rintro p ⟨a, _⟩ ⟨b, _⟩ h l
    cases p <;> cases a <;> cases b <;> simp_all
  now := (true, false)
  earlier := (false, true)
  earlier_le := fun _ => rfl
  earlier_phase := nofun
  earlier_body := nofun
  arjuna_destined := fun _ _ => ⟨(true, false), fun _ => rfl, by simp⟩

theorem line_regular (A : Type) (s : Pers → A) : (line A s).Regular := ⟨⟨id, id⟩, fun _ _ => Iff.rfl, fun _ _ => id⟩

theorem twoEras_regular (A : Type) (s : Pers → A) : (twoEras A s).Regular := ⟨⟨id, id⟩, fun _ _ => Iff.rfl, fun _ _ => id⟩

/-- Finite: some list contains every element. -/
def Listable (α : Type) : Prop := ∃ l : List α, ∀ a, a ∈ l

/-- A reading, over `W`, of the words that chapters 3 to 18 add. -/
structure Reading (W : World) where
  guna : @GunaVocab W
  devotion : @DevotionVocab W
  action : @Ch03.ActionVocab W
  knowledge : @Ch04.KnowledgeVocab W
  renunciation : @Ch05.RenunciationVocab W
  meditation : @Ch06.MeditationVocab W
  seeker : @Ch07.SeekerVocab W
  departure : @Ch08.DepartureVocab W
  immanence : @Ch09.ImmanenceVocab W
  vibhuti : @Ch10.VibhutiVocab W
  vision : @Ch11.VisionVocab W
  devotee : @Ch12.DevoteeVocab W
  field : @FieldVocab W
  knower : @Ch13.KnowerVocab W
  quality : @Ch14.QualityVocab W
  supreme : @Ch15.SupremeVocab W
  nature : @Ch16.NatureVocab W
  faith : @Ch17.FaithVocab W
  renounce : @Ch18.RenounceVocab W

/-- All premises of chapters 2 to 18, textual and interpretive, except the bridges of chapters 3 and 15. -/
structure AllButTwo (W : World) (R : Reading W) : Prop where
  textual₂ : @Ch02.Textual W
  interp₂ : @Ch02.Interp W
  textual₃ : @Ch03.Textual W R.guna R.action
  textual₄ : @Ch04.Textual W R.devotion R.action R.knowledge
  interp₄ : @Ch04.Interp W R.knowledge
  textual₅ : @Ch05.Textual W R.action R.knowledge R.renunciation
  interp₅ : @Ch05.Interp W R.renunciation
  textual₆ : @Ch06.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation
  interp₆ : @Ch06.Interp W R.knowledge R.meditation
  textual₇ : @Ch07.Textual W R.devotion R.action R.knowledge R.meditation R.seeker
  interp₇ : @Ch07.Interp W R.knowledge R.seeker
  textual₈ : @Ch08.Textual W R.knowledge R.meditation R.seeker R.departure
  interp₈ : @Ch08.Interp W R.seeker R.departure
  textual₉ : @Ch09.Textual W R.devotion R.action R.knowledge R.meditation R.seeker R.departure
    R.immanence
  textual₁₀ : @Ch10.Textual W R.devotion R.knowledge R.renunciation R.meditation R.immanence R.vibhuti
  textual₁₁ : @Ch11.Textual W R.devotion R.seeker R.vision
  textual₁₂ : @Ch12.Textual W R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee
  interp₁₂ : @Ch12.Interp W R.action R.meditation R.devotee
  textual₁₃ : @Ch13.Textual W R.devotion R.knowledge R.renunciation R.meditation R.seeker R.devotee R.field R.knower
  interp₁₃ : @Ch13.Interp W R.knower
  textual₁₄ : @Ch14.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.seeker R.departure R.devotee
    R.knower R.quality
  interp₁₄ : @Ch14.Interp W R.knower R.quality
  textual₁₅ : @Ch15.Textual W R.devotion R.action R.meditation R.seeker R.knower R.supreme
  textual₁₆ : @Ch16.Textual W R.action R.knowledge R.renunciation R.meditation R.devotee R.knower R.nature
  interp₁₆ : @Ch16.Interp W R.seeker R.nature
  textual₁₇ : @Ch17.Textual W R.knowledge R.renunciation R.departure R.devotee R.knower R.nature R.faith
  textual₁₈ : @Ch18.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee R.knower R.quality
        R.nature R.faith R.renounce
  interp₁₈ : @Ch18.Interp W R.renounce

/-- All premises of chapters 2 to 18, textual and interpretive, except the bridge of chapter 15. -/
structure AllButGoalLink (W : World) (R : Reading W) : Prop extends AllButTwo W R where
  interp₃ : @Ch03.Interp W R.guna R.action

/-- All premises of chapters 2 to 18, textual and interpretive, except the one bridge `interp_bg_3_clinging_binds`. -/
structure AllButClinging (W : World) (R : Reading W) : Prop extends AllButTwo W R where
  others₃ : OtherBridges₃ W R.guna R.action
  interp₁₅ : @Ch15.Interp W R.knowledge R.meditation

/-- All premises of chapters 2 to 18, textual and interpretive, together. -/
structure AllHold (W : World) (R : Reading W) : Prop extends AllButGoalLink W R where
  interp₁₅ : @Ch15.Interp W R.knowledge R.meditation

/-- Some reading of the added words makes everything hold in `W`. -/
def Holds (W : World) : Prop := ∃ R, AllHold W R

@[reducible] noncomputable def reading : Reading (world P) :=
  ⟨gunas P, devotion P, action P, knowledge P, renunciation P, meditation P, seeker P,
    departure P, immanence P, vibhuti P, vision P, devotee P, field P, knower P, quality P, supreme P, nature P, faith P, renounce P⟩

theorem all_but_two (r : P.ArrivedFree) : AllButTwo (world P) (reading P) :=
  ⟨textual P, interp P, textual₃ P, textual₄ P, interp₄ P r,
    textual₅ P, interp₅ P, textual₆ P, interp₆ P r, textual₇ P, interp₇ P, textual₈ P, interp₈ P,
    textual₉ P, textual₁₀ P, textual₁₁ P, textual₁₂ P, interp₁₂ P, textual₁₃ P, interp₁₃ P,
    textual₁₄ P, interp₁₄ P, textual₁₅ P, textual₁₆ P, interp₁₆ P, textual₁₇ P, textual₁₈ P, interp₁₈ P⟩

theorem all_but_goal_link (r : P.ArrivedFree) (b : ∀ p t, ¬ P.unbound p t) : AllButGoalLink (world P) (reading P) :=
  ⟨all_but_two P r, interp₃ P b⟩

theorem all_hold (r : P.Regular) : AllHold (world P) (reading P) :=
  ⟨all_but_goal_link P r.1 r.2.2, interp₁₅ P r.2.1⟩

theorem holds (r : P.Regular) : Holds (world P) := ⟨_, all_hold P r⟩

theorem finite_model : ∃ W : World, Holds W ∧ Listable W.Time ∧ Listable W.Atman ∧
    Listable W.Body ∧ Listable W.Contact ∧ Listable W.Obj ∧ Listable W.Person ∧
    Listable W.Act := by
  have bools : Listable Bool := ⟨[true, false], by intro b; cases b <;> simp⟩
  have times : Listable (Bool × Bool) :=
    ⟨[(true, true), (true, false), (false, true), (false, false)], by
      rintro ⟨a, b⟩; cases a <;> cases b <;> simp⟩
  have perss : Listable Pers := ⟨[.krishna, .arjuna, .sage, .stranger], by intro p; cases p <;> simp⟩
  have deeds : Listable Deed := ⟨[.battle, .alms, .work, .classification], by intro p; cases p <;> simp⟩
  have units : Listable Unit := ⟨[()], by simp⟩
  exact ⟨world (twoEras Pers id), holds _ (twoEras_regular _ _), times, perss, bools, units, bools, perss, deeds⟩

theorem linear_time_model : ∃ W : World, Holds W ∧
    (∀ t t', W.le t t' → W.le t' t → t = t') ∧ ∀ t t', W.le t t' ∨ W.le t' t :=
  ⟨world (line Pers id), holds _ (line_regular _ _), fun _ _ => Nat.le_antisymm, Nat.le_total⟩

/-- Everyone may share one Self. -/
theorem one_self_model : ∃ W : World, Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q :=
  ⟨world (twoEras Unit fun _ => ()), holds _ (twoEras_regular _ _),
    ⟨Pers.krishna, Pers.arjuna, nofun⟩, fun _ _ => rfl⟩

/-- Everyone may have their own Self. -/
theorem many_selves_model : ∃ W : World, Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q → p = q :=
  ⟨world (twoEras Pers id), holds _ (twoEras_regular _ _), ⟨Pers.krishna, Pers.arjuna, nofun⟩, fun _ _ h => h⟩

/-! ## The hypotheses of the main theorems can be met -/

theorem relinquished (p : Pers) (t : P.T) (h : ¬ P.lost p t) :
    @Ch02.Relinquished (world P) p t :=
  @Ch02.Relinquished.mk (world P) _ _ (fun _ d => h d.1) h h h

theorem follows_teaching (p : Pers) (t : P.T) (h : ¬ P.lost p t) :
    @Ch03.Teaching (world P) (action P) p t :=
  @Ch03.Teaching.mk (world P) (action P) _ _ (fun _ _ => .of_freed h) h h (fun _ x => h x.1) h

/-- The model contains a released embodied person at life's end who has relinquished, a sinful
moment and a dutiful one, and someone who dwells on objects while holding back the organs of
action. -/
theorem not_degenerate : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∃ p t b, W.Wears p b t ∧ W.Released p t ∧ @Ch02.Relinquished W p t ∧
      @Ch02.KarmaYoga W p t ∧ W.AtLifesEnd p t) ∧
    (∃ t, W.IncursSin W.arjuna t) ∧
    (∃ t, W.Performs W.arjuna W.battle t ∧ @Ch02.Yoga W W.arjuna t) ∧
    (∃ p o t, W.DwellsOn p o t ∧ @Ch03.OrgansRestrained W R.action p t) :=
  have h : ¬ (twoEras Pers id).lost .sage (true, true) := by simp
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨Pers.sage, (true, true), true, ⟨nofun, rfl⟩, h, relinquished (twoEras Pers id) _ _ h,
      karma_yoga (twoEras Pers id) _ _ h, .inl h⟩,
    ⟨(false, false), .inl ⟨rfl, rfl⟩, rfl⟩,
    ⟨(false, true), .inr (.inr ⟨rfl, rfl, fun _ => .inl rfl⟩), fun _ _ => rfl⟩,
    ⟨Pers.arjuna, false, (false, false), ⟨.inl ⟨rfl, rfl⟩, trivial⟩, .inl ⟨rfl, rfl⟩, rfl⟩⟩

/-- Arjuna can do all he is told. Once lost and sinning, he now has the battle before him and
fights: in karma-yoga, unattached, following 3.30, with steady wisdom and Knowledge, all actions
mentally renounced, a monk and yogi in the sense of 6.1–2, and adoring Krishna alone, with refuge
taken in him, Maya crossed, and Krishna known (7.1, 7.14, 7.17). And from then on he "thinks of Me
at all times and fights" (8.7). This is also an instance of 4.36. -/
theorem obedient_arjuna_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ W.IncursSin W.arjuna s) ∧
      W.Occasion W.arjuna W.battle now ∧ W.Performs W.arjuna W.battle now ∧
      @Ch02.KarmaYoga W W.arjuna now ∧ @Ch03.Unattached W R.action W.arjuna now ∧
      @Ch03.Teaching W R.action W.arjuna now ∧ W.Steady W.arjuna now ∧
      @Ch04.HasKnowledge W R.knowledge W.arjuna now ∧
      @Ch05.RenouncesMentally W R.renunciation W.arjuna now ∧
      @Ch06.Monk W R.meditation W.arjuna now ∧ W.Disciplined W.arjuna now ∧
      @Ch07.SoleDevotion W R.devotion R.seeker W.arjuna now ∧
      @Ch07.TakesRefuge W R.seeker W.arjuna now ∧ @Ch07.CrossedMaya W R.seeker W.arjuna now ∧
      @Ch07.KnowsKrishna W R.seeker W.arjuna now ∧
      ∀ t, W.le now t → @Ch06.MindOnKrishna W R.meditation W.arjuna t ∧
        W.Performs W.arjuna W.battle t :=
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (true, false) := .of_freed h
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, .inl ⟨rfl, rfl⟩, rfl⟩, .inr ⟨rfl, rfl⟩,
    .inr (.inr ⟨rfl, rfl, fun l => absurd l h⟩), karma_yoga (twoEras Pers id) _ _ h,
    (unattached_iff (twoEras Pers id) _ _).2 h, follows_teaching (twoEras Pers id) _ _ h, h, h, h, h, h,
    @Ch07.SoleDevotion.mk (world (twoEras Pers id)) (devotion _) (seeker _) _ _ d (fun n => n d),
    nofun, h, h, fun t l =>
      have n : ¬ (twoEras Pers id).lost .arjuna t := (twoEras Pers id).freed_for_good h l
      ⟨.of_freed n, .inr (.inr ⟨rfl, rfl, fun e => absurd e n⟩)⟩⟩

/-- The one Arjuna asks about in 6.37 can exist. Here Arjuna himself once died fallen from yoga, desiring
and deluded, and now has a new body, yoga and release, as 6.40–45 promise. -/
theorem fallen_yogi_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    ∃ s, W.le s now ∧ W.AtLifesEnd W.arjuna s ∧
      @Ch06.FallenFromYoga W R.knowledge R.meditation W.arjuna s ∧
      W.Deluded W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧
      @Ch06.NewBodyAt W W.arjuna s now ∧ W.Disciplined W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (twoEras Pers id).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, true) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), (false, true), fun _ => rfl,
    .inr rfl, @Ch06.FallenFromYoga.mk (world (twoEras Pers id)) (knowledge _) (meditation _) _ _
      nofun (fun n => n l) ⟨l, d⟩,
    l, ⟨false, l, rfl, trivial⟩, ⟨false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩, h, h⟩

/-- 7.18 as encoded does not decide between one Self and many. Here no two persons share a Self, and
yet Arjuna has Knowledge and adores Krishna, who holds him to be the Self itself. -/
theorem held_as_self_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∀ p q, W.selfOf p = W.selfOf q → p = q) ∧ W.arjuna ≠ W.krishna ∧
      ∃ t, @DevotionVocab.Devoted W R.devotion W.arjuna t ∧
        @Ch04.HasKnowledge W R.knowledge W.arjuna t ∧ @Ch07.HeldAsSelf W R.seeker W.arjuna t :=
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), fun _ _ e => e, nofun, (true, false),
    .of_freed h, h, h⟩

/-- The premises do not say that everyone will be freed. The stranger worships other deities, never
adores Krishna or takes refuge in him, and is never released. -/
theorem never_freed_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    ∃ p, ∀ t, @Ch07.ResortsToOthers W R.seeker p t ∧ ¬ @DevotionVocab.Devoted W R.devotion p t ∧
      ¬ @Ch07.TakesRefuge W R.seeker p t ∧ ¬ W.Released p t ∧
      @Ch09.WorshipsWrongly W R.immanence p t :=
  have n : ∀ t, ¬ Destined (twoEras Pers id) .stranger t :=
    fun t d => let ⟨_, _, h⟩ := d t id; h (.inr rfl)
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), Pers.stranger,
    fun t => ⟨n t, n t, fun h => h rfl, fun h => h (.inr rfl), n t⟩⟩

/-- 9.30–31 are not empty. Arjuna, who here stands for anyone, was once of very bad conduct, sinning and
desiring, while he worshipped Krishna alone. Now he has a virtuous mind and peace, no longer sins, and is
released. -/
theorem sinner_devotee_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch09.BadConduct W R.immanence W.arjuna s ∧ W.IncursSin W.arjuna s ∧
      (∃ o, W.Desires W.arjuna o s) ∧ @Ch07.SoleDevotion W R.devotion R.seeker W.arjuna s ∧
      @Ch09.HeldGood W R.immanence W.arjuna s) ∧
    @Ch09.VirtuousMind W R.immanence W.arjuna now ∧ W.Peaceful W.arjuna now ∧
      ¬ W.IncursSin W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, false) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, ⟨l, rfl⟩, ⟨l, rfl⟩, ⟨false, l, rfl, trivial⟩,
      @Ch07.SoleDevotion.mk (world (twoEras Pers id)) (devotion _) (seeker _) _ _ d (fun n => n d), d⟩,
    h, h, fun x => h x.1, h⟩

/-- 10.7–11 are not empty. Arjuna was once ever devoted, his mind on Krishna, rejoicing in him and knowing his
majesty, and yet desiring, in ignorance, without yoga and not released. Now he has been given wisdom and the
lamp of knowledge, is in ignorance no more, and is released. He never comprehends Krishna as Krishna
does. -/
theorem grace_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch10.EverDevoted W R.devotion W.arjuna s ∧
      @Ch06.MindOnKrishna W R.meditation W.arjuna s ∧ @Ch10.RejoicesInKrishna W R.vibhuti W.arjuna s ∧
      @Ch10.KnowsMajesty W R.vibhuti W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧
      @Ch05.Ignorant W R.renunciation W.arjuna s ∧ ¬ W.Disciplined W.arjuna s ∧
      ¬ W.Released W.arjuna s) ∧
    @Ch10.GivenWisdom W R.vibhuti W.arjuna now ∧ @Ch10.Illumined W R.vibhuti W.arjuna now ∧
      ¬ @Ch05.Ignorant W R.renunciation W.arjuna now ∧ W.Released W.arjuna now ∧
      ∀ t, ¬ @Ch10.Comprehends W R.vibhuti W.arjuna t :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, false) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, fun _ i => d.later i, d, d, d, ⟨false, l, rfl, trivial⟩, l, fun n => n l, fun n => n l⟩,
    h, h, h, h, fun _ => nofun⟩

/-- 11.24, 11.32–34 and 11.54 are not empty, and fit together. Arjuna, devoted to Krishna alone, once saw the cosmic
form, afraid, desiring and not released. Now he knows Krishna and is released; he fights and wins, and does not
really do anything. Another warrior falls in the battle, even at a time when Arjuna does not fight. -/
theorem vision_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch11.SeesCosmicForm W R.vision W.arjuna s ∧
      @Ch07.SoleDevotion W R.devotion R.seeker W.arjuna s ∧ W.Fearful W.arjuna s ∧
      (∃ o, W.Desires W.arjuna o s) ∧ ¬ W.Released W.arjuna s) ∧
    (@Ch07.KnowsKrishna W R.seeker W.arjuna now ∧ W.Released W.arjuna now ∧
      W.Performs W.arjuna W.battle now ∧ W.WinsIn W.arjuna W.battle now ∧
      ¬ @Ch04.ReallyDoes W R.knowledge W.arjuna W.battle now) ∧
    ∃ p t, p ≠ W.arjuna ∧ @Ch11.SlainByKrishna W R.vision p ∧ W.SlainIn p W.battle t ∧
      ¬ W.Performs W.arjuna W.battle t :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, false) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, d, sole_devotion _ d, l, ⟨false, l, rfl, trivial⟩, fun n => n l⟩,
    ⟨h, h, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), ⟨rfl, rfl, fun e => absurd e h⟩, h⟩,
    Pers.stranger, (false, false), nofun, rfl, ⟨rfl, rfl⟩, by
      rintro (x | ⟨x, _⟩ | ⟨_, _, x⟩)
      · exact nomatch x
      · exact nomatch x
      · exact nomatch x l⟩

/-- 12.6–7 are not empty, and are open to one who still desires. Arjuna once had dedicated all his actions to Krishna,
his mind absorbed in him, desiring and not released; the conditions of 12.4 he could not have met. Now he is
delivered. -/
theorem deliverance_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch12.AbsorbedInKrishna W R.devotion R.action R.meditation R.seeker W.arjuna s ∧
      (∃ o, W.Desires W.arjuna o s) ∧ ¬ W.Released W.arjuna s ∧
      ¬ @Ch12.UnmanifestMeditator W R.renunciation R.devotee W.arjuna s) ∧
    @Ch12.DeliveredByKrishna W R.devotee W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, false) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl,
      @Ch12.AbsorbedInKrishna.mk (world (twoEras Pers id)) (devotion _) (action _) (meditation _) (seeker _) _ _
        (fun _ _ => d) (sole_devotion _ d) d,
      ⟨false, l, rfl, trivial⟩, fun n => n l, fun m =>
        @Ch12.UnmanifestMeditator.controlled (world (twoEras Pers id)) (renunciation _) (devotee _) _ _ m l⟩,
    h, h⟩

/-- The marks of 12.13–19 fit together, and fit a warrior. Arjuna has them all: he hates no one, is the same to friend and
foe, is homeless and has renounced every undertaking; and with the battle before him he fights, wins and enjoys the
earth. -/
theorem dear_warrior_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (@Ch12.FriendOfAll W R.devotion R.meditation R.devotee W.arjuna now ∧
      @Ch12.Untroubled W R.devotee W.arjuna now ∧ @Ch12.Detached W R.devotion R.devotee W.arjuna now ∧
      @Ch12.BeyondGoodAndBad W R.devotion R.devotee W.arjuna now ∧
      @Ch12.SameToAll W R.devotion R.renunciation R.devotee W.arjuna now) ∧
    @Ch07.DearToKrishna W R.seeker W.arjuna now ∧ W.Occasion W.arjuna W.battle now ∧
      W.Performs W.arjuna W.battle now ∧ W.WinsIn W.arjuna W.battle now ∧ W.EnjoysEarth W.arjuna :=
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (true, false) := .of_freed h
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨@Ch12.FriendOfAll.mk (world (twoEras Pers id)) (devotion _) (meditation _) (devotee _) _ _
        h h h h h (fun e => absurd e h) h h d h h d d,
      @Ch12.Untroubled.mk (world (twoEras Pers id)) (devotee _) _ _ h h h h h h,
      @Ch12.Detached.mk (world (twoEras Pers id)) (devotion _) (devotee _) _ _
        (fun _ w => h w.1) h h h (fun _ => h) h d,
      @Ch12.BeyondGoodAndBad.mk (world (twoEras Pers id)) (devotion _) (devotee _) _ _
        h h (fun _ => h) (fun e => absurd e h) d,
      @Ch12.SameToAll.mk (world (twoEras Pers id)) (devotion _) (renunciation _) (devotee _) _ _
        h h (fun _ => h) (fun e => absurd e h) (fun _ x => h x.1) h h h h h d⟩,
    d, .inr ⟨rfl, rfl⟩, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), ⟨rfl, rfl, fun e => absurd e h⟩, rfl⟩

/-- 12.20 is about seekers too. Arjuna, a faithful devotee following the "nectar" of 12.13–19 but still desiring and not
released, is very dear to Krishna. -/
theorem seeker_is_very_dear_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    ∃ s, @DevotionVocab.Devoted W R.devotion W.arjuna s ∧ @Ch04.Faithful W R.knowledge W.arjuna s ∧
      @Ch12.FollowsNectar W R.devotee W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧
      ¬ W.Released W.arjuna s ∧ @Ch12.VeryDear W R.devotee W.arjuna s :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have d : Destined (twoEras Pers id) .arjuna (false, false) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, by simp⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), (false, false), d, nofun, d, ⟨false, l, rfl, trivial⟩,
    fun n => n l, d⟩

/-- The ladder of 12.8–11 is open to all, but nothing says that everyone takes a step on it. The stranger never has the mind
on Krishna, never practices, never works for him, never renounces results, and is never released. -/
theorem off_the_ladder_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    ∃ p, ∀ t, ¬ @Ch06.MindOnKrishna W R.meditation p t ∧ ¬ @Ch06.Practices W R.meditation p t ∧
      ¬ @Ch09.OffersAll W R.action p t ∧ ¬ @Ch12.RenouncesResults W R.meditation p t ∧ ¬ W.Released p t :=
  have n : ∀ t, ¬ Destined (twoEras Pers id) .stranger t :=
    fun t d => let ⟨_, _, h⟩ := d t id; h (.inr rfl)
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), Pers.stranger,
    fun t => ⟨n t, n t, fun o => n t (o .work (.inl rfl)),
      fun r => @Ch12.RenouncesResults.controlled (world (twoEras Pers id)) (meditation _) _ _ r (.inr rfl),
      fun h => h (.inr rfl)⟩⟩

/-- 13.2–3 fit one Self. Here every body has exactly one knower, and all persons share one Self. -/
theorem one_knower_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∀ b, ∃ a, @FieldVocab.KnowerOf W R.field a b ∧ ∀ a', @FieldVocab.KnowerOf W R.field a' b → a' = a) ∧
      (∃ p q : W.Person, p ≠ q) ∧ ∀ p q, W.selfOf p = W.selfOf q :=
  ⟨world (twoEras Unit fun _ => ()), reading _, all_hold _ (twoEras_regular _ _),
    fun _ => ⟨(), .inl rfl, fun _ _ => rfl⟩, ⟨Pers.krishna, Pers.arjuna, nofun⟩, fun _ _ => rfl⟩

/-- 13.2–3 fit many Selves too. Here no two persons share a Self, and the body Arjuna has now has two knowers: Arjuna's Self and
Krishna's. -/
theorem two_knowers_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∀ p q, W.selfOf p = W.selfOf q → p = q) ∧
      ∃ b, W.Wears W.arjuna b (@Ch04.now W R.knowledge) ∧ W.selfOf W.arjuna ≠ W.selfOf W.krishna ∧
        @FieldVocab.KnowerOf W R.field (W.selfOf W.arjuna) b ∧
        @FieldVocab.KnowerOf W R.field (W.selfOf W.krishna) b :=
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), fun _ _ e => e,
    false, ⟨nofun, rfl⟩, nofun, .inr ⟨.arjuna, (true, false), ⟨nofun, rfl⟩, rfl⟩, .inl rfl⟩

/-- 13.8–12, 13.22 and 13.30 fit together, and fit a warrior. Arjuna once died attached to the qualities and was reborn. Now he has all
the marks of 13.8–12 and knows the field and its knower; he has a body and experiences a quality, but is attached to none; and he
fights, while his Self does nothing. -/
theorem field_knower_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ W.AtLifesEnd W.arjuna s ∧ @Ch13.AttachedToGunas W R.knower W.arjuna s ∧
      @Ch06.NewBodyAt W W.arjuna s now) ∧
    (@Ch13.MarksOfKnowledge W R.devotion R.seeker R.devotee R.knower W.arjuna now ∧
      @Ch13.KnowsField W R.knower W.arjuna now ∧ (∃ b, W.Wears W.arjuna b now) ∧
      (∃ g, @Ch13.Experiences W R.knower W.arjuna g now) ∧ ¬ @Ch13.AttachedToGunas W R.knower W.arjuna now ∧
      W.Performs W.arjuna W.battle now ∧ ¬ @Ch13.SelfDoes W R.knower (W.selfOf W.arjuna) W.battle now) :=
  have l : (twoEras Pers id).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, true), fun _ => rfl, .inr rfl, l, false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩,
    @Ch13.MarksOfKnowledge.mk (world (twoEras Pers id)) (devotion _) (seeker _) (devotee _) (knower _) _ _
      (fun _ => h) h h h h h (fun _ x => h x.1) (fun e => absurd e h) (sole_devotion _ (.of_freed h)),
    h, ⟨false, nofun, rfl⟩, ⟨.sattva, rfl⟩, h, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), id⟩

/-- 13.26 is not empty. Arjuna once only followed what he had heard, desiring, without Knowledge and without the realization of 13.13.
Now he is immortal and released. -/
theorem hearer_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch13.FollowsHearing W R.knower W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧
      ¬ @Ch04.HasKnowledge W R.knowledge W.arjuna s ∧ ¬ @Ch13.RealizesKnowable W R.knower W.arjuna s) ∧
    @Ch13.Immortal W R.knower W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (twoEras Pers id).lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, fun _ _ => ⟨(true, false), fun _ => rfl, h⟩, ⟨false, l, rfl, trivial⟩, fun n => n l, fun n => n l⟩,
    h, h⟩

/-- 8.25 is not empty. Arjuna once died as a practicing yogi and by the dark course, was born in a new
body, and is now released, as 6.45 promises to those who strive. Brahma's night, when nothing is
manifest, also occurs in this world. -/
theorem dark_course_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ W.AtLifesEnd W.arjuna s ∧ @Ch06.Practices W R.meditation W.arjuna s ∧
      @Ch06.Strives W R.meditation W.arjuna s ∧
      @Ch08.DepartsBy W R.departure W.arjuna .dark s ∧ ¬ W.Disciplined W.arjuna s ∧
      @Ch06.NewBodyAt W W.arjuna s now) ∧
    W.Released W.arjuna now ∧ @Ch08.Night W R.departure now :=
  have l : (twoEras Pers id).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, true) :=
    fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, true), fun _ => rfl, .inr rfl, d, d, .inr ⟨rfl, l, rfl⟩, fun n => n l,
      false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩, h, rfl⟩

/-- Release within one life. Arjuna once sinned, desired and fell from yoga, and now, in the same body and
with time linear, he has Knowledge and is released. So "even if you are the worst sinner" (4.36) can
come true before the next birth. -/
theorem freed_in_this_life_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∀ t t', W.le t t' ∨ W.le t' t) ∧
    let now := @Ch04.now W R.knowledge
    ∃ s, W.le s now ∧ W.IncursSin W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧
      ¬ W.Released W.arjuna s ∧ @Ch06.FallenFromYoga W R.knowledge R.meditation W.arjuna s ∧
      (∃ b, ∀ t, W.le s t → W.Wears W.arjuna b t) ∧
      @Ch04.HasKnowledge W R.knowledge W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (line Pers id).lost .arjuna 2 := .inl ⟨rfl, by decide⟩
  have h : ¬ (line Pers id).lost .arjuna 3 := by simp
  have d : Destined (line Pers id) .arjuna (2 : Nat) := fun (t : Nat) _ =>
    ⟨(t + 3 : Nat), Nat.le_add_right t 3, by
      rintro (⟨_, x⟩ | x)
      · exact absurd x (Nat.not_lt.2 (Nat.le_add_left 3 t))
      · exact nomatch x⟩
  ⟨world (line Pers id), reading _, all_hold _ (line_regular _ _), Nat.le_total,
    (2 : Nat), (by decide : (2 : Nat) ≤ 3), ⟨l, rfl⟩, ⟨false, l, rfl, trivial⟩, fun n => n l,
    @Ch06.FallenFromYoga.mk (world (line Pers id)) (knowledge _) (meditation _) _ _
      nofun (fun n => n l) ⟨l, d⟩,
    ⟨true, fun (t : Nat) (i : 2 ≤ t) =>
      ⟨nofun, decide_eq_true (Nat.le_trans (by decide : 1 ≤ 2) i)⟩⟩, h, h⟩

/-- `line`, except that Arjuna has already attained Krishna at moment 2, in the body he keeps, one
moment before he is freed. -/
@[reducible] def attainedEarly : Params :=
  { line Pers id with
    arrived := fun p n => ¬ (line Pers id).lost p n ∨ (p = .arjuna ∧ n = 2)
    arrives := fun h => ⟨_, Nat.le_refl _, .inl h⟩
    arrived_unborn := by
      rintro p t t' (h | ⟨rfl, rfl⟩) l
      · exact (line Pers id).freed_not_reborn h l
      · exact decide_eq_true (Nat.le_trans (by decide) l)
    atGoal := fun p n => ¬ (line Pers id).lost p n ∨ (p = .arjuna ∧ n = 2)
    reaches := fun h => ⟨_, Nat.le_refl _, .inl h⟩
    atGoal_unborn := by
      rintro p t t' (h | ⟨rfl, rfl⟩) l
      · exact (line Pers id).freed_not_reborn h l
      · exact decide_eq_true (Nat.le_trans (by decide) l) }

/-- 8.16 and 8.21 do not prove that attaining releases. Here every textual premise of chapters 2 to 18
holds, and every bridge of chapters 2, 3, 5, 7, 8, 12, 13, 14, 15, 16 and 18; and yet someone, in the middle of a life, has
attained Krishna and the highest Goal, will never be born again, and is not released yet. At life's
end this cannot happen: see `Ch08.attaining_releases_at_lifes_end`. -/
theorem no_return_alone_is_not_release : ∃ (W : World) (R : Reading W),
    (@Ch02.Textual W ∧ @Ch03.Textual W R.guna R.action ∧
      @Ch04.Textual W R.devotion R.action R.knowledge ∧
      @Ch05.Textual W R.action R.knowledge R.renunciation ∧
      @Ch06.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation ∧
      @Ch07.Textual W R.devotion R.action R.knowledge R.meditation R.seeker ∧
      @Ch08.Textual W R.knowledge R.meditation R.seeker R.departure ∧
      @Ch09.Textual W R.devotion R.action R.knowledge R.meditation R.seeker R.departure R.immanence ∧
      @Ch10.Textual W R.devotion R.knowledge R.renunciation R.meditation R.immanence R.vibhuti ∧
      @Ch11.Textual W R.devotion R.seeker R.vision ∧
      @Ch12.Textual W R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee ∧
      @Ch13.Textual W R.devotion R.knowledge R.renunciation R.meditation R.seeker R.devotee R.field R.knower ∧
      @Ch14.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.seeker R.departure R.devotee R.knower
        R.quality ∧
      @Ch15.Textual W R.devotion R.action R.meditation R.seeker R.knower R.supreme ∧
      @Ch16.Textual W R.action R.knowledge R.renunciation R.meditation R.devotee R.knower R.nature ∧
      @Ch17.Textual W R.knowledge R.renunciation R.departure R.devotee R.knower R.nature R.faith ∧
      @Ch18.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee R.knower R.quality
        R.nature R.faith R.renounce) ∧
    (@Ch02.Interp W ∧ @Ch03.Interp W R.guna R.action ∧ @Ch05.Interp W R.renunciation ∧
      @Ch07.Interp W R.knowledge R.seeker ∧ @Ch08.Interp W R.seeker R.departure ∧
      @Ch12.Interp W R.action R.meditation R.devotee ∧ @Ch13.Interp W R.knower ∧
      @Ch14.Interp W R.knower R.quality ∧ @Ch15.Interp W R.knowledge R.meditation ∧ @Ch16.Interp W R.seeker R.nature ∧ @Ch18.Interp W R.renounce) ∧
    ∃ p t, @Ch04.AttainsKrishna W R.knowledge p t ∧ @Ch06.AtHighestGoal W R.meditation p t ∧
      (∃ b, W.Wears p b t) ∧ ¬ W.AtLifesEnd p t ∧ ¬ @Ch08.Returns W p t ∧ ¬ W.Released p t :=
  ⟨world attainedEarly, reading _,
    ⟨textual _, textual₃ _, textual₄ _, textual₅ _, textual₆ _, textual₇ _, textual₈ _,
      textual₉ _, textual₁₀ _, textual₁₁ _, textual₁₂ _, textual₁₃ _, textual₁₄ _, textual₁₅ _, textual₁₆ _, textual₁₇ _, textual₁₈ _⟩,
    ⟨interp _, interp₃ _ fun _ _ => id, interp₅ _, interp₇ _, interp₈ _, interp₁₂ _, interp₁₃ _, interp₁₄ _, interp₁₅ _ fun _ _ => Iff.rfl, interp₁₆ _, interp₁₈ _⟩,
    Pers.arjuna, (2 : Nat), .inr ⟨rfl, rfl⟩, .inr ⟨rfl, rfl⟩, ⟨true, nofun, rfl⟩,
    (by simp : ¬ (¬ attainedEarly.lost .arjuna 2 ∨ attainedEarly.dying .arjuna 2)),
    arrived_no_return attainedEarly _ _ (.inr ⟨rfl, rfl⟩), fun n => n (.inl ⟨rfl, by decide⟩)⟩

/-- `twoEras`, with a choice of the quality that predominates in Arjuna: `g` when he dies in the first era, `h` once he is free. -/
@[reducible] def withQualities (g h : Guna) : Params :=
  { twoEras Pers id with
    mood := fun p t => match p with
      | .arjuna => if t.1 then h else if t.2 then g else .rajas
      | .stranger => .rajas
      | _ => .sattva
    mood_sin := by rintro p ⟨a, b⟩ (⟨rfl, h⟩ | rfl) e <;> simp_all
    unturned := fun {p _} h => by
      obtain rfl := Classical.not_not.1 h
      exact ⟨.inr rfl, rfl⟩
    unbound_calm := fun h => h.elim }

/-- 14.14–15 are not empty, for any of the three qualities. Arjuna once died, bound by that quality and not released, and was born in a new
body; now he is beyond the qualities and released. When it was sattva, he desired nothing at that moment, and was bound all the same. -/
theorem death_in_each_quality_model (g : Guna) : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ W.AtLifesEnd W.arjuna s ∧ ¬ W.Released W.arjuna s ∧ @GunaVocab.Predominates W R.guna W.arjuna g s ∧
      @Ch14.Binds W R.quality g W.arjuna s ∧ (g = .sattva → ∀ o, ¬ W.Desires W.arjuna o s) ∧
      @Ch06.NewBodyAt W W.arjuna s now) ∧
    @Ch14.BeyondGunas W R.quality W.arjuna now ∧ W.Released W.arjuna now :=
  have l : (withQualities g .sattva).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (withQualities g .sattva).lost .arjuna (true, false) := by simp
  ⟨world (withQualities g .sattva), reading _, all_hold _ (twoEras_regular Pers id),
    ⟨(false, true), fun _ => rfl, .inr rfl, fun n => n l, rfl, ⟨l, rfl⟩,
      fun e _ d => (nomatch (e.symm.trans d.2.1 : Guna.sattva = Guna.rajas)), false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩, h, h⟩

/-- 14.22–25 are not empty, whichever quality predominates, and they fit a warrior. Arjuna has all the marks of one beyond the qualities.
A quality, tamas for example, still predominates in him and its signs still appear, delusion included; he is not deluded and does not
dislike them. With the battle before him he fights. -/
theorem beyond_the_qualities_model (g : Guna) : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    @Ch14.MarksOfBeyond W R.action R.renunciation R.devotee R.quality W.arjuna now ∧
      @Ch14.SeesBeyond W R.action R.quality W.arjuna now ∧ @Ch14.BeyondGunas W R.quality W.arjuna now ∧
      @GunaVocab.Predominates W R.guna W.arjuna g now ∧
      (∀ s, Ch14.qualityOf s = g → @Ch14.Appears W R.quality W.arjuna s now) ∧ ¬ W.Deluded W.arjuna now ∧
      W.Occasion W.arjuna W.battle now ∧ W.Performs W.arjuna W.battle now :=
  have h : ¬ (withQualities .rajas g).lost .arjuna (true, false) := by simp
  ⟨world (withQualities .rajas g), reading _, all_hold _ (twoEras_regular Pers id),
    @Ch14.MarksOfBeyond.mk (world (withQualities .rajas g)) (action _) (renunciation _) (devotee _) (quality _) _ _
      (fun _ _ _ => h) (fun _ _ _ => h) h h (fun e => absurd e h) h h (fun e => absurd e h) h h h h,
    @Ch14.SeesBeyond.mk (world (withQualities .rajas g)) (action _) (quality _) _ _ h h,
    h, rfl, fun _ e => e, h, .inr ⟨rfl, rfl⟩, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩)⟩

/-- `knower`, except that everyone is called immortal. -/
@[reducible] def allImmortal : @Ch13.KnowerVocab (world P) :=
  @Ch13.KnowerVocab.mk (world P) (knower P).PartOfField (knower P).BornOfNature (knower P).KnowsField (knower P).HasMark
    (knower P).RealizesKnowable (fun _ _ => True) (knower P).Experiences (knower P).AttachedToGunas
    (knower P).KnowsPersonAndNature (knower P).FollowsHearing (knower P).SeesLordAlike (knower P).InjuresSelf
    (knower P).SelfDoes (knower P).SelfTainted (knower P).SeesAllRootedInOne (knower P).Illuminates

theorem textual₁₃_allImmortal : @Ch13.Textual (world P) (devotion P) (knowledge P) (renunciation P) (meditation P)
    (seeker P) (devotee P) (field P) (allImmortal P) :=
  let h := textual₁₃ P
  @Ch13.Textual.mk (world P) (devotion P) (knowledge P) (renunciation P) (meditation P) (seeker P) (devotee P) (field P)
    (allImmortal P) h.bg_13_2_field h.bg_13_2_knower h.bg_13_3 h.bg_13_3_knowledge h.bg_13_7
    (fun _ _ m =>
      @Ch13.MarksOfKnowledge.controlled (world P) (devotion P) (seeker P) (devotee P) (allImmortal P) _ _ m)
    (fun _ t _ => ⟨t, P.le_refl t, trivial⟩) h.bg_13_20_born h.bg_13_22_experiences h.bg_13_22_cause h.bg_13_24
    h.bg_13_25_meditation h.bg_13_25_sankhya h.bg_13_25_karma (fun _ t _ => ⟨t, P.le_refl t, trivial⟩)
    h.bg_13_29_injury h.bg_13_29_goal h.bg_13_31 h.bg_13_32_acts h.bg_13_32_tainted h.bg_13_34 h.bg_13_35_distinct

theorem textual₁₅_allImmortal : @Ch15.Textual (world P) (devotion P) (action P) (meditation P) (seeker P) (allImmortal P)
    (supreme P) :=
  let h := textual₁₅ P
  @Ch15.Textual.mk (world P) (devotion P) (action P) (meditation P) (seeker P) (allImmortal P) (supreme P) h.bg_15_1 h.bg_15_4
    h.bg_15_4_refuge
    (fun _ _ m => P.reaches (@Ch15.MarksOfUndeluded.undeluded (world P) (allImmortal P) _ _ m))
    h.bg_15_7 h.bg_15_8 h.bg_15_9 h.bg_15_10_deluded h.bg_15_10_eye h.bg_15_11_yogis h.bg_15_11_unprepared h.bg_15_15
    h.bg_15_15_vedas h.bg_15_16 h.bg_15_17_krishna h.bg_15_17_other h.bg_15_18_mutable h.bg_15_18_immutable h.bg_15_19_all
    h.bg_15_19_adores h.bg_15_20

/-- 14.20 does not prove the bridge "immortality is release" for everyone. Here every textual premise of chapters 2 to 18 holds, and every
bridge except that one; and yet someone is called immortal who is not released. For one beyond the qualities this cannot happen: see
`Ch14.bg_14_20`. -/
theorem immortality_model : ∃ (W : World) (R : Reading W),
    (@Ch02.Textual W ∧ @Ch03.Textual W R.guna R.action ∧
      @Ch04.Textual W R.devotion R.action R.knowledge ∧
      @Ch05.Textual W R.action R.knowledge R.renunciation ∧
      @Ch06.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation ∧
      @Ch07.Textual W R.devotion R.action R.knowledge R.meditation R.seeker ∧
      @Ch08.Textual W R.knowledge R.meditation R.seeker R.departure ∧
      @Ch09.Textual W R.devotion R.action R.knowledge R.meditation R.seeker R.departure R.immanence ∧
      @Ch10.Textual W R.devotion R.knowledge R.renunciation R.meditation R.immanence R.vibhuti ∧
      @Ch11.Textual W R.devotion R.seeker R.vision ∧
      @Ch12.Textual W R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee ∧
      @Ch13.Textual W R.devotion R.knowledge R.renunciation R.meditation R.seeker R.devotee R.field R.knower ∧
      @Ch14.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.seeker R.departure R.devotee R.knower
        R.quality ∧
      @Ch15.Textual W R.devotion R.action R.meditation R.seeker R.knower R.supreme ∧
      @Ch16.Textual W R.action R.knowledge R.renunciation R.meditation R.devotee R.knower R.nature ∧
      @Ch17.Textual W R.knowledge R.renunciation R.departure R.devotee R.knower R.nature R.faith ∧
      @Ch18.Textual W R.devotion R.guna R.action R.knowledge R.renunciation R.meditation R.seeker R.devotee R.knower R.quality
        R.nature R.faith R.renounce) ∧
    (@Ch02.Interp W ∧ @Ch03.Interp W R.guna R.action ∧ @Ch04.Interp W R.knowledge ∧ @Ch05.Interp W R.renunciation ∧
      @Ch06.Interp W R.knowledge R.meditation ∧ @Ch07.Interp W R.knowledge R.seeker ∧
      @Ch08.Interp W R.seeker R.departure ∧ @Ch12.Interp W R.action R.meditation R.devotee ∧
      @Ch14.Interp W R.knower R.quality ∧ @Ch15.Interp W R.knowledge R.meditation ∧ @Ch16.Interp W R.seeker R.nature ∧ @Ch18.Interp W R.renounce) ∧
    ∃ p t, @Ch13.Immortal W R.knower p t ∧ ¬ W.Released p t :=
  have h₁₆ := textual₁₆ (twoEras Pers id)
  ⟨world (twoEras Pers id), { reading (twoEras Pers id) with knower := allImmortal _ },
    ⟨textual _, textual₃ _, textual₄ _, textual₅ _, textual₆ _, textual₇ _, textual₈ _, textual₉ _, textual₁₀ _,
      textual₁₁ _, textual₁₂ _, textual₁₃_allImmortal _, textual₁₄_of _ (allImmortal _) fun _ _ _ => trivial,
      textual₁₅_allImmortal _, @Ch16.Textual.mk (world (twoEras Pers id)) (action _) (knowledge _) (renunciation _) (meditation _) (devotee _)
        (allImmortal _) (nature _) h₁₆.bg_16_3 h₁₆.bg_16_4 h₁₆.bg_16_5 h₁₆.bg_16_5_demoniac h₁₆.bg_16_5_arjuna h₁₆.bg_16_7_knows h₁₆.bg_16_7_lacks
        h₁₆.bg_16_10_desire h₁₆.bg_16_10_notions h₁₆.bg_16_15 h₁₆.bg_16_16_engrossed h₁₆.bg_16_16_hell h₁₆.bg_16_18_resort
        h₁₆.bg_16_18_hate h₁₆.bg_16_19 h₁₆.bg_16_20 h₁₆.bg_16_21_gate h₁₆.bg_16_21_greed h₁₆.bg_16_21_ought h₁₆.bg_16_22_good
        h₁₆.bg_16_22_goal h₁₆.bg_16_23 h₁₆.bg_16_24_enjoined h₁₆.bg_16_24_forbidden,
      textual₁₇_of _ (allImmortal _) (fun _ _ _ => Iff.rfl) _ _ _,
      (have u := Classical.choose_spec (free_later (twoEras Pers id)); textual₁₈_of _ _ _ _ _ u.1 u.2)⟩,
    ⟨interp _, interp₃ _ fun _ _ => id, interp₄ _ (twoEras_regular _ _).1, interp₅ _, interp₆ _ (twoEras_regular _ _).1, interp₇ _,
      interp₈ _, interp₁₂ _,
      @Ch14.Interp.mk (world (twoEras Pers id)) (allImmortal _) (quality _) fun _ _ _ h => h.1,
      interp₁₅ _ (twoEras_regular _ _).2.1, interp₁₆ _, interp₁₈ _⟩,
    Pers.stranger, (false, false), trivial, fun n => n (.inr rfl)⟩

/-- Chapter 15 can be followed. Arjuna once strove, desiring and of unprepared self, did not see the soul, and died, taking the senses along into a new body (15.8, 15.11).
Now he has the marks of 15.5, sees the soul, knows Krishna as the supreme Person, has understood the teaching and has nothing left to do, and he fights. The sage, detached,
ought to seek the state of 15.4, and does not. -/
theorem prepared_arjuna_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ W.AtLifesEnd W.arjuna s ∧ (∃ o, W.Desires W.arjuna o s) ∧ @Ch06.Strives W R.meditation W.arjuna s ∧
      @Ch15.Unprepared W R.supreme W.arjuna s ∧ ¬ @Ch15.SeesSoul W R.supreme W.arjuna s ∧
      @Ch06.NewBodyAt W W.arjuna s now ∧ @Ch15.BringsSenses W R.supreme W.arjuna s now) ∧
    (@Ch15.MarksOfUndeluded W R.knower W.arjuna now ∧ @Ch15.SeesSoul W R.supreme W.arjuna now ∧
      @Ch15.KnowsSupremePerson W R.supreme W.arjuna now ∧ @Ch15.UnderstandsTeaching W R.supreme W.arjuna now ∧
      (∀ a, ¬ @Ch03.NeedsToDo W R.action W.arjuna a now) ∧ W.Occasion W.arjuna W.battle now ∧ W.Performs W.arjuna W.battle now) ∧
    ∃ p, @Ch15.OughtToSeek W R.supreme p now ∧ ¬ @Ch15.SeeksState W R.supreme p now :=
  have l : (twoEras Pers id).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have d : Destined (twoEras Pers id) .arjuna (false, true) := fun _ _ => ⟨(true, false), fun _ => rfl, h⟩
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨(false, true), fun _ => rfl, .inr rfl, ⟨false, l, rfl, trivial⟩, d, l, fun n => n l, ⟨false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩, nofun⟩,
    ⟨@Ch15.MarksOfUndeluded.mk (world (twoEras Pers id)) (knower _) _ _ h h (fun _ x => h x.1) h (fun _ x => h x.1) (fun e => absurd e h),
      h, h, .of_freed h, fun _ x => h x.1, .inr ⟨rfl, rfl⟩, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩)⟩,
    Pers.sage, ⟨nofun, by simp⟩, fun x => x.2 rfl⟩

/-- `twoEras`, except that Arjuna had not turned to Krishna in the first era, and so was one of the demoniac. -/
@[reducible] def lateTurn : Params :=
  { twoEras Pers id with
    unturned_greedy := fun _ l => l
    turned := fun p t => p ≠ .stranger ∧ (p = .arjuna → t.1 = true)
    turned_destined := fun h _ _ => ⟨(true, false), fun _ => rfl, by simp [h.1]⟩
    unturned := by
      rintro p ⟨a, b⟩ h
      cases p <;> cases a <;> simp_all }

/-- 16.19–20 do not say that the demoniac are lost forever. Arjuna, who here stands for anyone, was once demoniac: he died hating Krishna, was cast by him, entered
hell and was born again of a demoniac womb. Now he has turned to Krishna, is demoniac no more, and has attained him and release. Yet another is demoniac at all times
and never attains him, so the premises do not say that all will be freed either. -/
theorem demoniac_later_freed_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s u, W.le s u ∧ W.le u now ∧ @Ch16.HasNature W R.nature .demoniac W.arjuna s ∧ W.AtLifesEnd W.arjuna s ∧
      @Ch16.HatesKrishna W R.nature W.arjuna s ∧ @Ch16.CastByKrishna W R.nature W.arjuna s ∧ @Ch16.EntersHell W R.nature W.arjuna s ∧
      @Ch06.NewBodyAt W W.arjuna s u ∧ @Ch16.InDemoniacWomb W R.nature W.arjuna u) ∧
    (¬ @Ch16.HasNature W R.nature .demoniac W.arjuna now ∧ @Ch07.TakesRefuge W R.seeker W.arjuna now ∧
      @Ch04.AttainsKrishna W R.knowledge W.arjuna now ∧ W.Released W.arjuna now) ∧
    ∃ p, ∀ t, @Ch16.HasNature W R.nature .demoniac p t ∧ ¬ @Ch04.AttainsKrishna W R.knowledge p t :=
  have h : ¬ lateTurn.lost .arjuna (true, false) := by simp
  have n : ¬ lateTurn.turned .arjuna (false, true) := fun x => nomatch x.2 rfl
  have d : lateTurn.turned .arjuna (true, false) := ⟨nofun, fun _ => rfl⟩
  ⟨world lateTurn, reading _, all_hold _ (twoEras_regular Pers id),
    ⟨(false, true), (false, false), id, fun _ => rfl, n, .inr rfl, n, ⟨n, rfl⟩, ⟨n, rfl⟩, ⟨false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩, nofun⟩,
    ⟨fun x => x d, d, h, h⟩, Pers.stranger, fun _ => ⟨fun x => x.1 rfl, fun a => a (.inr rfl)⟩⟩

/-- Nor do they exclude it. Here someone is demoniac, and whoever is ever demoniac never attains Krishna. -/
theorem lost_forever_model : ∃ (W : World) (R : Reading W), AllHold W R ∧ (∃ p t, @Ch16.HasNature W R.nature .demoniac p t) ∧
    ∀ p t, @Ch16.HasNature W R.nature .demoniac p t → ∀ t', W.le t t' → ¬ @Ch04.AttainsKrishna W R.knowledge p t' :=
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), ⟨Pers.stranger, (false, false), fun x => x rfl⟩, by
    intro p t h t' _ n
    obtain rfl : p = Pers.stranger := Classical.not_not.1 h
    exact n (.inr rfl)⟩

/-- 16.1–5 and 16.21–24 fit a warrior. Arjuna shows all twenty-six divine qualities at once, is freed from the three gates, and does what scripture enjoins on him, here the
battle, without being one of the ritualists of 2.42–43. Another ought to forsake the gate of desire, and desires. -/
theorem divine_warrior_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    ((∀ q, @Ch16.ShowsDivine W R.devotee R.knower R.nature W.arjuna now q) ∧ @Ch16.FreedFromGates W R.nature W.arjuna now ∧
      @Ch16.ScriptureEnjoins W R.nature W.arjuna W.battle ∧ W.Occasion W.arjuna W.battle now ∧ W.Performs W.arjuna W.battle now ∧
      ¬ W.Ritualist W.arjuna now) ∧
    ∃ p o, @Ch16.OughtToForsake W R.nature p .desire now ∧ W.Desires p o now :=
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨shows_divine (twoEras Pers id) h, fun t l g => by
        have n : ¬ (twoEras Pers id).lost .arjuna t := (twoEras Pers id).freed_for_good h l
        cases g
        · exact fun ⟨_, d⟩ => n d.1
        · exact n
        · exact n,
      ⟨rfl, .inl rfl⟩, .inr ⟨rfl, rfl⟩, .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), fun r => h r.1⟩,
    Pers.stranger, false, nofun, .inr rfl, rfl, trivial⟩

/-- Chapter 16 does not say that scripture enjoins the battle. Here everything holds, the battle falls to Arjuna and he ought to fight it, and scripture enjoins nothing. -/
theorem scripture_silent_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∀ p a, ¬ @Ch16.ScriptureEnjoins W R.nature p a) ∧
      ∃ t, W.Occasion W.arjuna W.battle t ∧ W.Ought W.arjuna W.battle t :=
  have a := all_hold (twoEras Pers id) (twoEras_regular _ _)
  ⟨world (twoEras Pers id), { reading (twoEras Pers id) with nature := natureOf _ (fun _ _ => False) (twoEras Pers id).lost },
    { a with
           textual₁₆ := textual₁₆_of _ _ _ (fun _ h => h.elim), interp₁₆ := @Ch16.Interp.mk (world (twoEras Pers id)) (seeker _) (natureOf _ _ _) fun _ _ => Iff.rfl,
           textual₁₇ := textual₁₇_of _ _ (fun _ _ _ => Iff.rfl) _ _ _,
           textual₁₈ := (have u := Classical.choose_spec (free_later (twoEras Pers id)); textual₁₈_of _ _ _ _ _ u.1 u.2) },
    fun _ _ h => h, (true, false), .inr ⟨rfl, rfl⟩, .inr ⟨rfl, rfl⟩⟩

/-- Any choice of the kinds of faith, and of who has cast scripture aside, fits everything else. -/
theorem all_hold_with (r : P.Regular) (C : Pers → P.T → Prop) (F : Pers → P.T → Guna) :
    AllHold (world P) { reading P with nature := natureOf P (fun p a => p = .arjuna ∧ (a = .battle ∨ a = .work)) C, faith := faithOf P F } :=
  { all_hold P r with
    textual₁₆ := textual₁₆_of P _ C fun _ h => h.2
    interp₁₆ := @Ch16.Interp.mk (world P) (seeker P) (natureOf P _ C) fun _ _ => Iff.rfl
    textual₁₇ := textual₁₇_of P _ (fun _ _ _ => Iff.rfl) _ C F
    textual₁₈ := (have u := Classical.choose_spec (free_later P); textual₁₈_of _ _ _ _ _ u.1 u.2) }

/-- `twoEras`, except that Arjuna, deluded in the first era, has a sattvic phase there, and in it is not bound by action. -/
@[reducible] def deludedUnbound : Params :=
  { withQualities .sattva .sattva with
    unbound := fun p t => p = .arjuna ∧ t.1 = false ∧ t.2 = true
    unbound_calm := by rintro p ⟨a, b⟩ ⟨rfl, h, h'⟩ e; simp_all
    unbound_hopeful := by rintro p t ⟨rfl, _⟩ _ _; exact ⟨(true, false), fun _ => rfl, by simp⟩ }

/-- **The bridge `interp_bg_3_clinging_binds` does not follow from the rest.** Every other premise and bridge of chapters 2 to 18 holds here, and yet
Arjuna once was deluded, was attached to an act, and was not bound by action. So not even the narrower claim, that the *deluded* are bound, follows. He
desired nothing at that moment and did everything for sacrifice, which is why neither 5.12 nor 3.9 binds him; and he was not released either. That no
one released is deluded or desires is not refuted here. It is a test of logic and no reading of the Gita: 14.7 and 9.9 speak for the bridge. -/
theorem clinging_bridge_is_independent : ∃ (W : World) (R : Reading W), AllButClinging W R ∧
    ∃ t, W.Deluded W.arjuna t ∧ (∃ a, @Ch03.ClingsToAct W R.action W.arjuna a t) ∧ ¬ W.BoundByAction W.arjuna t ∧
      (∀ o, ¬ W.Desires W.arjuna o t) ∧ (∀ a, W.Performs W.arjuna a t → @Ch03.ActionVocab.ForSacrifice W R.action W.arjuna a t) ∧
      ¬ W.Released W.arjuna t :=
  have l : deludedUnbound.lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  ⟨world deludedUnbound, reading _,
    ⟨all_but_two deludedUnbound (twoEras_regular Pers id).1, otherBridges₃ _, interp₁₅ deludedUnbound (twoEras_regular Pers id).2.1⟩,
    (false, true), l, ⟨Deed.battle, l⟩, fun b => b.2 ⟨rfl, rfl, rfl⟩, fun _ d => (nomatch (d.2.1 : Guna.sattva = Guna.rajas)),
    fun _ _ _ _ => ⟨(true, false), fun _ => rfl, by simp⟩, fun n => n l⟩

/-- **17.1 is open.** Those Arjuna asks about, who cast scripture aside and sacrifice with faith, can have sattvic faith, sacrifice to the gods and desire nothing. In the first
world nobody who has cast scripture aside is perfect. In the second Arjuna, who has cast it aside, is perfect and released. All premises hold in both. -/
theorem scripture_question_is_open :
    (∃ (W : World) (R : Reading W), AllHold W R ∧
      (∃ p t, @Ch17.AskedAbout W R.knowledge R.nature R.faith p t ∧ @Ch17.FaithOf W R.faith p .sattva t ∧
        @Ch17.SacrificesTo W R.faith p .gods t ∧ ∀ o, ¬ W.Desires p o t) ∧
      ∀ p t, @Ch16.CastsAsideScripture W R.nature p t → ¬ @Ch12.Perfected W R.devotee p t) ∧
    ∃ (W : World) (R : Reading W), AllHold W R ∧
      ∃ p t, @Ch17.AskedAbout W R.knowledge R.nature R.faith p t ∧ @Ch17.FaithOf W R.faith p .sattva t ∧
        @Ch17.SacrificesTo W R.faith p .gods t ∧ (∀ o, ¬ W.Desires p o t) ∧ @Ch12.Perfected W R.devotee p t ∧ W.Released p t :=
  have l : (withQualities .sattva .sattva).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  ⟨⟨world (withQualities .sattva .sattva), reading _, all_hold _ (twoEras_regular Pers id),
      ⟨Pers.arjuna, (false, true),
        @Ch17.AskedAbout.mk (world (withQualities .sattva .sattva)) (knowledge _) (nature _) (faith _) _ _ l nofun ⟨.gods, .inl rfl, rfl⟩,
        rfl, ⟨.inl rfl, rfl⟩, fun _ d => (nomatch (d.2.1 : Guna.sattva = Guna.rajas))⟩,
      fun _ _ c n => n c⟩,
    ⟨world (twoEras Pers id), _, all_hold_with _ (twoEras_regular _ _) (fun _ _ => True) (twoEras Pers id).mood,
      Pers.arjuna, (true, false),
      @Ch17.AskedAbout.mk (world (twoEras Pers id)) (knowledge _) (natureOf _ _ _) (faithOf _ _) _ _ trivial nofun ⟨.gods, .inl rfl, rfl⟩,
      rfl, ⟨.inl rfl, rfl⟩, fun _ d => h d.1, h, h⟩⟩

/-- 17.2–3 do not say whether one's faith is fixed by birth. In the first world everyone always has the same faith. In the second Arjuna's was rajasic and is sattvic now, in another
body. The first also shows 17.4 beside 7.20: someone under rajas, desiring and resorting to other gods, has sattvic faith and sacrifices to the gods. -/
theorem faith_by_birth_is_open :
    (∃ (W : World) (R : Reading W), AllHold W R ∧
      (∀ p g t t', @Ch17.FaithOf W R.faith p g t ↔ @Ch17.FaithOf W R.faith p g t') ∧
      ∃ p o t, @Ch07.ResortsToOthers W R.seeker p t ∧ W.Desires p o t ∧ @GunaVocab.Predominates W R.guna p .rajas t ∧
        @Ch17.FaithOf W R.faith p .sattva t ∧ @Ch17.SacrificesTo W R.faith p .gods t) ∧
    ∃ (W : World) (R : Reading W), AllHold W R ∧
      let now := @Ch04.now W R.knowledge
      ∃ s, W.le s now ∧ @Ch17.FaithOf W R.faith W.arjuna .rajas s ∧ ¬ @Ch17.FaithOf W R.faith W.arjuna .sattva s ∧
        @Ch17.FaithOf W R.faith W.arjuna .sattva now ∧ ¬ @Ch17.FaithOf W R.faith W.arjuna .rajas now :=
  have n : ¬ Destined (twoEras Pers id) .stranger (false, true) :=
    fun d => let ⟨_, _, h⟩ := d _ id; h (.inr rfl)
  ⟨⟨world (twoEras Pers id), _, all_hold_with _ (twoEras_regular _ _) (twoEras Pers id).lost (fun _ _ => .sattva), fun _ _ _ _ => Iff.rfl,
      Pers.stranger, false, (false, true), n, ⟨.inr rfl, rfl, trivial⟩, rfl, rfl, ⟨.inr rfl, rfl⟩⟩,
    ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), (false, true), fun _ => rfl, rfl, nofun, rfl, nofun⟩⟩

/-- **A sattvic deed is not yet release** (17.11, 17.17, 17.20 with 14.6). Arjuna once, aspiring to liberation, sacrificed, gave and practiced austerity in the sattvic way, with sattva
predominating and no desire. Sattva bound him all the same; he died unreleased and was born again. -/
theorem sattvic_deed_is_not_release_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    ∃ s a q, W.le s now ∧ @Ch17.AspiresToLiberation W R.faith W.arjuna s ∧ @Ch17.SattvicSacrifice W R.nature R.faith W.arjuna a s ∧
      @Ch17.SattvicGift W R.faith W.arjuna a s ∧ @Ch17.SattvicAusterity W R.knowledge R.devotee R.knower R.nature R.faith W.arjuna q s ∧
      @GunaVocab.Predominates W R.guna W.arjuna .sattva s ∧ (∀ o, ¬ W.Desires W.arjuna o s) ∧ @Ch14.Binds W R.quality .sattva W.arjuna s ∧
      W.AtLifesEnd W.arjuna s ∧ ¬ W.Released W.arjuna s ∧ @Ch06.NewBodyAt W W.arjuna s now :=
  have l : (withQualities .sattva .sattva).lost .arjuna (false, true) := .inl ⟨rfl, rfl⟩
  have x : ¬ @World.SeeksResult (world (withQualities .sattva .sattva)) Pers.arjuna Deed.work (false, true) := fun h => nomatch h.2 rfl
  ⟨world (withQualities .sattva .sattva), reading _, all_hold _ (twoEras_regular Pers id),
    (false, true), Deed.work, .continence, fun _ => rfl, fun _ => rfl,
    @Ch17.SattvicSacrifice.mk (world (withQualities .sattva .sattva)) (nature _) (faith _) _ _ _ rfl (.inl rfl) ⟨rfl, .inr rfl⟩ x trivial,
    @Ch17.SattvicGift.mk (world (withQualities .sattva .sattva)) (faith _) _ _ _ rfl (.inl rfl) trivial trivial rfl,
    @Ch17.SattvicAusterity.mk (world (withQualities .sattva .sattva)) (knowledge _) (devotee _) (knower _) (nature _) (faith _) _ _ _
      (fun _ => rfl) nofun x (fun _ => rfl),
    rfl, fun _ d => (nomatch (d.2.1 : Guna.sattva = Guna.rajas)), ⟨l, rfl⟩, .inr rfl, fun n => n l, false, ⟨nofun, rfl⟩, fun w => nomatch w.2⟩

/-- The other kinds are not empty either. Someone without faith offers a tamasic sacrifice, of no use to him here or hereafter. Arjuna was once a harsh ascetic of 17.5–6, of demoniac resolve and yet not
of demoniac nature; his sacrifice was rajasic, his gifts and austerities rajasic and tamasic. Now he is released. -/
theorem lower_kinds_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ p a t, ¬ @Ch04.Faithful W R.knowledge p t ∧ @Ch17.TamasicSacrifice W R.knowledge R.nature R.faith p a t ∧
      ∀ s, ¬ @Ch17.Avails W R.faith p a s t) ∧
    (∃ s, W.le s now ∧ @Ch17.HarshAscetic W R.renunciation R.knower R.nature R.faith W.arjuna s ∧ @Ch17.DemoniacResolve W R.faith W.arjuna s ∧
      ¬ @Ch16.HasNature W R.nature .demoniac W.arjuna s ∧
      ∃ a, @Ch17.RajasicSacrifice W R.renunciation R.knower R.nature R.faith W.arjuna a s ∧
        @Ch17.RajasicGift W R.faith W.arjuna a s ∧ @Ch17.TamasicGift W R.faith W.arjuna a s) ∧
    (∃ s q, W.le s now ∧ @Ch17.RajasicAusterity W R.renunciation R.devotee R.knower R.nature R.faith W.arjuna q s ∧
      @Ch17.TamasicAusterity W R.devotee R.knower R.nature R.faith W.arjuna q s) ∧
    W.Released W.arjuna now :=
  have l : ∀ b, (twoEras Pers id).lost .arjuna (false, b) := fun _ => .inl ⟨rfl, rfl⟩
  have h : ¬ (twoEras Pers id).lost .arjuna (true, false) := by simp
  have n : ¬ (Pers.stranger = .stranger → (false, false).2 = true) := fun f => nomatch f rfl
  ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _),
    ⟨Pers.stranger, Deed.work, (false, false), n,
      @Ch17.TamasicSacrifice.mk (world (twoEras Pers id)) (knowledge _) (nature _) (faith _) _ _ _ rfl (.inl rfl) (fun e => nomatch e.1)
        (fun _ e => e rfl) n, fun _ => n⟩,
    ⟨(false, false), fun _ => rfl,
      @Ch17.HarshAscetic.mk (world (twoEras Pers id)) (renunciation _) (knower _) (nature _) (faith _) _ _ (l _) (fun e => e (l _)) (l _)
        ⟨false, l _, rfl, trivial⟩ ⟨false, l _, trivial⟩,
      l _, fun x => x nofun, Deed.work,
      @Ch17.RajasicSacrifice.mk (world (twoEras Pers id)) (renunciation _) (knower _) (nature _) (faith _) _ _ _ rfl (.inl rfl) ⟨l _, fun _ => rfl⟩
        (fun e => e (l _)),
      @Ch17.RajasicGift.mk (world (twoEras Pers id)) (faith _) _ _ _ rfl (.inl rfl) (.inl (l _)) (l _),
      @Ch17.TamasicGift.mk (world (twoEras Pers id)) (faith _) _ _ _ rfl (.inl rfl) nofun (l _)⟩,
    ⟨(false, true), .continence, fun _ => rfl,
      @Ch17.RajasicAusterity.mk (world (twoEras Pers id)) (renunciation _) (devotee _) (knower _) (nature _) (faith _) _ _ _ (fun _ => rfl) (l _)
        (fun e => e (l _)),
      @Ch17.TamasicAusterity.mk (world (twoEras Pers id)) (devotee _) (knower _) (nature _) (faith _) _ _ _ (fun _ => rfl) (l _) (l _) (.inl (l _))⟩,
    h⟩

/-- Free, and for Arjuna at least one moment after he was freed. -/
def Late (p : Pers) (n : Nat) : Prop := ¬ (line Pers id).lost p n ∧ (p = .arjuna → 4 ≤ n)

theorem late_ahead {p : Pers} {n : Nat} (h : ¬ (line Pers id).lost p n) : ∃ m, n ≤ m ∧ Late p m :=
  ⟨n + 4, Nat.le_add_right n 4, (line Pers id).freed_for_good h (Nat.le_add_right n 4), fun _ => Nat.le_add_left 4 n⟩

/-- `line`, except that Arjuna reaches the highest Goal at moment 3 and attains Krishna only at 4. -/
@[reducible] def goalFirst : Params :=
  { line Pers id with
    arrived := Late
    arrives := late_ahead
    arrived_unborn := fun h l => (line Pers id).freed_not_reborn h.1 l }

/-- `line`, except that Arjuna attains Krishna at moment 3 and reaches the highest Goal only at 4. -/
@[reducible] def krishnaFirst : Params :=
  { line Pers id with
    atGoal := Late
    reaches := late_ahead
    atGoal_unborn := fun h l => (line Pers id).freed_not_reborn h.1 l }

/-- **The bridge of chapter 15 is an assumption, in both directions.** With every textual premise and every other bridge of chapters 2 to 18, someone can be at the highest
Goal and not yet have attained Krishna, and someone can have attained Krishna and not yet be at the highest Goal. So the verses as encoded do not prove the link. -/
theorem goal_link_is_an_assumption :
    (∃ (W : World) (R : Reading W), AllButGoalLink W R ∧
      ∃ p t, @Ch06.AtHighestGoal W R.meditation p t ∧ ¬ @Ch04.AttainsKrishna W R.knowledge p t) ∧
    ∃ (W : World) (R : Reading W), AllButGoalLink W R ∧
      ∃ p t, @Ch04.AttainsKrishna W R.knowledge p t ∧ ¬ @Ch06.AtHighestGoal W R.meditation p t :=
  have h : ¬ (line Pers id).lost .arjuna 3 := by simp
  have n : ¬ Late .arjuna 3 := fun x => absurd (x.2 rfl) (by decide)
  ⟨⟨world goalFirst, reading _, all_but_goal_link goalFirst ⟨fun x => x.1, id⟩ fun _ _ => id, Pers.arjuna, (3 : Nat), h, n⟩,
    ⟨world krishnaFirst, reading _, all_but_goal_link krishnaFirst ⟨id, fun x => x.1⟩ fun _ _ => id, Pers.arjuna, (3 : Nat), h, n⟩⟩

/-! ## Chapter 1: Arjuna's argument -/

/-- The vocabulary of chapter 1. He speaks at `s`, holds the steps of his argument as long as he is lost, and is overcome by pity as long as he is lost. The prizes are the object `prizes`. Which families there
are, who belongs to them and ruins them, and what befalls them, are left as choices. -/
@[reducible] def despondency (s : P.T) (prizes : Bool) (Fam : Type) (kula : Fam) (Of : Pers → Fam → Prop) (Ruins : Pers → Fam → Prop)
    (Ill : Ch01.Ill → Fam → Prop) : @Ch01.DespondencyVocab (world P) :=
  @Ch01.DespondencyVocab.mk (world P)
    (onset := s)
    (Holds := fun x t => P.lost .arjuna t ∧ x ≠ .heardOfHell)
    (HasHeard := fun x _ => x = .heardOfHell)
    (OvercomeByPity := P.lost)
    (LaysDownBow := fun p t => p = .arjuna ∧ P.lost p t)
    (prize := fun _ => prizes)
    (yielding := .alms)
    (Family := Fam)
    (kula := kula)
    (OfFamily := Of)
    (RuinerOf := fun p f _ => Ruins p f)
    (Befalls := fun x f _ => Ill x f)

theorem textual₁ {s : P.T} (l : P.lost .arjuna s) (b : P.le s P.now) (prizes : Bool) {Fam : Type} {kula : Fam} {Of : Pers → Fam → Prop} (k : Of .arjuna kula)
    (Ruins : Pers → Fam → Prop) (Ill : Ch01.Ill → Fam → Prop) :
    @Ch01.Textual (world P) (knowledge P) (despondency P s prizes Fam kula Of Ruins Ill) :=
  @Ch01.Textual.mk (world P) (knowledge P) (despondency P s prizes Fam kula Of Ruins Ill) (.inr ⟨rfl, rfl⟩) l k (fun _ n => ⟨l, n⟩) rfl l ⟨rfl, l⟩ b

/-- All premises of chapters 1 to 18, textual and interpretive, together. -/
def AllWithCh01 (W : World) (R : Reading W) (V : @Ch01.DespondencyVocab W) : Prop := AllHold W R ∧ @Ch01.Textual W R.knowledge V

/-- Arjuna can hold his argument and later be free of it, in the same life. First he is overcome by pity, sorrows, holds every step of it, lays down his bow and does not fight. Then, in the same body, he
holds none of it, sorrows no more, and fights in karma-yoga without sin. -/
theorem despondent_then_free_model : ∃ (W : World) (R : Reading W) (V : @Ch01.DespondencyVocab W), AllWithCh01 W R V ∧
    let onset := @Ch01.onset W V
    let now := @Ch04.now W R.knowledge
    (@Ch01.OvercomeByPity W V W.arjuna onset ∧ W.Sorrowful W.arjuna onset ∧ (∀ x, x ≠ .heardOfHell → @Ch01.Holds W V x onset) ∧
      @Ch01.LaysDownBow W V W.arjuna onset ∧ ¬ W.Performs W.arjuna W.battle onset) ∧
    W.le onset now ∧ (∃ b, W.Wears W.arjuna b onset ∧ W.Wears W.arjuna b now) ∧
    (∀ x, ¬ @Ch01.Holds W V x now) ∧ ¬ @Ch01.OvercomeByPity W V W.arjuna now ∧ ¬ W.Sorrowful W.arjuna now ∧
      W.Performs W.arjuna W.battle now ∧ @Ch02.KarmaYoga W W.arjuna now ∧ ¬ W.IncursSin W.arjuna now :=
  have l : (line Pers id).lost .arjuna (2 : Nat) := .inl ⟨rfl, by decide⟩
  have h : ¬ (line Pers id).lost .arjuna (3 : Nat) := by simp
  have b : (2 : Nat) ≤ 3 := by decide
  ⟨world (line Pers id), reading _, despondency _ (2 : Nat) false Unit () (fun _ _ => True) (fun _ _ => False) (fun _ _ => False),
    ⟨all_hold _ (line_regular _ _), textual₁ (line Pers id) l b _ trivial _ _⟩,
    ⟨l, l, fun _ n => ⟨l, n⟩, ⟨rfl, l⟩, by
      rintro (x | ⟨x, _⟩ | ⟨_, _, x⟩)
      · exact nomatch x
      · exact nomatch x
      · exact (x l).elim (fun y => nomatch y) id⟩,
    b, ⟨true, ⟨nofun, rfl⟩, ⟨nofun, rfl⟩⟩, fun _ x => h x.1, h, h,
    .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), karma_yoga (line Pers id) _ _ h, fun x => h x.1⟩

/-- `twoEras`, except that the lost desire only the first of two objects. -/
@[reducible] def oneWant : Params := { twoEras Pers id with wants := fun o => o = false, wants_first := rfl }

/-- 1.32 can be sincere and still not be detachment. Arjuna desires neither victory, nor a kingdom, nor pleasures, refuses to fight, and desires something else. -/
theorem sincere_refusal_model : ∃ (W : World) (R : Reading W) (V : @Ch01.DespondencyVocab W), AllWithCh01 W R V ∧
    let onset := @Ch01.onset W V
    @Ch01.Claim W R.nature V .noHankering ∧ ¬ W.Performs W.arjuna W.battle onset ∧ W.IncursSin W.arjuna onset ∧
      ∃ o, W.Desires W.arjuna o onset ∧ ∀ k, o ≠ @Ch01.prize W V k :=
  have l : oneWant.lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  ⟨world oneWant, reading _, despondency _ (false, false) true Unit () (fun _ _ => True) (fun _ _ => False) (fun _ _ => False),
    ⟨all_hold oneWant (twoEras_regular Pers id), textual₁ oneWant l (fun _ => rfl) _ trivial _ _⟩,
    fun _ d => (nomatch (d.2.2 : true = false)), by
      rintro (x | ⟨x, _⟩ | ⟨_, _, x⟩)
      · exact nomatch x
      · exact nomatch x
      · exact (x l).elim (fun y => nomatch y) id,
    ⟨l, rfl⟩, false, ⟨l, rfl, rfl⟩, fun _ => nofun⟩

/-- `twoEras`, except that Arjuna fights in the phase of sin too, and is greedy only in it. -/
@[reducible] def greedyFighter : Params :=
  { twoEras Pers id with
    eager := fun _ => True
    greedy := fun p t => ((p = .arjuna ∧ t.1 = false) ∨ p = .stranger) ∧ (p = .arjuna → t.2 = false)
    greedy_lost := fun h => h.1
    unturned_greedy := fun h l => ⟨l, fun e => absurd (fun e' => nomatch e.symm.trans e') h⟩ }

/-- **One's duty is no excuse for greed.** Arjuna fights out of greed, desiring, and sins; another time he fights the same battle with equanimity, still not released, and does not sin (2.38). Here it is
true, as he says in 1.45, that to fight it out of greed is always a sin; and yet the battle is never the source of the sin (18.47), though other deeds can be. -/
theorem greedy_warrior_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    (∃ t, W.Performs W.arjuna W.battle t ∧ @Ch16.Greedy W R.nature W.arjuna t ∧ (∃ o, W.Desires W.arjuna o t) ∧ W.IncursSin W.arjuna t) ∧
    (∃ t, W.Performs W.arjuna W.battle t ∧ @Ch02.Yoga W W.arjuna t ∧ ¬ W.Released W.arjuna t ∧ ¬ W.IncursSin W.arjuna t) ∧
    (∀ V : @Ch01.DespondencyVocab W, @Ch01.Claim W R.nature V .sinOfGreed) ∧
    (∀ t, ¬ @Ch18.SourceOfSin W R.renounce W.arjuna W.battle t) ∧ ∃ a t, W.Performs W.arjuna a t ∧ @Ch18.SourceOfSin W R.renounce W.arjuna a t :=
  have l : ∀ b, greedyFighter.lost .arjuna (false, b) := fun _ => .inl ⟨rfl, rfl⟩
  ⟨world greedyFighter, reading _, all_hold greedyFighter (twoEras_regular Pers id),
    ⟨(false, false), .inr (.inr ⟨rfl, rfl, fun _ => .inr trivial⟩), ⟨l _, fun _ => rfl⟩, ⟨false, l _, rfl, trivial⟩, l _, rfl⟩,
    ⟨(false, true), .inr (.inr ⟨rfl, rfl, fun _ => .inl rfl⟩), fun _ _ => rfl, fun n => n (l _), nofun⟩,
    fun _ _ _ g => ⟨g.1, g.2 rfl⟩, fun _ h => h.2.2 ⟨rfl, rfl⟩, Deed.work, (false, false), .inl rfl, l _, rfl, nofun⟩

/-- **The chain about the family is left open.** Over one world in which everything of chapters 1 to 18 holds, and in which Arjuna fights: every step that Krishna leaves unanswered can be false; the whole
chain down to the fall of the forefathers can be true, all ills befalling Arjuna's own family; and every step but the first can be true, hell included. So no such step is proved or refuted. (All together
cannot be true once he fights free of desire, anger and greed: `Ch01.the_chain_breaks`.) -/
theorem family_chain_is_open : ∃ (W : World) (R : Reading W), (∃ t, W.Performs W.arjuna W.battle t) ∧
    (∃ V, AllWithCh01 W R V ∧ ∀ x, Ch01.fate x = .unanswered → ¬ @Ch01.Claim W R.nature V x) ∧
    (∃ V, AllWithCh01 W R V ∧ (∀ i t, @Ch01.Befalls W V i (@Ch01.kula W V) t) ∧
      ∀ x, Ch01.fate x = .unanswered → x ≠ .hellForRuiners → x ≠ .heardOfHell → @Ch01.Claim W R.nature V x) ∧
    ∃ V, AllWithCh01 W R V ∧ (∃ p f t, @Ch01.OfFamily W V p f ∧ (∀ i, @Ch01.Befalls W V i f t) ∧ @Ch16.EntersHell W R.nature p t) ∧
      ∀ x, Ch01.fate x = .unanswered → x ≠ .ruinsFamily → @Ch01.Claim W R.nature V x :=
  let P := twoEras Pers id
  have l : P.lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have b : P.le (false, false) P.now := fun _ => rfl
  have a := all_hold P (twoEras_regular _ _)
  have f : (world P).Performs Pers.arjuna Deed.battle (false, true) := .inr (.inr ⟨rfl, rfl, fun _ => .inl rfl⟩)
  have hell : ∀ (t : Bool × Bool), ∃ t', P.le t t' ∧ @Ch16.EntersHell (world P) (nature P) Pers.stranger t' :=
    fun t => ⟨(t.1, true), id, fun n => n rfl, rfl⟩
  have safe : ∀ t, ¬ @Ch16.EntersHell (world P) (nature P) Pers.sage t := fun _ h => h.1 nofun
  ⟨world P, reading P, ⟨(false, true), f⟩,
    -- each family suffers one ill only, and everyone is of every family
    ⟨despondency P (false, false) false Ch01.Ill .ruin (fun _ _ => True) (fun _ _ => False) (fun i f => i = f),
      ⟨a, textual₁ P l b _ trivial _ _⟩, by
        intro x e h
        cases x <;> first
          | (cases e; done)
          | exact nomatch (h _ (false, true) rfl).elim fun _ y => y.2
          | exact (h _ f).elim fun _ y => y.2.1
          | exact (h Pers.sage _ (false, true) (false, true) id (.inr trivial) rfl).elim fun t y => safe t y.2
          | exact (h Pers.sage _ (false, true) trivial rfl).elim fun t y => safe t y.2⟩,
    ⟨despondency P (false, false) false Unit () (fun _ _ => True) (fun _ _ => True) (fun _ _ => True),
      ⟨a, textual₁ P l b _ trivial _ _⟩, fun _ _ => trivial, by
        intro x e n₁ n₂
        cases x <;> first
          | (cases e; done)
          | exact absurd rfl n₁
          | exact absurd rfl n₂
          | exact fun _ t _ => ⟨t, id, trivial⟩
          | exact fun t _ => ⟨t, id, trivial, trivial⟩⟩,
    -- another family, the stranger's, suffers all of it
    ⟨despondency P (false, false) false Bool true (fun p f => (p = .arjuna ∧ f = true) ∨ (p = .stranger ∧ f = false)) (fun p f => p = .stranger ∧ f = false)
        (fun _ f => f = false),
      ⟨a, textual₁ P l b _ (.inl ⟨rfl, rfl⟩) _ _⟩,
      ⟨Pers.stranger, false, (false, true), .inr ⟨rfl, rfl⟩, fun _ => rfl, fun n => n rfl, rfl⟩, by
        intro x e n
        cases x <;> first
          | (cases e; done)
          | exact absurd rfl n
          | exact fun _ t h => ⟨t, id, h⟩
          | (intro p f s t _ o d
             have e : f = false := d
             subst e
             have e : p = .stranger := o.elim (·.1) fun o => o.elim (fun x => nomatch x.2) (·.1)
             subst e
             exact hell t)
          | (intro p f t o d
             have e : f = false := d
             subst e
             have e : p = .stranger := o.elim (fun x => nomatch x.2) (·.1)
             subst e
             exact hell t)⟩⟩

/-! ## Chapter 18: the whole way -/

/-- **From grief to 18.73, in one life.** At first Arjuna sorrows, holds every step of his argument, lays down his bow, resolves out of egoism not to fight, does not fight, and sins (2.33). When he answers, in the same body, his delusion and
doubt are gone and he holds none of it. He fights in karma-yoga, does not really kill, does not sin, and the battle is no source of sin. At the same moment he has taken refuge and given up all *dharmas*, and so 18.66 can be kept by one
who fights. -/
theorem the_whole_way_model : ∃ (W : World) (R : Reading W) (V : @Ch01.DespondencyVocab W), AllWithCh01 W R V ∧
    let onset := @Ch01.onset W V
    let answer := @Ch18.answer W R.renounce
    (W.Sorrowful W.arjuna onset ∧ (∀ x, x ≠ .heardOfHell → @Ch01.Holds W V x onset) ∧ @Ch01.LaysDownBow W V W.arjuna onset ∧
      @Ch18.ResolvesNot W R.renounce W.arjuna W.battle onset ∧ W.Proud W.arjuna onset ∧ ¬ W.Performs W.arjuna W.battle onset ∧ W.IncursSin W.arjuna onset) ∧
    W.le onset answer ∧ (∃ b, W.Wears W.arjuna b onset ∧ W.Wears W.arjuna b answer) ∧
    (¬ W.Deluded W.arjuna answer ∧ ¬ @Ch04.Doubting W R.knowledge W.arjuna answer ∧ ∀ x, ¬ @Ch01.Holds W V x answer) ∧
    (W.Performs W.arjuna W.battle answer ∧ @Ch02.KarmaYoga W W.arjuna answer ∧ ¬ @Ch04.ReallyDoes W R.knowledge W.arjuna W.battle answer ∧
      ¬ W.IncursSin W.arjuna answer ∧ ¬ @Ch18.SourceOfSin W R.renounce W.arjuna W.battle answer) ∧
    @Ch07.TakesRefuge W R.seeker W.arjuna answer ∧ @Ch18.GivesUpDharmas W R.renounce W.arjuna answer :=
  have l : (line Pers id).lost .arjuna (2 : Nat) := .inl ⟨rfl, by decide⟩
  have b : (2 : Nat) ≤ 3 := by decide
  let u := Classical.choose (free_later (line Pers id))
  have c : (3 : Nat) ≤ u := (Classical.choose_spec (free_later (line Pers id))).1
  have h : ¬ (line Pers id).lost .arjuna u := (Classical.choose_spec (free_later (line Pers id))).2
  ⟨world (line Pers id), reading _, despondency _ (2 : Nat) false Unit () (fun _ _ => True) (fun _ _ => False) (fun _ _ => False),
    ⟨all_hold _ (line_regular _ _), textual₁ (line Pers id) l b _ trivial _ _⟩,
    ⟨l, fun _ n => ⟨l, n⟩, ⟨rfl, l⟩, ⟨rfl, rfl, l, rfl⟩, l, by
      rintro (x | ⟨x, _⟩ | ⟨_, _, x⟩)
      · exact nomatch x
      · exact nomatch x
      · exact (x l).elim (fun y => nomatch y) id, l, rfl⟩,
    Nat.le_trans b c, ⟨true, ⟨nofun, rfl⟩, ⟨nofun, decide_eq_true (Nat.le_trans (by decide) c)⟩⟩, ⟨h, h, fun _ x => h x.1⟩,
    ⟨.inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩), karma_yoga (line Pers id) _ _ h, h, fun x => h x.1, fun x => h x.1⟩, nofun, h⟩

/-- **One Self or many, to the end.** With every premise of all the chapters but the first, and with someone who sees one entity in all (18.20) and someone who sees many (18.21), everyone can have the same Self, and no two persons need
share one. -/
theorem still_one_or_many :
    (∃ (W : World) (R : Reading W), AllHold W R ∧ (∃ p t, @Ch18.SeesOneInAll W R.renounce p t) ∧ (∃ p t, @Ch18.SeesManyDistinct W R.renounce p t) ∧
      ∀ p q, W.selfOf p = W.selfOf q) ∧
    ∃ (W : World) (R : Reading W), AllHold W R ∧ (∃ p t, @Ch18.SeesOneInAll W R.renounce p t) ∧ (∃ p t, @Ch18.SeesManyDistinct W R.renounce p t) ∧
      ∀ p q, W.selfOf p = W.selfOf q → p = q :=
  ⟨⟨world (twoEras Unit fun _ => ()), reading _, all_hold _ (twoEras_regular _ _), ⟨Pers.sage, (true, true), fun x => x.elim (fun y => nomatch y.1) nofun⟩, ⟨Pers.stranger, (true, true), .inr rfl⟩, fun _ _ => rfl⟩,
    ⟨world (twoEras Pers id), reading _, all_hold _ (twoEras_regular _ _), ⟨Pers.sage, (true, true), fun x => x.elim (fun y => nomatch y.1) nofun⟩, ⟨Pers.stranger, (true, true), .inr rfl⟩, fun _ _ h => h⟩⟩

/-- The lists of chapter 18 are not empty. Arjuna once left the battle, both out of delusion and out of fear of trouble (18.7–8), and was a rajasic and a tamasic agent. Now his fighting is a sattvic giving up (18.9) and a sattvic act (18.23), he is
a sattvic agent (18.26), and he has all that 18.51–53 ask of one on the way to Brahman. -/
theorem threefold_lists_model : ∃ (W : World) (R : Reading W), AllHold W R ∧
    let now := @Ch04.now W R.knowledge
    (∃ s, W.le s now ∧ @Ch18.TamasicTyaga W R.action W.arjuna W.battle s ∧ @Ch18.RajasicTyaga W R.renounce W.arjuna W.battle s ∧
      @Ch18.RajasicAgent W R.devotee R.nature R.renounce W.arjuna s ∧ @Ch18.TamasicAgent W R.renounce W.arjuna s ∧
      ∃ a, @Ch18.RajasicAction W R.renounce W.arjuna a s ∧ @Ch18.TamasicAction W R.renounce W.arjuna a s) ∧
    @Ch18.SattvicTyaga W R.action R.faith W.arjuna W.battle now ∧ @Ch18.SattvicAction W R.action R.renounce W.arjuna W.battle now ∧
      @Ch18.SattvicAgent W R.action R.nature R.renounce W.arjuna now ∧ @Ch18.WayToBrahman W R.meditation R.knower R.nature R.renounce W.arjuna now :=
  let P := twoEras Pers id
  have l : P.lost .arjuna (false, false) := .inl ⟨rfl, rfl⟩
  have h : ¬ P.lost .arjuna (true, false) := by simp [P]
  have f : (world P).Performs Pers.arjuna Deed.battle (true, false) := .inr (.inr ⟨rfl, rfl, fun e => absurd e h⟩)
  have r : @Ch18.LeavesUndone (world P) Pers.arjuna Deed.battle (false, false) := ⟨.inr ⟨rfl, rfl⟩, by
    rintro (x | ⟨x, _⟩ | ⟨_, _, x⟩)
    · exact nomatch x
    · exact nomatch x
    · exact (x l).elim (fun y => nomatch y) id⟩
  ⟨world P, reading P, all_hold P (twoEras_regular _ _),
    ⟨(false, false), fun _ => rfl, @Ch18.TamasicTyaga.mk (world P) (action P) _ _ _ (.inr ⟨rfl, rfl⟩) r l,
      @Ch18.RajasicTyaga.mk (world P) (renounce P) _ _ _ r l l,
      @Ch18.RajasicAgent.mk (world P) (devotee P) (nature P) (renounce P) _ _ ⟨false, l, trivial⟩ ⟨Deed.battle, l, nofun⟩ l (.inr ⟨nofun, l⟩) (fun x => x l) (fun x => nomatch x l),
      @Ch18.TamasicAgent.mk (world P) (renounce P) _ _ (fun x => x l) (fun m e => .inr ⟨by rintro rfl; simp at e, l⟩),
      Deed.work, @Ch18.RajasicAction.mk (world P) (renounce P) _ _ _ (.inl rfl) (.inr l) l, @Ch18.TamasicAction.mk (world P) (renounce P) _ _ _ (.inl rfl) l (fun _ => l)⟩,
    @Ch18.SattvicTyaga.mk (world P) (action P) (faith P) _ _ _ (.inr ⟨rfl, rfl⟩) f trivial h (fun x => h x.1),
    @Ch18.SattvicAction.mk (world P) (action P) (renounce P) _ _ _ (.inr ⟨rfl, rfl⟩) f h h (fun x => h x.1),
    @Ch18.SattvicAgent.mk (world P) (action P) (nature P) (renounce P) _ _ (fun _ => h) (fun x => x.elim (fun y => nomatch y.1) fun y => h y.2) h (.inl ⟨rfl, h⟩) (fun e => absurd e h),
    @Ch18.WayToBrahman.mk (world P) (meditation P) (knower P) (nature P) (renounce P) _ _ (fun _ => h) h (fun _ x => h x.1) h h h (fun _ m => .of_freed (P.freed_for_good h m)) h h h
      (fun _ x => h x.1) h h h⟩

end Gita.Model

/-- **No contradiction follows from the premises of all eighteen chapters together.** -/
theorem Gita.Ch18.consistent :
    ¬ ∀ (W : Gita.World) (R : Gita.Model.Reading W) (V : @Gita.Ch01.DespondencyVocab W), Gita.Model.AllWithCh01 W R V → False :=
  fun h => let ⟨W, R, V, a, _⟩ := Gita.Model.despondent_then_free_model
  h W R V a

/-- No contradiction follows from the premises of chapters 1 to 17 together. -/
theorem Gita.Ch01.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W)
      (Q : @Gita.Ch14.QualityVocab W) (U : @Gita.Ch15.SupremeVocab W)
      (X : @Gita.Ch16.NatureVocab W) (Y : @Gita.Ch17.FaithVocab W)
      (Z : @Gita.Ch01.DespondencyVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O →
      @Gita.Ch14.Textual W D G V K N S E T O Q → @Gita.Ch14.Interp W O Q →
      @Gita.Ch15.Textual W D V M S O U → @Gita.Ch15.Interp W K M →
      @Gita.Ch16.Textual W V K N M T O X → @Gita.Ch16.Interp W S X →
      @Gita.Ch17.Textual W K N E T O X Y → @Gita.Ch01.Textual W K Z → False :=
  fun h => let ⟨W, R, V, ⟨a, b⟩, _⟩ := Gita.Model.despondent_then_free_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower R.quality R.supreme R.nature R.faith V
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃ a.textual₁₄ a.interp₁₄ a.textual₁₅ a.interp₁₅ a.textual₁₆ a.interp₁₆ a.textual₁₇ b

/-- No contradiction follows from the premises of chapters 2 to 17 together. -/
theorem Gita.Ch17.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W)
      (Q : @Gita.Ch14.QualityVocab W) (U : @Gita.Ch15.SupremeVocab W)
      (X : @Gita.Ch16.NatureVocab W) (Y : @Gita.Ch17.FaithVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O →
      @Gita.Ch14.Textual W D G V K N S E T O Q → @Gita.Ch14.Interp W O Q →
      @Gita.Ch15.Textual W D V M S O U → @Gita.Ch15.Interp W K M →
      @Gita.Ch16.Textual W V K N M T O X → @Gita.Ch16.Interp W S X →
      @Gita.Ch17.Textual W K N E T O X Y → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower R.quality R.supreme R.nature R.faith
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃ a.textual₁₄ a.interp₁₄ a.textual₁₅ a.interp₁₅ a.textual₁₆ a.interp₁₆ a.textual₁₇

/-- No contradiction follows from the premises of chapters 2 to 16 together. -/
theorem Gita.Ch16.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W)
      (Q : @Gita.Ch14.QualityVocab W) (U : @Gita.Ch15.SupremeVocab W)
      (X : @Gita.Ch16.NatureVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O →
      @Gita.Ch14.Textual W D G V K N S E T O Q → @Gita.Ch14.Interp W O Q →
      @Gita.Ch15.Textual W D V M S O U → @Gita.Ch15.Interp W K M →
      @Gita.Ch16.Textual W V K N M T O X → @Gita.Ch16.Interp W S X → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower R.quality R.supreme R.nature
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃ a.textual₁₄ a.interp₁₄ a.textual₁₅ a.interp₁₅ a.textual₁₆ a.interp₁₆

/-- No contradiction follows from the premises of chapters 2 to 15 together. -/
theorem Gita.Ch15.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W)
      (Q : @Gita.Ch14.QualityVocab W) (U : @Gita.Ch15.SupremeVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O →
      @Gita.Ch14.Textual W D G V K N S E T O Q → @Gita.Ch14.Interp W O Q →
      @Gita.Ch15.Textual W D V M S O U → @Gita.Ch15.Interp W K M → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower R.quality R.supreme
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃ a.textual₁₄ a.interp₁₄ a.textual₁₅ a.interp₁₅

/-- No contradiction follows from the premises of chapters 2 to 14 together. -/
theorem Gita.Ch14.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W)
      (Q : @Gita.Ch14.QualityVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O →
      @Gita.Ch14.Textual W D G V K N S E T O Q → @Gita.Ch14.Interp W O Q → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower R.quality
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃ a.textual₁₄ a.interp₁₄

/-- No contradiction follows from the premises of chapters 2 to 13 together. -/
theorem Gita.Ch13.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W)
      (L : @Gita.FieldVocab W) (O : @Gita.Ch13.KnowerVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T →
      @Gita.Ch13.Textual W D K N M S T L O → @Gita.Ch13.Interp W O → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee R.field R.knower
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂
    a.textual₁₃ a.interp₁₃

/-- No contradiction follows from the premises of chapters 2 to 12 together. -/
theorem Gita.Ch12.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W) (T : @Gita.Ch12.DevoteeVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F →
      @Gita.Ch12.Textual W D V K N M S T → @Gita.Ch12.Interp W V M T → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision R.devotee a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁ a.textual₁₂ a.interp₁₂

/-- No contradiction follows from the premises of chapters 2 to 11 together. -/
theorem Gita.Ch11.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W)
      (F : @Gita.Ch11.VisionVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B →
      @Gita.Ch11.Textual W D S F → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti R.vision a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀ a.textual₁₁

/-- No contradiction follows from the premises of chapters 2 to 10 together. -/
theorem Gita.Ch10.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W) (B : @Gita.Ch10.VibhutiVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I →
      @Gita.Ch10.Textual W D K N M I B → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence R.vibhuti a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉ a.textual₁₀

/-- No contradiction follows from the premises of chapters 2 to 9 together. -/
theorem Gita.Ch09.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W)
      (I : @Gita.Ch09.ImmanenceVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E →
      @Gita.Ch09.Textual W D V K M S E I → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    R.immanence a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅
    a.textual₆ a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈ a.textual₉

/-- No contradiction follows from the premises of chapters 2 to 8 together. -/
theorem Gita.Ch08.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W) (E : @Gita.Ch08.DepartureVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S →
      @Gita.Ch08.Textual W K M S E → @Gita.Ch08.Interp W S E → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker R.departure
    a.textual₂ a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅ a.textual₆
    a.interp₆ a.textual₇ a.interp₇ a.textual₈ a.interp₈

/-- No contradiction follows from the premises of chapters 2 to 7 together. -/
theorem Gita.Ch07.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W)
      (S : @Gita.Ch07.SeekerVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M →
      @Gita.Ch07.Textual W D V K M S → @Gita.Ch07.Interp W K S → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation R.seeker a.textual₂
    a.interp₂ a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅ a.textual₆ a.interp₆
    a.textual₇ a.interp₇

/-- No contradiction follows from the premises of chapters 2 to 6 together. -/
theorem Gita.Ch06.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W) (M : @Gita.Ch06.MeditationVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N →
      @Gita.Ch06.Textual W D G V K N M → @Gita.Ch06.Interp W K M → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation R.meditation a.textual₂ a.interp₂
    a.textual₃ a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅ a.textual₆ a.interp₆

/-- No contradiction follows from the premises of chapters 2 to 5 together. -/
theorem Gita.Ch05.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W)
      (N : @Gita.Ch05.RenunciationVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K →
      @Gita.Ch05.Textual W V K N → @Gita.Ch05.Interp W N → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge R.renunciation a.textual₂ a.interp₂ a.textual₃
    a.interp₃ a.textual₄ a.interp₄ a.textual₅ a.interp₅

/-- No contradiction follows from the premises of chapters 2 to 4 together. -/
theorem Gita.Ch04.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (D : @Gita.DevotionVocab W)
      (V : @Gita.Ch03.ActionVocab W) (K : @Gita.Ch04.KnowledgeVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V →
      @Gita.Ch04.Textual W D V K → @Gita.Ch04.Interp W K → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.devotion R.action R.knowledge a.textual₂ a.interp₂ a.textual₃ a.interp₃
    a.textual₄ a.interp₄

/-- No contradiction follows from the premises of chapters 2 and 3 together. -/
theorem Gita.Ch03.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (V : @Gita.Ch03.ActionVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V → False :=
  fun h => let ⟨W, ⟨R, a⟩, _⟩ := Gita.Model.finite_model
  h W R.guna R.action a.textual₂ a.interp₂ a.textual₃ a.interp₃

/-- No contradiction follows from the chapter 2 premises. -/
theorem Gita.Ch02.consistent :
    ¬ ∀ W : Gita.World, @Gita.Ch02.Textual W → @Gita.Ch02.Interp W → False :=
  fun h => let ⟨W, ⟨_, a⟩, _⟩ := Gita.Model.finite_model
  h W a.textual₂ a.interp₂
