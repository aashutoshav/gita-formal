import Gita.Ch02
import Gita.Ch03

/-!
# Consistency of the premises of chapters 2 and 3

Every premise of `Ch02` and `Ch03`, textual and interpretive, holds in the concrete worlds
built here, so no contradiction follows from them (`Ch03.consistent`, `Ch02.consistent`).

The world has three persons: Krishna, Arjuna and an unnamed sage. One of them, never Krishna,
is *lost*: ruled by rajas, he desires, is deluded and is reborn, and he alternates between a
phase of equanimity and a phase of sin. The others are steady, at peace and released. All of
them are always at some ordinary work, as 3.5 requires. This is a device for checking
consistency, not a claim about what the Gita means.

The construction takes time, the Selves and the lost person as parameters, which gives:

* `finite_model`: every sort is finite. Time has two moments, each "later" than the other,
  like a wheel. Endless rebirth in finitely many moments requires such a cycle.
* `linear_time_model`: time is the natural numbers, so consistency does not rest on the cycle.
* `one_self_model`, `many_selves_model`: all persons share one Self, or no two do. Hence the
  premises as encoded leave that question open.
* `obedient_arjuna_model`: Arjuna is not the lost one. He fights in yoga, unattached, as he is
  told to, so the teaching can be followed without contradiction.
-/

namespace Gita.Model

inductive Pers | krishna | arjuna | sage
  deriving DecidableEq, Repr

/-- Acts: the battle, living on alms, and ordinary work. -/
inductive Deed | battle | alms | work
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
  /-- The one who is ruled by rajas. -/
  lost : Pers
  krishna_not_lost : Pers.krishna ≠ lost

variable (P : Params)

@[reducible] def sorts : Sorts where
  Time := P.T
  le := P.le
  le_refl := P.le_refl
  le_trans := P.le_trans
  Atman := P.A
  Body := Bool
  Contact := Unit
  Obj := Unit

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
    @onEntity (sorts P) (fun _ => False) (fun b => P.phase t = b) (fun _ => P.phase t = true) e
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
  Wears := fun p b t => if p = P.lost then P.phase t = b else b = true
  Released := fun p _ => p ≠ P.lost
  BoundByAction := fun p _ => p = P.lost
  Act := Deed
  battle := .battle
  RighteousBattle := fun a => a = .battle
  Svadharma := fun p a => p = .arjuna ∧ a = .battle
  BetterFor := fun p a a' => (p = .arjuna ∧ a = .battle) ∧ a' ≠ .battle
  Occasion := fun p a _ => a = .work ∨ (p = .arjuna ∧ a = .battle)
  Performs := fun p a t =>
    a = .work ∨ (p = .arjuna ∧ a = .battle ∧ (p = P.lost → P.phase t = true))
  Ought := fun p a _ => a = .work ∨ (p = .arjuna ∧ a = .battle)
  SlainIn := fun _ _ _ => False
  WinsIn := fun p a t => p = .arjuna ∧ a = .battle ∧ (p = P.lost → P.phase t = true)
  AttainsHeaven := fun _ => False
  EnjoysEarth := fun p => p = .arjuna
  IncursSin := fun p t => p = P.lost ∧ P.phase t = false
  AccruesVirtue := fun p t => p = P.lost ∧ P.phase t = false
  Infamous := fun p t => p = P.lost ∧ P.phase t = false
  HasRight := fun _ c => c = .action

@[reducible] def world : World where
  toAgency := agency P
  Learned := fun p => p ≠ P.lost
  Grieves := fun p _ _ => p = P.lost
  Tormented := fun p _ _ => p = P.lost
  EvenIn := fun p _ t => p = P.lost → P.phase t = true
  FitForImmortality := fun p _ => p ≠ P.lost
  SeeksResult := fun p _ _ => p = P.lost
  InclinedToInaction := fun p t => p = P.lost ∧ P.phase t = false
  Pitiable := fun p _ => p = P.lost
  Enlightened := fun p _ => p ≠ P.lost
  OnePointed := fun p _ => p ≠ P.lost
  Ritualist := fun p _ => p = P.lost
  DelightsInEnjoyment := fun p _ => p = P.lost
  Dispassionate := fun p _ => p ≠ P.lost
  SteadfastInSelf := fun p _ => p ≠ P.lost
  Steady := fun p _ => p ≠ P.lost
  Disciplined := fun p _ => p ≠ P.lost
  ContentInSelf := fun p _ => p ≠ P.lost
  DwellsOn := fun p _ _ => p = P.lost
  AttachedTo := fun p _ _ => p = P.lost
  Desires := fun p _ _ => p = P.lost
  Taste := fun p _ _ => p = P.lost
  Longs := fun p _ => p = P.lost
  Perturbed := fun p _ => p = P.lost
  Fearful := fun p _ => p = P.lost
  Angry := fun p _ => p = P.lost
  Deluded := fun p _ => p = P.lost
  MemoryFailed := fun p _ => p = P.lost
  UnderstandingLost := fun p _ => p = P.lost
  Ruined := fun p _ => p = P.lost
  Abstinent := fun _ _ => True
  Withdrawn := fun p _ => p ≠ P.lost
  SensesControlled := fun p _ => p ≠ P.lost
  FollowsSenses := fun p _ => p = P.lost
  FreeOfLikesDislikes := fun p _ => p ≠ P.lost
  SeenSupreme := fun p _ => p ≠ P.lost
  Serene := fun p _ => p ≠ P.lost
  Sorrowful := fun p _ => p = P.lost
  Meditative := fun p _ => p ≠ P.lost
  Peaceful := fun p _ => p ≠ P.lost
  Happy := fun p _ => p ≠ P.lost
  MeAndMine := fun p _ => p = P.lost
  Proud := fun p _ => p = P.lost
  InBrahman := fun p _ => p ≠ P.lost
  AtLifesEnd := fun p _ => p ≠ P.lost
  OneWithBrahman := fun p _ => p ≠ P.lost

@[reducible] def gunas : @GunaVocab (world P) :=
  @GunaVocab.mk (world P) fun p g _ =>
    (p = P.lost ∧ g = .rajas) ∨ (p ≠ P.lost ∧ g = .sattva)

/-- The vocabulary of chapter 3. -/
@[reducible] def action : @Ch03.ActionVocab (world P) :=
  @Ch03.ActionVocab.mk (world P)
    (Obligatory := fun p a => a = .work ∨ (p = .arjuna ∧ a = .battle))
    (NeedsToDo := fun p a _ => p = P.lost ∧ a = .work)
    (ForGod := fun p _ _ => p ≠ P.lost)
    (Impels := fun g p _ _ => (p = P.lost ∧ g = .rajas) ∨ (p ≠ P.lost ∧ g = .sattva))
    (ThinksDoer := fun p _ => p = P.lost)
    (KnowsGunas := fun p _ => p ≠ P.lost)
    (OrgansRestrained := fun p t => p = P.lost ∧ P.phase t = false)
    (Hypocrite := fun p t => p = P.lost ∧ P.phase t = false)
    (Excels := fun p _ => p ≠ P.lost)
    (EatsRemnants := fun p _ => p ≠ P.lost)
    (CooksForSelf := fun p t => p = P.lost ∧ P.phase t = false)
    (FollowsWheel := fun p t => p = P.lost → P.phase t = true)
    (LivesInVain := fun p t => p = P.lost ∧ P.phase t = false)
    (Superior := fun p => p = .krishna)
    (FaultFinder := fun p _ => p = P.lost)
    (KnowledgeCovered := fun p _ => p = P.lost)
    (KnowsSelfBeyondIntellect := fun p _ => p ≠ P.lost)
    (alms := .alms)
    (ArisesFrom := fun x y => (x, y) ∈ [(.creatures, .food), (.food, .rain),
      (.rain, .sacrifice), (.sacrifice, .action), (.action, .veda), (.veda, .immutable)])
    (HigherThan := fun x y => (x, y) ∈ [(.organs, .body), (.mind, .organs),
      (.intellect, .mind), (.self, .intellect)])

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
    Agency.IncursSin, Agency.AccruesVirtue, Agency.Infamous, Agency.HasRight, World.Learned,
    World.Grieves, World.Tormented, World.EvenIn, World.FitForImmortality,
    World.SeeksResult, World.InclinedToInaction, World.Pitiable, World.Enlightened,
    World.OnePointed, World.Ritualist, World.DelightsInEnjoyment, World.Dispassionate,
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
    intro p b t w r
    have e : p = P.lost := Classical.not_not.1 r
    subst e
    obtain ⟨t', l, h⟩ := P.recurs t (!b)
    have w : P.phase t = b := by compute
    exact ⟨t', !b, l, by compute, by compute, by compute⟩
  case bg_2_23 => exact fun _ _ h => h
  case bg_2_24_omnipresent => exact fun _ _ => trivial
  case bg_2_25_unmanifest => exact fun _ _ h => h
  case bg_2_27_death =>
    intro b t _
    obtain ⟨t', l, h⟩ := P.recurs t (!b)
    exact ⟨t', l, by compute⟩
  case bg_2_27_grief => exact fun _ _ h => h
  case bg_2_28 => exact fun b => off_on_off P b
  case bg_2_51_unborn =>
    intro p t r t' b _ w
    have r : p ≠ P.lost := r
    compute
  -- "from A arises B": here B already holds at the same moment
  case bg_2_62_attachment => exact fun _ _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_62_desire => exact fun _ _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_62_anger => exact fun _ _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_delusion => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_memory => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_understanding => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_63_ruin => exact fun _ t h => ⟨t, P.le_refl t, h⟩
  case bg_2_71 => exact fun _ _ h => @Ch02.Relinquished.no_longing (world P) _ _ h
  case bg_2_72_state => exact fun _ _ h => @Ch02.Relinquished.no_longing (world P) _ _ h
  case bg_2_43_desire => exact fun _ _ h => ⟨(), h⟩
  case bg_2_57 => exact fun _ _ h _ => h ()
  case bg_2_59_taste => exact fun _ _ _ h => ⟨(), Classical.not_not.1 h⟩
  case bg_2_53 => exact fun _ h _ e => absurd e h
  case bg_2_33_sin =>
    intro t _ n
    have n : ¬ (Pers.arjuna = P.lost → P.phase t = true) := fun h => n (.inr ⟨rfl, rfl, h⟩)
    exact Classical.not_imp.1 n |>.imp id (by simp)
  case bg_2_34 =>
    intro t _ n
    have n : ¬ (Pers.arjuna = P.lost → P.phase t = true) := fun h => n (.inr ⟨rfl, rfl, h⟩)
    exact Classical.not_imp.1 n |>.imp id (by simp)
  case bg_2_50 =>
    intro p t y
    have y : p = P.lost → P.phase t = true := y .gainLoss
    constructor <;> (rintro ⟨e, h⟩; simp [y e] at h)
  case bg_2_51 => exact fun _ _ _ h => ⟨h .work, h .work⟩
  all_goals (intros; compute)

theorem interp : @Ch02.Interp (world P) := by
  apply @Ch02.Interp.mk (world P)
  case interp_2_12_generalizes => exact fun _ _ => ⟨P.start, trivial⟩
  case interp_battle_two_outcomes =>
    exact fun t h => ⟨t, P.le_refl t, Or.inr (h.resolve_left (nomatch ·))⟩
  case interp_disciplined_is_yoga => exact fun _ _ h _ e => absurd e h
  case interp_2_47_universal =>
    exact fun _ => ⟨⟨fun h _ => h, fun h => h .arjuna⟩, ⟨fun h _ => h, fun h => h .arjuna⟩⟩
  all_goals (intros; compute)

/-- `compute`, with the vocabulary of chapter 3 as well. -/
macro "compute₃" : tactic => `(tactic| simp_all [world, agency, cosmos, sorts, onEntity, gunas,
    action, Agency.Performs, Agency.Occasion, Agency.Ought, Agency.IncursSin, Agency.Svadharma,
    Agency.BetterFor, Agency.OfVarna, Agency.BoundByAction, Agency.krishna, Agency.arjuna,
    Agency.battle, World.Deluded, World.Ruined, World.Desires, World.DwellsOn, World.Enlightened,
    World.ContentInSelf, World.SeeksResult, World.SeenSupreme, World.DelightsInEnjoyment,
    World.SteadfastInSelf, World.AttachedTo,
    GunaVocab.Predominates, Ch03.ActionVocab.Obligatory, Ch03.ActionVocab.NeedsToDo,
    Ch03.ActionVocab.ForGod, Ch03.ActionVocab.Impels, Ch03.ActionVocab.ThinksDoer,
    Ch03.ActionVocab.KnowsGunas, Ch03.ActionVocab.OrgansRestrained,
    Ch03.ActionVocab.Hypocrite, Ch03.ActionVocab.Excels, Ch03.ActionVocab.EatsRemnants,
    Ch03.ActionVocab.CooksForSelf, Ch03.ActionVocab.FollowsWheel,
    Ch03.ActionVocab.LivesInVain, Ch03.ActionVocab.Superior, Ch03.ActionVocab.FaultFinder,
    Ch03.ActionVocab.KnowledgeCovered, Ch03.ActionVocab.KnowsSelfBeyondIntellect,
    Ch03.ActionVocab.alms, Ch03.ActionVocab.ArisesFrom, Ch03.ActionVocab.HigherThan])

theorem unattached_iff (p : Pers) (t : P.T) :
    @Ch03.Unattached (world P) p t ↔ p ≠ P.lost :=
  ⟨fun u => @Ch03.Unattached.results (world P) p t u .work,
   fun h => @Ch03.Unattached.mk (world P) p t (fun _ => h) (fun _ => h)⟩

theorem textual₃ : @Ch03.Textual (world P) (gunas P) (action P) := by
  apply @Ch03.Textual.mk (world P) (gunas P) (action P)
  case bg_3_4 =>
    intro h
    obtain ⟨t, _, e⟩ := P.recurs P.start false
    exact h P.lost t ⟨rfl, e⟩ rfl
  case bg_3_5 => exact fun _ _ => ⟨.work, .inl rfl⟩
  case bg_3_5_gunas =>
    intro p _ _ _
    by_cases h : p = P.lost
    · exact ⟨.rajas, .inl ⟨h, rfl⟩⟩
    · exact ⟨.sattva, .inr ⟨h, rfl⟩⟩
  case bg_3_7 => exact fun _ _ h _ _ => h
  case bg_3_19 => exact fun p _ t _ _ u => ⟨t, P.le_refl t, (unattached_iff P p t).1 u⟩
  case bg_3_21 =>
    rintro p a t e h
    have e : p = .krishna := e
    subst e
    have h : a = .work := h.resolve_right (nomatch ·.1)
    exact ⟨Pers.arjuna, t, nofun, P.le_refl t, .inl h⟩
  case bg_3_22_no_duty => exact fun _ _ h => P.krishna_not_lost h.1
  case bg_3_22_nothing_sought => exact fun _ _ => P.krishna_not_lost
  case bg_3_28 => exact fun p t h => (unattached_iff P p t).2 h
  case bg_3_29 => exact fun _ _ h => ⟨.work, h⟩
  case bg_3_31 => exact fun p t h => @Ch03.Teaching.no_expectation (world P) (action P) p t h .work
  case bg_3_37_sin => exact fun _ _ h => ⟨(), h.1⟩
  all_goals (intros; compute₃)

theorem interp₃ : @Ch03.Interp (world P) (gunas P) (action P) := by
  apply @Ch03.Interp.mk (world P) (gunas P) (action P)
  all_goals (intros; compute₃)

/-! ## Instances -/

/-- Two moments, each later than the other. -/
@[reducible] def wheel (A : Type) (s : Pers → A) (lost : Pers := .arjuna)
    (h : Pers.krishna ≠ lost := by decide) : Params where
  T := Bool
  start := false
  le := fun _ _ => True
  le_refl := fun _ => trivial
  le_trans := fun _ _ => trivial
  phase := id
  recurs := fun _ b => ⟨b, trivial, rfl⟩
  A := A
  selfOf := s
  lost := lost
  krishna_not_lost := h

/-- Time as the natural numbers, alternating phase at each step. -/
@[reducible] def line (A : Type) (s : Pers → A) (lost : Pers := .arjuna)
    (h : Pers.krishna ≠ lost := by decide) : Params where
  T := Nat
  start := 0
  le := (· ≤ ·)
  le_refl := Nat.le_refl
  le_trans := Nat.le_trans
  phase := fun n => n % 2 == 1
  recurs := fun n b => by
    by_cases h : (n % 2 == 1) = b
    · exact ⟨n, Nat.le_refl n, h⟩
    · refine ⟨n + 1, Nat.le_succ n, ?_⟩
      have : n % 2 = 0 ∨ n % 2 = 1 := by omega
      rcases this with e | e
      · have : (n + 1) % 2 = 1 := by omega
        cases b <;> simp_all
      · have : (n + 1) % 2 = 0 := by omega
        cases b <;> simp_all
  A := A
  selfOf := s
  lost := lost
  krishna_not_lost := h

/-- Finite: some list contains every element. -/
def Listable (α : Type) : Prop := ∃ l : List α, ∀ a, a ∈ l

/-- All premises of chapters 2 and 3, textual and interpretive, together. -/
def AllHold (W : World) (G : @GunaVocab W) (V : @Ch03.ActionVocab W) : Prop :=
  (@Ch02.Textual W ∧ @Ch02.Interp W) ∧ @Ch03.Textual W G V ∧ @Ch03.Interp W G V

/-- Some reading of the chapter 3 vocabulary makes everything hold in `W`. -/
def Holds (W : World) : Prop := ∃ G V, AllHold W G V

theorem all_hold : AllHold (world P) (gunas P) (action P) :=
  ⟨⟨textual P, interp P⟩, textual₃ P, interp₃ P⟩

theorem holds : Holds (world P) := ⟨_, _, all_hold P⟩

theorem finite_model : ∃ W : World, Holds W ∧ Listable W.Time ∧ Listable W.Atman ∧
    Listable W.Body ∧ Listable W.Contact ∧ Listable W.Obj ∧ Listable W.Person ∧
    Listable W.Act := by
  have bools : Listable Bool := ⟨[true, false], by intro b; cases b <;> simp⟩
  have perss : Listable Pers := ⟨[.krishna, .arjuna, .sage], by intro p; cases p <;> simp⟩
  have deeds : Listable Deed := ⟨[.battle, .alms, .work], by intro p; cases p <;> simp⟩
  have units : Listable Unit := ⟨[()], by simp⟩
  exact ⟨world (wheel Pers id), holds _, bools, perss, bools, units, units, perss, deeds⟩

theorem linear_time_model : ∃ W : World, Holds W ∧
    (∀ t t', W.le t t' → W.le t' t → t = t') ∧ ∀ t t', W.le t t' ∨ W.le t' t :=
  ⟨world (line Pers id), holds _, fun _ _ => Nat.le_antisymm, Nat.le_total⟩

/-- Everyone may share one Self. -/
theorem one_self_model : ∃ W : World, Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q :=
  ⟨world (wheel Unit fun _ => ()), holds _,
    ⟨Pers.krishna, Pers.arjuna, nofun⟩, fun _ _ => rfl⟩

/-- Everyone may have their own Self. -/
theorem many_selves_model : ∃ W : World, Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q → p = q :=
  ⟨world (wheel Pers id), holds _, ⟨Pers.krishna, Pers.arjuna, nofun⟩, fun _ _ h => h⟩

/-! ## The hypotheses of the main theorems can be met -/

theorem relinquished (p : Pers) (h : p ≠ P.lost) (t : P.T) :
    @Ch02.Relinquished (world P) p t :=
  @Ch02.Relinquished.mk (world P) _ _ (fun _ => h) h h h

theorem karma_yoga (p : Pers) (h : p ≠ P.lost) (t : P.T) : @Ch02.KarmaYoga (world P) p t :=
  @Ch02.KarmaYoga.mk (world P) _ _ (fun _ e => absurd e h) (fun _ => h) (fun e => h e.1)

theorem follows_teaching (p : Pers) (h : p ≠ P.lost) (t : P.T) :
    @Ch03.Teaching (world P) (action P) p t :=
  @Ch03.Teaching.mk (world P) (action P) _ _ (fun _ _ => h) h h (fun _ => h) h

/-- With Arjuna as the lost one, the model contains a released embodied person at life's end
who has relinquished, a sinful moment and a dutiful one, and someone who dwells on objects
while holding back the organs of action. -/
theorem not_degenerate : ∃ (W : World) (G : @GunaVocab W) (V : @Ch03.ActionVocab W),
    AllHold W G V ∧
    (∃ p t b, W.Wears p b t ∧ W.Released p t ∧ @Ch02.Relinquished W p t ∧
      @Ch02.KarmaYoga W p t ∧ W.AtLifesEnd p t) ∧
    (∃ t, W.IncursSin W.arjuna t) ∧
    (∃ t, W.Performs W.arjuna W.battle t ∧ @Ch02.Yoga W W.arjuna t) ∧
    (∃ p o t, W.DwellsOn p o t ∧ @Ch03.OrgansRestrained W V p t) :=
  have h : Pers.sage ≠ (wheel Pers id).lost := nofun
  ⟨world (wheel Pers id), _, _, all_hold _,
    ⟨Pers.sage, true, true, rfl, h, relinquished _ _ h true, karma_yoga _ _ h true, h⟩,
    ⟨false, rfl, rfl⟩, ⟨true, .inr ⟨rfl, rfl, fun _ => rfl⟩, fun _ _ => rfl⟩,
    ⟨Pers.arjuna, (), false, rfl, rfl, rfl⟩⟩

/-- Arjuna can do all he is told: with the battle before him he fights, in karma-yoga,
unattached, following 3.30, and with steady wisdom. -/
theorem obedient_arjuna_model : ∃ (W : World) (G : @GunaVocab W) (V : @Ch03.ActionVocab W),
    AllHold W G V ∧ ∃ t, W.Occasion W.arjuna W.battle t ∧ W.Performs W.arjuna W.battle t ∧
      @Ch02.KarmaYoga W W.arjuna t ∧ @Ch03.Unattached W W.arjuna t ∧
      @Ch03.Teaching W V W.arjuna t ∧ W.Steady W.arjuna t :=
  have h : Pers.arjuna ≠ (wheel Pers id .sage).lost := nofun
  ⟨world (wheel Pers id .sage), _, _, all_hold _, true, .inr ⟨rfl, rfl⟩,
    .inr ⟨rfl, rfl, fun _ => rfl⟩, karma_yoga _ _ h true, (unattached_iff _ _ _).2 h,
    follows_teaching _ _ h true, h⟩

end Gita.Model

/-- No contradiction follows from the premises of chapters 2 and 3 together. -/
theorem Gita.Ch03.consistent :
    ¬ ∀ (W : Gita.World) (G : @Gita.GunaVocab W) (V : @Gita.Ch03.ActionVocab W),
      @Gita.Ch02.Textual W → @Gita.Ch02.Interp W →
      @Gita.Ch03.Textual W G V → @Gita.Ch03.Interp W G V → False :=
  fun h => let ⟨W, ⟨G, V, ⟨t, i⟩, t₃, i₃⟩, _⟩ := Gita.Model.finite_model
  h W G V t i t₃ i₃

/-- No contradiction follows from the chapter 2 premises. -/
theorem Gita.Ch02.consistent :
    ¬ ∀ W : Gita.World, @Gita.Ch02.Textual W → @Gita.Ch02.Interp W → False :=
  fun h => let ⟨W, ⟨_, _, ⟨t, i⟩, _⟩, _⟩ := Gita.Model.finite_model
  h W t i
