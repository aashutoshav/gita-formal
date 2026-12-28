# The Bhagavad Gita in Lean 4

This project writes down what the verses of the Bhagavad Gita say in [Lean 4](https://lean-lang.org), a language in which a computer checks every step of an argument. It then asks two questions:

1. **Does the teaching contradict itself?** Read the way we read it, no. This is proved for all 18 chapters together.
2. **What follows from it?** 547 theorems, some of them joining verses that stand many chapters apart.


**New here? Start with the [plain-English summary](SUMMARY.md).** It needs no knowledge of Lean.

## At a glance

| | |
|---|---|
| Verses | 701, all covered: 499 formalized, 202 recorded as data |
| Premises taken from verses | 451 |
| Interpretive bridges | 32 |
| Theorems | 547 |
| Unfinished proofs (`sorry`) | 0 |
| Dependencies | Lean 4 only, no Mathlib |

## An example

Arjuna asks what drives a person to sin. Krishna's answer in 3.37 is desire. In Lean, that is a premise named after its verse:

```lean
bg_3_37_sin : ∀ p t, IncursSin p t → ∃ o, Desires p o t
```

"Whenever a person `p` sins at a time `t`, there is some object `o` that they desire." From this Lean checks a small theorem, that without desire there is no sin:

```lean
theorem no_desire_no_sin [Textual] (p : Person) (t : Time) (n : ∀ o, ¬ Desires p o t) :
    ¬ IncursSin p t :=
  fun s => let ⟨o, d⟩ := bg_3_37_sin p t s; n o d
```

Later chapters build on it. Together with 4.35, for instance, it gives that whoever has Knowledge never sins again (`Ch04.knowledge_ends_desire`).

## How it works

Four kinds of statement are kept strictly apart:

- **Textual premises** (`bg_3_37_sin`) say what a verse says, and carry its number.
- **Interpretive bridges** (`interp_…`) are steps the text seems to rely on but does not say. Each explains why it is needed.
- **Theorems** follow from the premises, checked by Lean.
- **Data** holds the verses that tell a story or give a list. They are not forced into logic.

Premises are fields of Lean classes, not `axiom`s, so a theorem's signature shows which chapters' premises and bridges it may use.

To prove that nothing contradicts, [`Gita/Model.lean`](Gita/Model.lean) builds small imagined worlds in which all the premises hold at once. Similar worlds show that some questions are truly left open, such as whether there is one Self or many.

**The reading.** The base text is Swami Gambirananda's English translation. Where it departs from the Sanskrit, the Sanskrit is followed. The premises were compared with seven translators. No school of commentary is taken as the standard, and where a choice is not neutral, that is recorded.

## Build it

You need [elan](https://github.com/leanprover/elan), the Lean version manager. It fetches the right version of Lean by itself.

```bash
git clone https://github.com/aashutoshav/gita-formal.git
```

```bash
cd gita-formal
```

```bash
lake build
```

If the build finishes without errors, Lean has checked every proof.

## What is where

| Path | What it holds |
|---|---|
| [`SUMMARY.md`](SUMMARY.md) | What is proved, assumed and left open, in plain English |
| [`COVERAGE.md`](COVERAGE.md) | Every verse, every decision and its reason, flaws found in the English, and where the schools differ |
| [`TRANSLATIONS.md`](TRANSLATIONS.md) | The comparison with the seven translators |
| [`Gita/Core.lean`](Gita/Core.lean) | The shared vocabulary: persons, Selves, time, action, desire |
| `Gita/Ch01.lean` to `Gita/Ch18.lean` | One file for each chapter |
| [`Gita/Model.lean`](Gita/Model.lean) | The proofs of consistency, and of what stays open |
| [`data/`](data/) | The Sanskrit and the translations |
| [`HANDOFF.md`](HANDOFF.md) | Working notes for whoever continues the project |

Chapter 2 is the best file to read first, since it introduces most of the ideas the others build on. Chapter 1 was written after Chapter 17, because it sets out Arjuna's argument against the teaching that answers it.
