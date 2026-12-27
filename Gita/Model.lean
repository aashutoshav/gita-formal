import Gita.Ch02

/-!
# Consistency of the chapter 2 premises

Every premise of `Ch02.Textual` and `Ch02.Interp` holds in the concrete worlds built here, so
no contradiction follows from them (`Ch02.consistent`).

The world has three persons. Arjuna alternates between a phase in which he fights with
equanimity and one in which he declines and sins; throughout he grieves, desires, is deluded
and is reborn. Krishna and an unnamed sage are steady, at peace and released. This is a
device for checking consistency, not a claim about what the Gita means.

The construction takes time and the Selves as parameters, which gives:

* `finite_model`: every sort is finite. Time has two moments, each "later" than the other,
  like a wheel. Endless rebirth in finitely many moments requires such a cycle.
* `linear_time_model`: time is the natural numbers, so consistency does not rest on the cycle.
* `one_self_model`, `many_selves_model`: all persons share one Self, or no two do. Hence the
  chapter 2 premises as encoded leave that question open.
-/

namespace Gita.Model

inductive Pers | krishna | arjuna | sage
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
  Wears := fun p b t => if p = .arjuna then P.phase t = b else b = true
  Released := fun p _ => p ≠ .arjuna
  BoundByAction := fun p _ => p = .arjuna
  Act := Bool
  battle := true
  RighteousBattle := fun a => a = true
  Svadharma := fun p a => p = .arjuna ∧ a = true
  BetterFor := fun p a a' => p = .arjuna ∧ a = true ∧ a' = false
  Occasion := fun p a _ => p = .arjuna ∧ a = true
  Performs := fun p a t => p = .arjuna ∧ a = true ∧ P.phase t = true
  Ought := fun p a _ => p = .arjuna ∧ a = true
  SlainIn := fun _ _ _ => False
  WinsIn := fun p a t => p = .arjuna ∧ a = true ∧ P.phase t = true
  AttainsHeaven := fun _ => False
  EnjoysEarth := fun p => p = .arjuna
  IncursSin := fun p t => p = .arjuna ∧ P.phase t = false
  AccruesVirtue := fun p t => p = .arjuna ∧ P.phase t = false
  Infamous := fun p t => p = .arjuna ∧ P.phase t = false
  HasRight := fun _ c => c = .action

@[reducible] def world : World where
  toAgency := agency P
  Learned := fun p => p ≠ .arjuna
  Grieves := fun p _ _ => p = .arjuna
  Tormented := fun p _ _ => p = .arjuna
  EvenIn := fun p _ t => p = .arjuna → P.phase t = true
  FitForImmortality := fun p _ => p ≠ .arjuna
  SeeksResult := fun p _ _ => p = .arjuna
  InclinedToInaction := fun p t => p = .arjuna ∧ P.phase t = false
  Pitiable := fun p _ => p = .arjuna
  Enlightened := fun p _ => p ≠ .arjuna
  OnePointed := fun p _ => p ≠ .arjuna
  Ritualist := fun p _ => p = .arjuna
  DelightsInEnjoyment := fun p _ => p = .arjuna
  Dispassionate := fun p _ => p ≠ .arjuna
  SteadfastInSelf := fun p _ => p ≠ .arjuna
  Steady := fun p _ => p ≠ .arjuna
  Disciplined := fun p _ => p ≠ .arjuna
  ContentInSelf := fun p _ => p ≠ .arjuna
  DwellsOn := fun p _ _ => p = .arjuna
  AttachedTo := fun p _ _ => p = .arjuna
  Desires := fun p _ _ => p = .arjuna
  Taste := fun p _ _ => p = .arjuna
  Longs := fun p _ => p = .arjuna
  Perturbed := fun p _ => p = .arjuna
  Fearful := fun p _ => p = .arjuna
  Angry := fun p _ => p = .arjuna
  Deluded := fun p _ => p = .arjuna
  MemoryFailed := fun p _ => p = .arjuna
  UnderstandingLost := fun p _ => p = .arjuna
  Ruined := fun p _ => p = .arjuna
  Abstinent := fun _ _ => True
  Withdrawn := fun p _ => p ≠ .arjuna
  SensesControlled := fun p _ => p ≠ .arjuna
  FollowsSenses := fun p _ => p = .arjuna
  FreeOfLikesDislikes := fun p _ => p ≠ .arjuna
  SeenSupreme := fun p _ => p ≠ .arjuna
  Serene := fun p _ => p ≠ .arjuna
  Sorrowful := fun p _ => p = .arjuna
  Meditative := fun p _ => p ≠ .arjuna
  Peaceful := fun p _ => p ≠ .arjuna
  Happy := fun p _ => p ≠ .arjuna
  MeAndMine := fun p _ => p = .arjuna
  Proud := fun p _ => p = .arjuna
  InBrahman := fun p _ => p ≠ .arjuna
  AtLifesEnd := fun p _ => p = .sage
  OneWithBrahman := fun p _ => p ≠ .arjuna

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
    have e : p = .arjuna := Classical.not_not.1 r
    subst e
    obtain ⟨t', l, h⟩ := P.recurs t (!b)
    have w : P.phase t = b := w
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
    have r : p ≠ .arjuna := r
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
  case bg_2_50 =>
    intro p t y
    have y : p = .arjuna → P.phase t = true := y .gainLoss
    constructor <;> (rintro ⟨e, h⟩; simp [y e] at h)
  case bg_2_51 => exact fun _ _ _ h => ⟨h true, h true⟩
  all_goals (intros; compute)

theorem interp : @Ch02.Interp (world P) := by
  apply @Ch02.Interp.mk (world P)
  case interp_2_12_generalizes => exact fun _ _ => ⟨P.start, trivial⟩
  case interp_battle_two_outcomes => exact fun t h => ⟨t, P.le_refl t, Or.inr h⟩
  case interp_disciplined_is_yoga => exact fun _ _ h _ e => absurd e h
  case interp_2_47_universal =>
    exact fun _ => ⟨⟨fun h _ => h, fun h => h .arjuna⟩, ⟨fun h _ => h, fun h => h .arjuna⟩⟩
  all_goals (intros; compute)

/-! ## Instances -/

/-- Two moments, each later than the other. -/
@[reducible] def wheel (A : Type) (s : Pers → A) : Params where
  T := Bool
  start := false
  le := fun _ _ => True
  le_refl := fun _ => trivial
  le_trans := fun _ _ => trivial
  phase := id
  recurs := fun _ b => ⟨b, trivial, rfl⟩
  A := A
  selfOf := s

/-- Time as the natural numbers, alternating phase at each step. -/
@[reducible] def line (A : Type) (s : Pers → A) : Params where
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

/-- Finite: some list contains every element. -/
def Listable (α : Type) : Prop := ∃ l : List α, ∀ a, a ∈ l

/-- All chapter 2 premises, textual and interpretive. -/
def Ch02Holds (W : World) : Prop := @Ch02.Textual W ∧ @Ch02.Interp W

theorem finite_model : ∃ W : World, Ch02Holds W ∧ Listable W.Time ∧ Listable W.Atman ∧
    Listable W.Body ∧ Listable W.Contact ∧ Listable W.Obj ∧ Listable W.Person ∧
    Listable W.Act := by
  have bools : Listable Bool := ⟨[true, false], by intro b; cases b <;> simp⟩
  have perss : Listable Pers := ⟨[.krishna, .arjuna, .sage], by intro p; cases p <;> simp⟩
  have units : Listable Unit := ⟨[()], by simp⟩
  exact ⟨world (wheel Pers id), ⟨textual _, interp _⟩,
    bools, perss, bools, units, units, perss, bools⟩

theorem linear_time_model : ∃ W : World, Ch02Holds W ∧
    (∀ t t', W.le t t' → W.le t' t → t = t') ∧ ∀ t t', W.le t t' ∨ W.le t' t :=
  ⟨world (line Pers id), ⟨textual _, interp _⟩,
    fun _ _ => Nat.le_antisymm, Nat.le_total⟩

/-- Everyone may share one Self. -/
theorem one_self_model : ∃ W : World, Ch02Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q :=
  ⟨world (wheel Unit fun _ => ()), ⟨textual _, interp _⟩,
    ⟨Pers.krishna, Pers.arjuna, by simp⟩, fun _ _ => rfl⟩

/-- Everyone may have their own Self. -/
theorem many_selves_model : ∃ W : World, Ch02Holds W ∧ (∃ p q : W.Person, p ≠ q) ∧
    ∀ p q, W.selfOf p = W.selfOf q → p = q :=
  ⟨world (wheel Pers id), ⟨textual _, interp _⟩,
    ⟨Pers.krishna, Pers.arjuna, by simp⟩, fun _ _ h => h⟩

theorem sage_relinquished (t : P.T) : @Ch02.Relinquished (world P) Pers.sage t :=
  @Ch02.Relinquished.mk (world P) _ _
    (fun _ h => nomatch h) (fun h => nomatch h) (fun h => nomatch h) (fun h => nomatch h)

theorem sage_karma_yoga (t : P.T) : @Ch02.KarmaYoga (world P) Pers.sage t :=
  @Ch02.KarmaYoga.mk (world P) _ _
    (fun _ h => nomatch h) (fun _ h => nomatch h) (fun h => nomatch h.1)

/-- The model is not degenerate: it contains a released embodied person at life's end who has
relinquished, a sinful moment and a dutiful one, and someone who dwells on objects. So the
main theorems have instances in which their hypotheses hold. -/
theorem not_degenerate : ∃ W : World, Ch02Holds W ∧
    (∃ p t b, W.Wears p b t ∧ W.Released p t ∧ @Ch02.Relinquished W p t ∧
      @Ch02.KarmaYoga W p t ∧ W.AtLifesEnd p t) ∧
    (∃ t, W.IncursSin W.arjuna t) ∧
    (∃ t, W.Performs W.arjuna W.battle t ∧ @Ch02.Yoga W W.arjuna t) ∧
    (∃ p o t, W.DwellsOn p o t) := by
  exact ⟨world (wheel Pers id), ⟨textual _, interp _⟩,
    ⟨Pers.sage, true, true, rfl, (fun h => nomatch h), sage_relinquished (wheel Pers id) true,
      sage_karma_yoga (wheel Pers id) true, rfl⟩,
    ⟨false, rfl, rfl⟩, ⟨true, ⟨rfl, rfl, rfl⟩, fun _ _ => rfl⟩, ⟨Pers.arjuna, (), true, rfl⟩⟩

end Gita.Model

/-- No contradiction follows from the chapter 2 premises. -/
theorem Gita.Ch02.consistent :
    ¬ ∀ W : Gita.World, @Gita.Ch02.Textual W → @Gita.Ch02.Interp W → False :=
  fun h => let ⟨W, ⟨t, i⟩, _⟩ := Gita.Model.finite_model
  h W t i
