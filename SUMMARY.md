# The Bhagavad Gita, checked by a computer

*A plain-English summary, for readers who know the Gita but not Lean.*

## In short

We wrote down what the verses of the Gita say in Lean, a language in which a computer checks every step of an argument. Then we asked two questions.

1. **Does the teaching contradict itself?** Read the way we read it, no. This is proved for all 18 chapters together.
2. **What follows from it?** Quite a lot. 547 statements are proved from what the verses say, and some of them join verses that stand many chapters apart.

This does **not** prove that the Gita is true. The last section says why.

## What was done

| | |
|---|---|
| Verses covered | 701, all of them |
| Turned into logic | 499 |
| Kept as a record | 202, such as the story, the lists of warriors and the vision of the cosmic form |
| Premises taken from verses | 451 |
| Premises we had to add ("bridges") | 32 |
| Statements proved | 547 |

The English is Swami Gambirananda's. Where it departs from the Sanskrit, we followed the Sanskrit. Every premise was also compared with seven translators, five in English (his included) and two in Hindi. We follow one rule about speakers: the Gita is what **Krishna** says. Arjuna's words tell us only about Arjuna.

## What is proved

Each of these follows from the premises. "In time" means then or later, and it may be in another life. Results marked † also need one or more of the bridges described below.

**The Self and grief**
- Every Self is eternal, not only those of the people on the battlefield. † (2.12, 2.20)
- So the Self is never something to grieve for. † (2.25, 2.30)

**Desire and sin**
- Dwelling on objects leads step by step to ruin: attachment, desire, anger, delusion, loss of memory, loss of understanding. (2.62–63)
- Without desire there is no sin. (3.37)
- Whoever sins is bound by action, and so is not free at that time. † (3.29, 3.37–40)
- From the moment of Knowledge on, there is no desire and no sin. (4.35 with 3.37–40)

**Action**
- Whoever does their duty, seeking no result from anything they do, is a true renouncer and is free. † (6.1–2)
- Whatever anyone does, the qualities of Nature do it. The person's Self does not. (3.5, 13.30)

**The ways to freedom**
- Whoever is devoted to Krishna, for whatever reason, attains him and is freed in time. † (7.16–23)
- Whoever takes refuge in Krishna reaches the highest Goal, whatever their birth. † (9.32)
- Taking refuge, constant striving, devotion and Knowledge all lead to **one end**. † (6.45, 7.19, 7.23, 9.32, 15.6)
- Someone who dies having fallen away from yoga is not lost. They are born again with their wisdom restored, and if they keep striving they are freed. † (6.37–45)

**Arjuna**
- He ought to fight the battle that has come to him. † (2.31–38)
- If he refused, some desire would be behind the refusal. So his refusal is not detachment, even if he truly wants no kingdom. (1.32, 2.33, 3.37)
- He will be freed. This has no "if". † (4.3, 7.23)
- At the end he fights, without delusion, without doubt and without sin. † (18.73)

**What becomes of Arjuna's argument in Chapter 1?** The Gita denies three of his claims: that the battle is no good to him, that it would be better to be killed unresisting, and that fighting it can only be sin. † It agrees with him that killing out of *greed* is a sin. It **never answers** what he says about the ruin of the family (1.38–44). We say so rather than invent an answer.

## What is assumed

**1. The verses themselves.** The 451 textual premises are what the Gita says, not something we prove. Some say less than their verse, and a few say more, because other verses support it. The comment beside the premise is meant to tell you.

**2. How words are read.** Logic needs one clear meaning where a poem can hold several. For example, "attains" is read as "then or later". Where two verses use the same English word in ways that would clash, we use two different words. "No one knows Me" (7.26) and "someone knows Me in truth" (7.3) are such a pair.

**3. The 32 bridges.** These are steps the Gita seems to rely on but does not say outright. Each has a name beginning with `interp_`, so none is hidden. Those that carry the most weight:

| Bridge | Why it is needed |
|---|---|
| Only what can cease to be is worth grieving for | 2.25 says "therefore do not grieve", without saying why |
| Whoever is bound by action is not yet free from rebirth | 2.39 speaks of the bondage of action, 2.51 of the bondage of birth |
| Clinging to an act binds one | 14.7 comes close to it; 30 results rest on it |
| Attaining Krishna is freedom from rebirth | 4.9 says both together, 4.10 only the first |
| The highest Goal is freedom from rebirth | 6.45 does not say it |
| Being at the highest Goal *is* having attained Krishna | 15.6 and 8.21 point to it |
| If omitting a duty is always sin, and doing it with an even mind never is, one ought to do it | 2.37–38 pass from what is so to what he should do |
| Arjuna is a kshatriya | Taken for granted in 2.31 |

Two of these have been tested: that clinging to an act binds, and that being at the highest Goal *is* having attained Krishna. Lean proves that they do **not** follow from the rest. They are real assumptions, and you may reject them. The results that use them would then need another proof.

## What stays open

In these places the text as we encoded it does not decide, or we chose not to decide for it.

- **One Self or many?** Both fit chapters 2 to 18, where the teaching is. This is the great dispute between the schools. *(proved open)*
- **Is anyone lost forever?** 16.19–20 can be read either way. *(proved open)*
- **What of those who set scripture aside but have faith?** Arjuna asks in 17.1, and those among them who desire nothing get no clear answer. *(proved open)*
- **What does "giving up all dharmas" mean in 18.66?** We prove only what it can't mean: refusing the battle. †
- **Would fighting ruin the family, as Arjuna fears?** The Gita leaves each step of that argument standing, neither proved nor refuted. *(proved open)*
- **What is the *brahma* from which action comes (3.15)?** The Vedas, the creator and Nature have all been proposed.

"Proved open" means this: we built one imagined situation in which the answer goes one way and another in which it goes the other way, and Lean checked that the premises hold in both.

## What does this prove?

This proof shows that **if** the premises are true, **then** the conclusions are. Here is what we can and can't claim.

- **We can say:** read this way, the teaching holds together, and these conclusions do follow from it. That is worth something, because a text of 701 verses with several paths and many voices could easily have failed.
- **We can't say:** that there is a Self, that there is rebirth, or that Krishna is who he says he is. Those are premises here.
- **We can't say either:** that ours is the only right reading. Another careful reader could choose differently, and other readings could be consistent too. The choice between them rests on the Sanskrit and on how the whole fits together, not on Lean.

The Gita itself does not ask to be proved by argument alone. It asks to be practiced, and says that one who is perfected in yoga finds the Knowledge in themselves, in time (4.38).

## Where to look further

- [COVERAGE.md](COVERAGE.md): every verse, every choice we made and why, the flaws found in the English, and where the schools differ.
- [TRANSLATIONS.md](TRANSLATIONS.md): the comparison with the seven translators.
- [Gita/](Gita/): the Lean files, one for each chapter. [Model.lean](Gita/Model.lean) holds the proofs that nothing contradicts and that the open questions are open.
