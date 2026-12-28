/-!
# Shared ontology for the Bhagavad Gita formalization

This file fixes a *vocabulary* and asserts nothing about it, apart from time being
preordered. Claims live in the chapter files.

## Architecture

* The vocabulary is a class, `World`. A chapter's claims are `Prop`-valued classes over a
  `World`. No Lean `axiom` command is used, so a contradiction in the claims cannot leak into
  Lean itself, and consistency is an ordinary theorem: some `World` satisfies the claims
  (`Gita/Model.lean`).
* Later chapters add vocabulary with a *new* class over `World` (see "Extension points")
  and claims with a new class, so they need not edit this file or `Ch02.lean`.

## Lens

Minimal literal reading of Swami Gambirananda's translation (`data/gita.json`). Where schools
differ the vocabulary stays neutral. In particular `selfOf : Person → Atman` is assumed neither
injective (many selves) nor constant (one Self).
-/

namespace Gita

/-! ## Fixed enumerations -/

/-- The three qualities (2.45; developed in chapters 14, 17 and 18). -/
inductive Guna | sattva | rajas | tamas
  deriving DecidableEq, Repr

/-- Social orders. Chapter 2 needs only `kshatriya` (2.31). -/
inductive Varna | brahmana | kshatriya | vaishya | shudra
  deriving DecidableEq, Repr

/-- The pairs of opposites (*dvandva*) that chapter 2 names. -/
inductive Dvandva
  | happinessSorrow   -- 2.15, 2.38
  | gainLoss          -- 2.38
  | conquestDefeat    -- 2.38
  | successFailure    -- 2.48
  | goodBad           -- 2.57
  deriving DecidableEq, Repr

/-- What the contacts of organs with objects produce (2.14). -/
inductive Feeling | cold | heat | happiness | sorrow
  deriving DecidableEq, Repr

/-- Instruments that fail to affect the Self (2.23). -/
inductive Instrument | weapon | fire | water | air
  deriving DecidableEq, Repr

/-- What one may have a right to (2.47). -/
inductive Claim | action | result
  deriving DecidableEq, Repr

/-- Speakers of the poem. -/
inductive Speaker | dhritarashtra | sanjaya | arjuna | krishna
  deriving DecidableEq, Repr

/-- A verse recorded as data rather than as a proposition. `gist` is a paraphrase; the
translation itself is in `data/gita.json`. -/
structure RecordedVerse where
  chapter : Nat
  verse : Nat
  speaker : Speaker
  gist : String
  deriving Repr

/-! ## Metaphysical vocabulary -/

/-- Basic sorts. -/
class Sorts where
  Time : Type
  /-- `le t t'`: `t'` is `t` or comes after it. Only a preorder, so cyclic time is allowed. -/
  le : Time → Time → Prop
  le_refl : ∀ t, le t t
  le_trans : ∀ {t₁ t₂ t₃}, le t₁ t₂ → le t₂ t₃ → le t₁ t₃
  /-- The Self (*atman*), "the embodied One". -/
  Atman : Type
  Body : Type
  /-- Contacts of the organs with objects (*mātrā-sparśa*, 2.14). -/
  Contact : Type
  /-- Objects of sense and of desire. -/
  Obj : Type

export Sorts (Time le Atman Body Contact Obj)

@[inherit_doc] scoped infix:50 " ≼ " => Sorts.le

/-- Whatever can be called real or unreal, manifest or unmanifest. -/
inductive Entity [Sorts]
  | atman (a : Atman)
  | body (b : Body)
  | contact (c : Contact)

class Cosmos extends Sorts where
  /-- *sat*, "the real" (2.16). -/
  Real : Entity → Prop
  /-- *bhāva*, being in the sense of 2.16. Kept apart from `ManifestAt`; see
  `Ch02.being_is_not_manifestation` for why they cannot be identified. -/
  HasBeing : Entity → Time → Prop
  /-- *vyakta*, appearing in the world (2.25, 2.28). -/
  ManifestAt : Entity → Time → Prop
  /-- "x pervades y" (2.17). -/
  Pervades : Atman → Entity → Prop
  /-- "x kills / destroys y". One relation renders both killing (2.19–21) and bringing about
  destruction (2.17). -/
  Destroys : Entity → Entity → Time → Prop
  /-- Cutting, burning, moistening, drying (2.23). -/
  Affects : Instrument → Entity → Prop
  Produces : Contact → Feeling → Prop
  /-- *śocya*: a fit object of grief (2.11). -/
  Grievable : Entity → Prop

export Cosmos (Real HasBeing ManifestAt Pervades Destroys Affects Produces Grievable)

section
variable [Cosmos]

/-- Being is present and later absent. -/
def CeasesToBe (e : Entity) : Prop := ∃ t t', t ≼ t' ∧ HasBeing e t ∧ ¬ HasBeing e t'

/-- Being is absent and later present. -/
def ComesToBe (e : Entity) : Prop := ∃ t t', t ≼ t' ∧ ¬ HasBeing e t ∧ HasBeing e t'

/-- Being at every time. -/
def Eternal (e : Entity) : Prop := ∀ t, HasBeing e t

/-- Does not cease to be, and nothing destroys it. -/
def Indestructible (e : Entity) : Prop := ¬ CeasesToBe e ∧ ∀ x t, ¬ Destroys x e t

/-- "By which all this is pervaded" (2.17); also our reading of "omnipresent" (2.24). -/
def Omnipresent (a : Atman) : Prop := ∀ e, Pervades a e

/-- Unmanifest, then manifest, then unmanifest (2.14, 2.28). -/
def Transient (e : Entity) : Prop :=
  ∃ t₁ t₂ t₃, t₁ ≼ t₂ ∧ t₂ ≼ t₃ ∧ ¬ ManifestAt e t₁ ∧ ManifestAt e t₂ ∧ ¬ ManifestAt e t₃

/-- It is manifest at some time, and whenever it is, its disappearance lies ahead (2.27). -/
def BoundToPerish (e : Entity) : Prop :=
  (∃ t, ManifestAt e t) ∧ ∀ t, ManifestAt e t → ∃ t', t ≼ t' ∧ ¬ ManifestAt e t'

end

/-! ## Persons and action -/

class Agency extends Cosmos where
  /-- The individual who acts, is embodied, is reborn and may be released. -/
  Person : Type
  /-- The Self of a person. Neither injectivity nor constancy is assumed. -/
  selfOf : Person → Atman
  krishna : Person
  arjuna : Person
  /-- The rulers assembled on the field (2.12). -/
  Ruler : Person → Prop
  OfVarna : Person → Varna → Prop
  /-- `Wears p b t`: body `b` is `p`'s body at `t` (2.13, 2.22). -/
  Wears : Person → Body → Time → Prop
  /-- Freed from the bondage of birth (2.51). -/
  Released : Person → Time → Prop
  /-- Under the bondage of action (2.39). -/
  BoundByAction : Person → Time → Prop
  Act : Type
  /-- Fighting the battle at hand. -/
  battle : Act
  RighteousBattle : Act → Prop
  /-- *svadharma*: the act is the person's own duty (2.31, 2.33). -/
  Svadharma : Person → Act → Prop
  /-- `BetterFor p a a'`: for `p`, act `a` is better than `a'`. -/
  BetterFor : Person → Act → Act → Prop
  /-- The act falls to the person at that time ("presents itself", 2.32). -/
  Occasion : Person → Act → Time → Prop
  Performs : Person → Act → Time → Prop
  Ought : Person → Act → Time → Prop
  SlainIn : Person → Act → Time → Prop
  WinsIn : Person → Act → Time → Prop
  AttainsHeaven : Person → Prop
  EnjoysEarth : Person → Prop
  /-- Incurs a sin at that time (2.33, 2.38). -/
  IncursSin : Person → Time → Prop
  /-- Still carries the sins incurred before (2.50, 3.13, 18.66). Distinct from `IncursSin`: one can stop sinning
  and still carry what was done. -/
  BearsSin : Person → Time → Prop
  AccruesVirtue : Person → Time → Prop
  /-- Still carries the merit accrued before (2.50). -/
  BearsVirtue : Person → Time → Prop
  Infamous : Person → Time → Prop
  /-- *adhikāra* (2.47). -/
  HasRight : Person → Claim → Prop

export Agency (Person selfOf krishna arjuna Ruler OfVarna Wears Released BoundByAction Act battle
  RighteousBattle Svadharma BetterFor Occasion Performs Ought SlainIn WinsIn AttainsHeaven EnjoysEarth
  IncursSin BearsSin AccruesVirtue BearsVirtue Infamous HasRight)

section
variable [Agency]

/-- "Freed from all sins" (3.13, 18.66; compare 2.50): carries none from before, and incurs none now. -/
structure FreeOfSin (p : Person) (t : Time) : Prop where
  carries_none : ¬ BearsSin p t
  incurs_none : ¬ IncursSin p t

/-- The same for virtue, which 2.50 says is cast off together with vice. -/
structure FreeOfVirtue (p : Person) (t : Time) : Prop where
  carries_none : ¬ BearsVirtue p t
  accrues_none : ¬ AccruesVirtue p t

end

/-! ## Inner life -/

/-- The full base vocabulary. Every predicate here is about a person at a time. -/
class World extends Agency where
  Learned : Person → Prop
  Grieves : Person → Entity → Time → Prop
  Tormented : Person → Contact → Time → Prop
  /-- The same toward both members of a pair of opposites. -/
  EvenIn : Person → Dvandva → Time → Prop
  FitForImmortality : Person → Time → Prop
  /-- Thirsts for the result of the act (2.47, 2.49). -/
  SeeksResult : Person → Act → Time → Prop
  InclinedToInaction : Person → Time → Prop
  Pitiable : Person → Time → Prop
  Enlightened : Person → Time → Prop
  /-- One-pointed conviction (2.41, 2.44). -/
  OnePointed : Person → Time → Prop
  /-- Engrossed in Vedic rites with heaven as the goal (2.42–43). -/
  Ritualist : Person → Time → Prop
  DelightsInEnjoyment : Person → Time → Prop
  /-- The mind is carried away by the flowery speech about rites and enjoyments (2.44, *tayāpahṛta-cetas*). -/
  CarriedAway : Person → Time → Prop
  /-- Dispassion for what is heard and to be heard (2.52). -/
  Dispassionate : Person → Time → Prop
  /-- The mind is unshakable and steadfast in the Self (2.53). -/
  SteadfastInSelf : Person → Time → Prop
  /-- *sthita-prajña*: of steady, established wisdom (2.54–2.72). -/
  Steady : Person → Time → Prop
  /-- *yukta*; its absence is "the unsteady" of 2.66. -/
  Disciplined : Person → Time → Prop
  ContentInSelf : Person → Time → Prop
  /-- Mentally dwelling on an object (2.62). Mere perception is not this (2.64). -/
  DwellsOn : Person → Obj → Time → Prop
  AttachedTo : Person → Obj → Time → Prop
  /-- *kāma*, active desire or hankering for an object. -/
  Desires : Person → Obj → Time → Prop
  /-- *rasa*, the lingering taste for an object (2.59). -/
  Taste : Person → Obj → Time → Prop
  /-- *spṛhā*, longing (2.56, 2.71). -/
  Longs : Person → Time → Prop
  Perturbed : Person → Time → Prop
  Fearful : Person → Time → Prop
  Angry : Person → Time → Prop
  Deluded : Person → Time → Prop
  MemoryFailed : Person → Time → Prop
  UnderstandingLost : Person → Time → Prop
  /-- "One perishes" (2.63). It is said of the person, never of the Self, which 2.17 calls
  indestructible. -/
  Ruined : Person → Time → Prop
  /-- Abstains from objects outwardly (2.59). -/
  Abstinent : Person → Time → Prop
  /-- Senses fully withdrawn, like the tortoise's limbs (2.58, 2.68). -/
  Withdrawn : Person → Time → Prop
  SensesControlled : Person → Time → Prop
  /-- The mind trails the wandering senses (2.67). -/
  FollowsSenses : Person → Time → Prop
  FreeOfLikesDislikes : Person → Time → Prop
  /-- Has realized the Absolute (*param*, 2.59). -/
  SeenSupreme : Person → Time → Prop
  /-- *prasāda*, serenity (2.64–65). -/
  Serene : Person → Time → Prop
  Sorrowful : Person → Time → Prop
  Meditative : Person → Time → Prop
  /-- *śānti*, peace (2.66, 2.70–71). -/
  Peaceful : Person → Time → Prop
  Happy : Person → Time → Prop
  /-- The idea of "me" and "mine" (2.71). -/
  MeAndMine : Person → Time → Prop
  Proud : Person → Time → Prop
  /-- Established in Brahman (2.72). -/
  InBrahman : Person → Time → Prop
  /-- Life's closing period (2.72). -/
  AtLifesEnd : Person → Time → Prop
  /-- Identification with Brahman (*brahma-nirvāṇa*, 2.72). -/
  OneWithBrahman : Person → Time → Prop

export World (Learned Grieves Tormented EvenIn FitForImmortality SeeksResult InclinedToInaction
  Pitiable Enlightened OnePointed Ritualist DelightsInEnjoyment CarriedAway Dispassionate SteadfastInSelf
  Steady Disciplined ContentInSelf DwellsOn AttachedTo Desires Taste Longs Perturbed Fearful
  Angry Deluded MemoryFailed UnderstandingLost Ruined Abstinent Withdrawn SensesControlled
  FollowsSenses FreeOfLikesDislikes SeenSupreme Serene Sorrowful Meditative Peaceful Happy
  MeAndMine Proud InBrahman AtLifesEnd OneWithBrahman)

/-! ## Extension points

Vocabulary reserved for later chapters. Chapter 2 uses none of it, and later chapters may add
further classes in the same way without touching `World`. -/

/-- Qualities at work in a person (chapters 3, 14, 17, 18). -/
class GunaVocab [World] where
  Predominates : Person → Guna → Time → Prop

/-- Devotion to Krishna (chapters 7–12; anticipated in 2.61, "focused on Me"). -/
class DevotionVocab [World] where
  Devoted : Person → Time → Prop

/-- The field and its knower (chapter 13). -/
class FieldVocab [World] where
  InField : Entity → Prop
  KnowerOf : Atman → Body → Prop

end Gita
