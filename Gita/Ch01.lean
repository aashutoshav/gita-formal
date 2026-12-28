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
import Gita.Ch14
import Gita.Ch15
import Gita.Ch16

/-!
# Chapter 1: Arjuna Viṣāda Yoga

Written after chapters 2 to 17, so that the argument can be tested against them. No other chapter may depend on this file, except chapter 18.

* The narrative (1.1–27) is structured data.
* `Step` names the steps of Arjuna's argument (1.31–46), and `Claim` says what each asserts. **They are not premises.** This status was decided by the project author. The readings below are accepted by the project author.
* `Textual` has only events: that the battle had fallen to him, that pity and sorrow overcame him, that he held these views, and that he laid down his bow.
* The theorems show what chapters 2 to 16 do to each step: deny it, deny it only for one who acts with equanimity, leave it standing, or never answer it. `fate` sums it up.

**What is found.** Krishna denies that anything is better for Arjuna than this battle (1.31, 1.46). He denies that fighting must be a sin (1.36), but only for one who fights with
equanimity: that killing out of greed is a sin (1.45) is left standing. The chain about the family (1.38–44) he never answers. The chain as a whole does fail for one who fights free of
desire, anger and greed (`the_chain_breaks`), but no verse of chapters 2 to 17 says which link (`Model.family_chain_is_open`).

Verses were read from `data/gita.json` and compared with the Sanskrit. Summaries paraphrase them. "Leads to" is read as "then or later".

**Speakers.** `Speaker` in `Core.lean` has Dhritarashtra, Sanjaya, Arjuna and Krishna, but not Duryodhana, who speaks 1.3–11. The Sanskrit gives him no "said" (*uvāca*)
of his own: his words are inside Sanjaya's report. So those verses have `.sanjaya`, and `quotedSpeech` says whose words they are.

**The numbering.** The English of 1.24–25, 1.32–34 and 1.38–39 is one sentence repeated; the summaries follow the Sanskrit of each verse. Two headings of the
Sanskrit text come early: "Arjuna said" stands before the first line of 1.21 and of 1.28, and those lines are still Sanjaya's.

**The English of the data, where the Sanskrit differs.**

* 1.3: "the intelligent disciple of Drupada" is *drupada-putreṇa tava śiṣyeṇa*, "Drupada's *son*, *your* disciple".
* 1.7: "founders" is *nāyakāḥ*, "leaders"; "by way of illustration" is *saṁjñārtham*, "for your information".
* 1.8: "and Jayadratha" is not in this Sanskrit text, which has *tathaiva ca*, "and likewise".
* 1.10: "Bhishma *and others*", "Bhima *and others*": the others are added. For "limitless" and "limited" see `aparyapta_readings`.
* 1.18: "all of them *together*" is *sarvaśaḥ … pṛthak pṛthak*, "all, *each his own*".
* 1.22: "*Until* I survey" is "*so that* I may look at"; 1.23: "I *find them* to be intent on fighting" is *avekṣe*, "I *look at*".
* 1.26: "uncles" is *pitṝn*, "*fathers*", as in 1.34, where the English leaves out the fathers, sons and grandfathers.
* 1.32: "livelihood" is *jīvita*, "*life*": what use would even life be?
* 1.33: "*risking* their lives and wealth" is *tyaktvā*, "having *given up*".
* 1.31: "I do not hanker after victory …" is the first line of the Sanskrit 1.32, and the adverse omens, in the English 1.30, are the first line of 1.31. Here 1.32 is cited for the first.
* 1.36: "wrongdoers" is *ātatāyinaḥ*, "*aggressors*". Arjuna says that killing even these is sin.
* 1.37: "who are our own relatives" is *svabāndhavān* in this text; the transliteration has *sa-bāndhavān*, "*with their* relatives". Not encoded.
* 1.42: "leads the ruiners of the family verily into hell" leaves out *kulasya ca*, "*and the family*". "(Into hell)", of the forefathers, is added.
* 1.44: "inevitable" is *niyatam*. This Sanskrit text has *aniyatam*, "for an *indefinite* time", with the mark of the dropped *a*. The translators have both. Neither is encoded: only
  that such men dwell in hell, as in `EntersHell`, where nothing is said of how long.
-/

namespace Gita.Ch01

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
open Gita.Ch14 hiding Textual Interp recorded
open Gita.Ch15 hiding Textual Interp recorded
open Gita.Ch16 hiding Textual Interp recorded

/-! # Part 1: the narrative, as data (1.1–1.27) -/

/-! ## Who speaks inside another's report -/

/-- Those whose words Sanjaya quotes without an *uvāca* of their own. `Speaker` in `Core.lean` lacks Duryodhana. -/
inductive QuotedVoice | duryodhana | krishna
  deriving DecidableEq, Repr

/-- The verses, first to last, that hold those words: 1.3–11, and the end of 1.25. -/
def quotedSpeech : List (QuotedVoice × Nat × Nat) := [(.duryodhana, 3, 11), (.krishna, 25, 25)]

/-! ## The two armies (1.3–1.11) -/

inductive Side | pandava | kaurava
  deriving DecidableEq, Repr

/-- 1.4–6: the warriors Duryodhana names on the other side. All are called maharathas (1.6). -/
def pandavaWarriors : List String := ["Yuyudhana (Satyaki)", "Virata", "Drupada", "Dhrishtaketu", "Chekitana", "the king of Kashi",
  "Purujit", "Kuntibhoja", "Shaibya", "Yudhamanyu", "Uttamaujas", "the son of Subhadra (Abhimanyu)", "the sons of Draupadi"]

/-- 1.8: those he names on his own. The first is Drona, "yourself". Jayadratha is in the English only. -/
def kauravaWarriors : List String := ["Drona", "Bhishma", "Karna", "Kripa", "Ashvatthama", "Vikarna", "the son of Somadatta"]

/-- 1.10: who protects each army. -/
def protector : Side → String
  | .pandava => "Bhima"
  | .kaurava => "Bhishma"

/-- 1.10, *aparyāpta* and *paryāpta*, of Duryodhana's own army and of the other. The words allow both senses, and the translators in `data/translation.json` differ.
Nothing depends on it: it is Duryodhana's opinion, and is not decided here. -/
def aparyapta_readings : List (String × String × List String) := [
  ("limitless", "limited", ["Gambirananda"]),
  ("insufficient", "sufficient", ["Sivananda", "Adidevananda", "Purohit (\"weaker\", \"stronger\")"]),
  ("sufficient for them", "unlimited for us", ["Sankaranarayan, with the two armies the other way round"])]

/-! ## The conches (1.12–1.19) -/

/-- 1.15–16: whose conch, and its name. -/
def conches : List (String × String) := [("Krishna", "Panchajanya"), ("Arjuna", "Devadatta"), ("Bhima", "Paundra"),
  ("Yudhishthira", "Anantavijaya"), ("Nakula", "Sughosha"), ("Sahadeva", "Manipushpaka")]

/-- 1.17–18: others who blew their conches, each his own; the names of these are not given. -/
def othersWhoBlew : List String := ["the king of Kashi", "Shikhandin", "Dhrishtadyumna", "Virata", "Satyaki", "Drupada",
  "the sons of Draupadi", "the son of Subhadra"]

/-- 1.13: what else sounded, on the Kaurava side. -/
def instruments : List String := ["conches", "kettledrums", "tabors", "drums", "cow-horns"]

/-! ## Whom Arjuna sees (1.26–1.27, 1.34) -/

/-- 1.26–27: in *both* armies. From the Sanskrit. -/
def whomHeSees : List String := ["fathers", "grandfathers", "teachers", "maternal uncles", "brothers", "sons", "grandsons", "comrades",
  "fathers-in-law", "friends"]

/-- 1.34: those for whose sake a kingdom would be desired. From the Sanskrit; the English leaves out the fathers, the sons and the grandfathers. -/
def forWhoseSake : List String := ["teachers", "fathers", "sons", "grandfathers", "maternal uncles", "fathers-in-law", "grandsons",
  "brothers-in-law", "other relatives"]

/-- 1.28–30: what happens to his body and mind. -/
def bodilySigns : List String := ["his limbs fail", "his mouth goes dry", "his body trembles", "his hair stands on end",
  "the Gandiva slips from his hand", "his skin burns", "he cannot stand firm", "his mind seems to whirl"]

/-- The narrative, 1.1–27. "Sacred field" (*dharma-kṣetra*, 1.1) names a place. It is the word *kṣetra* of 13.2, but there the field is the body, and no link is made. -/
def narrative : List RecordedVerse := [
  ⟨1, 1, .dhritarashtra, "Asks Sanjaya what his sons and the sons of Pandu did, gathered eager for battle on the sacred field of Kurukshetra."⟩,
  ⟨1, 2, .sanjaya, "Duryodhana saw the army of the Pandavas arrayed, went to his teacher and spoke."⟩,
  ⟨1, 3, .sanjaya, "Duryodhana: behold this great army, arrayed by Drupada's son, your own disciple."⟩,
  ⟨1, 4, .sanjaya, "Duryodhana names heroes there who are equal to Bhima and Arjuna."⟩,
  ⟨1, 5, .sanjaya, "Duryodhana names more of them."⟩,
  ⟨1, 6, .sanjaya, "Duryodhana names more; all are great chariot-warriors."⟩,
  ⟨1, 7, .sanjaya, "Duryodhana will name the leaders of his own army, for his teacher's information."⟩,
  ⟨1, 8, .sanjaya, "Duryodhana names them, his teacher first."⟩,
  ⟨1, 9, .sanjaya, "Duryodhana: many others are ready to give up their lives for my sake."⟩,
  ⟨1, 10, .sanjaya, "Duryodhana compares the armies; which of them he thinks the stronger is disputed."⟩,
  ⟨1, 11, .sanjaya, "Duryodhana: all of you, in your places, protect Bhishma."⟩,
  ⟨1, 12, .sanjaya, "Bhishma, to cheer him, roars like a lion and blows his conch."⟩,
  ⟨1, 13, .sanjaya, "Conches, drums and horns sound all at once."⟩,
  ⟨1, 14, .sanjaya, "Krishna and Arjuna, in their chariot with white horses, blow their divine conches."⟩,
  ⟨1, 15, .sanjaya, "The conches of Krishna, Arjuna and Bhima."⟩,
  ⟨1, 16, .sanjaya, "The conches of Yudhishthira, Nakula and Sahadeva."⟩,
  ⟨1, 17, .sanjaya, "Others who blow theirs."⟩,
  ⟨1, 18, .sanjaya, "And others, each his own."⟩,
  ⟨1, 19, .sanjaya, "The sound rends the hearts of Dhritarashtra's sons."⟩,
  ⟨1, 20, .sanjaya, "Seeing them arrayed, with the clash of weapons about to begin, Arjuna raises his bow."⟩,
  ⟨1, 21, .arjuna, "Asks Krishna to place his chariot between the two armies."⟩,
  ⟨1, 22, .arjuna, "So that he may look at those with whom he must fight."⟩,
  ⟨1, 23, .arjuna, "And at those gathered to please the evil-minded son of Dhritarashtra."⟩,
  ⟨1, 24, .sanjaya, "So asked, Krishna places the chariot between the two armies."⟩,
  ⟨1, 25, .sanjaya, "Before Bhishma, Drona and the kings, he says: behold these assembled Kurus."⟩,
  ⟨1, 26, .sanjaya, "Arjuna sees fathers, grandfathers, teachers, uncles, brothers, sons, grandsons and comrades."⟩,
  ⟨1, 27, .sanjaya, "And fathers-in-law and friends, in both armies; seeing all these kinsmen, he is overcome."⟩]

/-! # Part 2: Arjuna's argument (1.28–1.47) -/

/-! ## Vocabulary -/

/-- What he says he does not hanker after (1.32). -/
inductive Prize | victory | kingdom | pleasures
  deriving DecidableEq, Repr

/-- What befalls a family, in the order of 1.40–43. -/
inductive Ill
  | ruin                 -- *kula-kṣaya*, 1.40
  | familyDutiesLost     -- *kula-dharmāḥ praṇaśyanti*, 1.40, 1.43
  | vice                 -- *adharma*, 1.40
  | womenCorrupted       -- 1.41
  | intermingling        -- *varṇa-saṅkara*, 1.41
  | forefathersFall      -- 1.42
  | casteDutiesLost      -- *jāti-dharmāḥ*, 1.43
  deriving DecidableEq, Repr

/-- The steps of Arjuna's argument. What each says is in `Claim`. -/
inductive Step
  | noGood          -- 1.31
  | noHankering     -- 1.32, with 1.35
  | onlySin         -- 1.36, 1.39
  | noHappiness     -- 1.36–37
  | ruinsFamily     -- 1.38–39
  | dutiesLost      -- 1.40
  | vice            -- 1.40
  | womenCorrupted  -- 1.41
  | intermingling   -- 1.41
  | hellForRuiners  -- 1.42
  | forefathersFall -- 1.42
  | casteDutiesLost -- 1.43
  | heardOfHell     -- 1.44
  | sinOfGreed      -- 1.45
  | betterKilled    -- 1.46, with 1.35
  deriving DecidableEq, Repr

class DespondencyVocab [World] where
  /-- The moment of 1.28–47, when he speaks and lays down his bow. -/
  onset : Time
  /-- Arjuna holds that step to be true. It does not mean that it is. -/
  Holds : Step → Time → Prop
  /-- Arjuna has heard it said (*anuśuśruma*, 1.44). Kept apart from `Holds`. -/
  HasHeard : Step → Time → Prop
  /-- Is overcome by pity (*kṛpayā āviṣṭaḥ*, 1.27, 2.1). Not identified with the compassion of 12.13 (*karuṇa*) and 16.2 (*dayā*); see `pity_is_not_the_friendliness_of_12_13`. -/
  OvercomeByPity : Person → Time → Prop
  /-- Lays down the bow (1.47). It does not say that he has refused the battle for good; see `if_this_were_already_refusal`. -/
  LaysDownBow : Person → Time → Prop
  /-- Victory, a kingdom and pleasures, as things that can be desired (1.32). -/
  prize : Prize → Obj
  /-- Letting oneself be killed, unarmed and without resisting (1.46). -/
  yielding : Act
  /-- Families (*kula*). -/
  Family : Type
  /-- The family of Arjuna and of those he faces. -/
  kula : Family
  OfFamily : Person → Family → Prop
  /-- Is a ruiner of that family (*kula-ghna*, 1.42–43). -/
  RuinerOf : Person → Family → Time → Prop
  /-- That ill has befallen the family. -/
  Befalls : Ill → Family → Time → Prop

export DespondencyVocab (onset Holds HasHeard OvercomeByPity LaysDownBow prize yielding Family kula OfFamily RuinerOf Befalls)

-- Some theorems use only part of the vocabulary; the extra instances are harmless.
set_option linter.unusedSectionVars false

variable [World] [DevotionVocab] [GunaVocab] [ActionVocab] [KnowledgeVocab] [RenunciationVocab]
  [MeditationVocab] [SeekerVocab] [DepartureVocab] [ImmanenceVocab] [VibhutiVocab] [VisionVocab] [DevoteeVocab]
  [FieldVocab] [KnowerVocab] [QualityVocab] [SupremeVocab] [NatureVocab] [DespondencyVocab]

/-- That ill leads to the other, in any family, then or later. -/
def LeadsTo (x y : Ill) : Prop := ∀ f t, Befalls x f t → ∃ t', t ≼ t' ∧ Befalls y f t'

/-- What each step of Arjuna's argument says. **These are definitions and not premises:** nothing in the project assumes any of them. -/
def Claim : Step → Prop
  /- 1.31: "I see no good (*śreyas*) in killing my own people". The word is that of 2.31 and 3.35, *śreyaḥ*, "better". So: the battle is not better for him than
  anything else. -/
  | .noGood => ∀ a, ¬ BetterFor arjuna battle a
  /- 1.32: "I do not hanker after victory, nor a kingdom, nor pleasures." Said of that moment. -/
  | .noHankering => ∀ k, ¬ Desires arjuna (prize k) onset
  /- 1.36, 1.39: "only sin will come to us." So: whenever he fights this battle, he sins. -/
  | .onlySin => ∀ t, Performs arjuna battle t → IncursSin arjuna t
  /- 1.36–37: "how can we be happy, having killed our own?" So: once he fights, he is never happy again. -/
  | .noHappiness => ∀ t t', Performs arjuna battle t → t ≼ t' → ¬ Happy arjuna t'
  /- 1.38–39: to fight is to do the evil of destroying the family. -/
  | .ruinsFamily => ∀ t, Performs arjuna battle t → ∃ t', t ≼ t' ∧ RuinerOf arjuna kula t' ∧ Befalls .ruin kula t'
  /- 1.40: when the family is ruined, its ancient duties perish. -/
  | .dutiesLost => LeadsTo .ruin .familyDutiesLost
  /- 1.40: when they perish, vice overwhelms the family. -/
  | .vice => LeadsTo .familyDutiesLost .vice
  /- 1.41: when vice prevails, the women of the family are corrupted. **Arjuna's words, not the Gita's teaching.** Compare 9.32. -/
  | .womenCorrupted => LeadsTo .vice .womenCorrupted
  /- 1.41: and then there is intermingling. In 3.24 Krishna uses the same word, but of what would follow if *he* stopped acting. -/
  | .intermingling => LeadsTo .womenCorrupted .intermingling
  /- 1.42: intermingling leads to hell, for the ruiners of the family and for the family. -/
  | .hellForRuiners => ∀ p f s t, s ≼ t → RuinerOf p f s ∨ OfFamily p f → Befalls .intermingling f t → ∃ t', t ≼ t' ∧ EntersHell p t'
  /- 1.42: and their forefathers fall, deprived of the offerings. -/
  | .forefathersFall => LeadsTo .intermingling .forefathersFall
  /- 1.43: and the duties of the caste are destroyed. -/
  | .casteDutiesLost => LeadsTo .intermingling .casteDutiesLost
  /- 1.44: men whose family duties are destroyed dwell in hell. -/
  | .heardOfHell => ∀ p f t, OfFamily p f → Befalls .familyDutiesLost f t → ∃ t', t ≼ t' ∧ EntersHell p t'
  /- 1.45: it is a great sin to kill one's own out of greed for the pleasures of a kingdom. -/
  | .sinOfGreed => ∀ t, Performs arjuna battle t → Greedy arjuna t → IncursSin arjuna t
  /- 1.46: to be killed, unresisting and unarmed, would be better for him. *Kṣemataram*, "safer, more beneficial", is read as "better". -/
  | .betterKilled => BetterFor arjuna yielding battle

/-- The steps that lead from fighting to hell (1.38–42). -/
def chain : List Step := [.ruinsFamily, .dutiesLost, .vice, .womenCorrupted, .intermingling, .hellForRuiners]

/-! ## Textual premises: what happened, and what he thought -/

class Textual : Prop where
  /-- 1.22: "with whom I *must fight* (*yoddhavyam*) in this enterprise of war", and 1.20, "the clash of weapons about to begin". The battle had fallen to him. -/
  bg_1_22 : Occasion arjuna battle onset
  /-- 1.27–28: "overcome by supreme pity". -/
  bg_1_27 : OvercomeByPity arjuna onset
  /-- 1.28: "my own people" (*svajana*). They are his family, and he is of it. -/
  bg_1_28 : OfFamily arjuna kula
  /-- 1.31–46: he holds these views. **That they are true is not said.** 1.44 is left out, because he only says that he has heard it. -/
  bg_1_31 : ∀ s, s ≠ .heardOfHell → Holds s onset
  /-- 1.44: "thus we have heard". -/
  bg_1_44 : HasHeard .heardOfHell onset
  /-- 1.47: he sat down, his mind afflicted by sorrow. -/
  bg_1_47_sorrow : Sorrowful arjuna onset
  /-- 1.47: and cast aside his bow and arrows. -/
  bg_1_47_bow : LaysDownBow arjuna onset
  /-- 1.47 with 2.10: Krishna's teaching comes after this. -/
  bg_1_47_before : onset ≼ now

open Ch02.Textual Ch02.Interp Ch03.Textual Ch04.Textual Ch05.Textual Ch06.Textual Ch09.Textual Ch11.Textual Ch16.Textual Textual

/-! ## Block 1: his state (1.27–1.30, 1.47) -/

/-- 1.47 with 6.23 and 2.66: sorrowing, he does not have yoga, steady wisdom, peace or happiness at that moment. This says what the teaching has to bring. Uses `bg_6_23`,
`bg_2_66_wisdom`, `bg_2_66_meditation` and `bg_2_66_peace`. -/
theorem bg_1_47 [Ch02.Textual] [Ch06.Textual] [Textual] :
    ¬ Disciplined arjuna onset ∧ ¬ Steady arjuna onset ∧ ¬ Peaceful arjuna onset ∧ ¬ Happy arjuna onset :=
  have d : ¬ Disciplined arjuna onset := fun d => bg_6_23 _ _ d bg_1_47_sorrow
  have p := bg_2_66_peace _ _ (bg_2_66_meditation _ _ d)
  ⟨d, bg_2_66_wisdom _ _ d, p, bg_2_66_happiness _ _ p⟩

/-- 1.27 against 12.13. Compassion is praised in 12.13 and 16.2, and pity is blamed in 2.2–3. The words differ (*kṛpā*; *karuṇa*, *dayā*), and so does what goes with them: the compassionate
one of 12.13 is also the same in sorrow and happiness and controlled, and so past sorrow. Arjuna sorrows. So being overcome by pity is not being that person. (That he lacks compassion is not said.)
Uses `Ch06.bg_6_8` and `bg_6_23`. For the other half, that whoever has the marks of 12.13 *fights*, see `Ch12.hating_none_he_fights`. -/
theorem pity_is_not_the_friendliness_of_12_13 [Ch02.Textual] [Ch02.Interp] [Ch06.Textual] [Textual] :
    ¬ ∀ p t, OvercomeByPity p t → FriendOfAll p t :=
  fun misreading => bg_6_23 _ _ (bg_6_8 arjuna onset (misreading _ _ bg_1_27).controlled).1 bg_1_47_sorrow

/-- 1.47 with 2.11, "you grieve for those not to be grieved for": whatever he grieves for, it does not merit grief. Uses `Ch02.nothing_is_grievable`. Bridge: `interp_grief_needs_loss`. -/
theorem his_grief_has_no_object [Ch02.Textual] [Ch02.Interp] (e : Entity) (_ : Grieves arjuna e onset) : ¬ Grievable e :=
  nothing_is_grievable e

/-- 1.47, "casting aside his bow". *If* that already counted as refusing the battle, then at that moment he sins, loses his fame, desires something and is deluded (2.33–34, 3.37–40). The verse
does not say so, and 2.33 is a warning: "if you will not fight". Uses `bg_2_33_sin`, `bg_2_34` and `Ch03.anatomy_of_sin`. -/
theorem if_this_were_already_refusal [Ch02.Textual] [Ch03.Textual] [Textual] (refusal : ¬ Performs arjuna battle onset) :
    IncursSin arjuna onset ∧ Infamous arjuna onset ∧ (∃ o, Desires arjuna o onset) ∧ Deluded arjuna onset :=
  have s := bg_2_33_sin _ bg_1_22 refusal
  ⟨s, bg_2_34 _ bg_1_22 refusal, bg_3_37_sin _ _ s, (anatomy_of_sin _ _ s).2.2.1⟩

/-- What lies ahead of him: after that sorrow he attains Krishna and is released. Uses `Ch07.arjuna_will_be_released`. Bridge: `interp_bg_4_attaining_releases`. -/
theorem from_sorrow_to_release [Ch04.Textual] [Ch04.Interp] [Ch07.Textual] [Textual] :
    Sorrowful arjuna onset ∧ ∃ t, onset ≼ t ∧ AttainsKrishna arjuna t ∧ Released arjuna t :=
  let ⟨t, l, h⟩ := arjuna_will_be_released
  ⟨bg_1_47_sorrow, t, Sorts.le_trans bg_1_47_before l, h⟩

/-! ## Block 2: steps that are denied (1.31, 1.46) -/

/-- 1.31 is denied. Something *is* worse for him than this battle: living on alms, his own alternative in 2.5. Uses `Ch03.battle_better_than_alms`. Bridges: `interp_arjuna_kshatriya`,
`interp_bg_3_alms_not_kshatriya`. -/
theorem bg_1_31 [Ch02.Textual] [Ch02.Interp] [Ch03.Textual] [Ch03.Interp] : ¬ Claim .noGood :=
  fun h => h _ battle_better_than_alms

/-- 1.46 is denied: nothing is better for a kshatriya than a righteous battle, and so not being killed unresisting either. Uses `Ch02.bg_2_31`. Bridge: `interp_arjuna_kshatriya`. -/
theorem bg_1_46 [Ch02.Textual] [Ch02.Interp] : ¬ Claim .betterKilled := bg_2_31.2 _

/-- 1.46 with 2.33–34: if the battle falls to him and he does not fight, for example because he yields, he incurs both the sin he wanted to avoid and infamy, "worse than death". Uses
`bg_2_33_sin` and `bg_2_34`. -/
theorem yielding_does_not_avoid_sin [Ch02.Textual] (t : Time) (o : Occasion arjuna battle t) (n : ¬ Performs arjuna battle t) :
    IncursSin arjuna t ∧ Infamous arjuna t :=
  ⟨bg_2_33_sin t o n, bg_2_34 t o n⟩

/-! ## Block 3: is it a sin? (1.36, 1.39, 1.45) -/

/-- 1.36, "only sin", if it were true. Then he had no way out: at that very moment he sinned whether he fought or not (2.33). And he could never have both the battle before him and yoga, so that
2.38 would promise something that cannot happen. Uses `bg_2_33_sin`, `Ch02.arjuna_in_yoga_fights` and `Ch02.bg_2_38_yoga`. -/
theorem if_fighting_were_only_sin [Ch02.Textual] [Textual] (h : Claim .onlySin) :
    IncursSin arjuna onset ∧ ¬ ∃ t, Occasion arjuna battle t ∧ Yoga arjuna t :=
  ⟨Classical.byCases (h onset) (bg_2_33_sin _ bg_1_22),
    fun ⟨t, o, y⟩ => have f := arjuna_in_yoga_fights t o y; bg_2_38_yoga t f y (h t f)⟩

/-- 1.36 is denied for one who acts with equanimity: if he ever fights so, the claim is false. This is all that 2.38 says. That he does fight so is not a premise; it can happen
(`Model.obedient_arjuna_model`). Uses `Ch02.bg_2_38_yoga`. -/
theorem bg_1_36 [Ch02.Textual] (t : Time) (f : Performs arjuna battle t) (y : Yoga arjuna t) : ¬ Claim .onlySin :=
  fun h => bg_2_38_yoga t f y (h t f)

/-- Does the Gita deny that this killing is a sin? Only on a condition. If he fights and it *is* a sin, then he desires something and lacks equanimity: the sin comes from these, and not from the
fighting alone. **No premise says that fighting without equanimity is sinless**; `Model.greedy_warrior_model` shows that it can be a sin. Uses `bg_3_37_sin` and `bg_2_38`. -/
theorem if_he_sins_in_fighting [Ch02.Textual] [Ch03.Textual] (t : Time) (f : Performs arjuna battle t) (s : IncursSin arjuna t) :
    (∃ o, Desires arjuna o t) ∧ ¬ Yoga arjuna t :=
  ⟨bg_3_37_sin _ _ s, fun y => bg_2_38_yoga t f y s⟩

/-- 1.45 is left standing, and Krishna agrees about greed: it is ruinous, a gate of hell, and Arjuna should forsake it (16.21). What he should give up is the greed, and not the battle. That fighting
out of greed is always a sin is not proved here: no verse so far denies or states it. It can be so (`Model.greedy_warrior_model`). Uses `bg_16_21_greed`, `bg_16_21_ought` and `Ch04.krishna_is_not_arjuna`. -/
theorem bg_1_45 [Ch04.Textual] [Ch16.Textual] (t : Time) (g : Greedy arjuna t) :
    (∃ t', t ≼ t' ∧ Ruined arjuna t') ∧ OughtToForsake arjuna .greed t :=
  ⟨bg_16_21_greed _ t g, bg_16_21_ought _ t _ fun e => krishna_is_not_arjuna e.symm⟩

/-! ## Block 4: is his indifference detachment? (1.32–1.37) -/

/-- 1.32 is left standing, and still it is not the detachment of chapter 2. Suppose he desires neither victory, nor a kingdom, nor pleasures, and yet does not fight. Then he desires something *else*
(3.37 with 2.33). What it is, the text does not say; 1.33 suggests that it is his own people. Uses `Ch03.refusal_is_desire`. -/
theorem bg_1_32 [Ch02.Textual] [Ch03.Textual] [Textual] (h : Claim .noHankering) (n : ¬ Performs arjuna battle onset) :
    ∃ o, Desires arjuna o onset ∧ ∀ k, o ≠ prize k :=
  let ⟨o, d⟩ := refusal_is_desire _ bg_1_22 n
  ⟨o, d, fun k e => h k (e ▸ d)⟩

/-- If he had really desired nothing at all, he would have fought. Uses `Ch03.refusal_is_desire`. -/
theorem if_detached_he_would_fight [Ch02.Textual] [Ch03.Textual] [Textual] (h : ∀ o, ¬ Desires arjuna o onset) :
    Performs arjuna battle onset :=
  Classical.byContradiction fun n => let ⟨o, d⟩ := refusal_is_desire _ bg_1_22 n; h o d

/-- 1.36–37 is denied for one who, having fought, controls his senses and renounces all actions mentally: he is happy (5.13). For one who still desires it is true, but by 2.70 and 2.66 that is so
whether or not he has fought. Uses `bg_5_13_happy` and `Ch02.bg_2_70_happy`. -/
theorem bg_1_37 [Ch02.Textual] [Ch05.Textual] :
    ((∃ t t', Performs arjuna battle t ∧ t ≼ t' ∧ SensesControlled arjuna t' ∧ RenouncesMentally arjuna t') → ¬ Claim .noHappiness) ∧
      ∀ o t, Desires arjuna o t → ¬ Happy arjuna t :=
  ⟨fun ⟨t, t', f, l, c, r⟩ h => h t t' f l (bg_5_13_happy _ _ c r), fun o t d h => bg_2_70_happy _ t h o d⟩

/-! ## Block 5: the ruin of the family (1.38–1.44) -/

/-- The argument is valid: *if* every link of the chain holds, and he fights, he falls into hell. Uses no premise at all. -/
theorem the_chain_is_valid (h : ∀ s ∈ chain, Claim s) (t : Time) (f : Performs arjuna battle t) : ∃ t', t ≼ t' ∧ EntersHell arjuna t' :=
  let ⟨t₁, l₁, r, b₁⟩ := (h .ruinsFamily (by decide) : Claim .ruinsFamily) t f
  let ⟨t₂, l₂, b₂⟩ := (h .dutiesLost (by decide) : Claim .dutiesLost) _ t₁ b₁
  let ⟨t₃, l₃, b₃⟩ := (h .vice (by decide) : Claim .vice) _ t₂ b₂
  let ⟨t₄, l₄, b₄⟩ := (h .womenCorrupted (by decide) : Claim .womenCorrupted) _ t₃ b₃
  let ⟨t₅, l₅, b₅⟩ := (h .intermingling (by decide) : Claim .intermingling) _ t₄ b₄
  let ⟨t₆, l₆, e⟩ := (h .hellForRuiners (by decide) : Claim .hellForRuiners) arjuna kula t₁ t₅
    (Sorts.le_trans l₂ (Sorts.le_trans l₃ (Sorts.le_trans l₄ l₅))) (.inl r) b₅
  ⟨t₆, Sorts.le_trans l₁ (Sorts.le_trans l₂ (Sorts.le_trans l₃ (Sorts.le_trans l₄ (Sorts.le_trans l₅ l₆)))), e⟩

/-- But its conclusion does not hold for everyone who fights. If he fights freed from desire, anger and greed (16.22), he falls into no hell, and so some link of the chain is false. **Which one, Krishna
never says**, and neither does this theorem. Uses `bg_16_21_gate`. -/
theorem the_chain_breaks [Ch16.Textual] (t : Time) (f : Performs arjuna battle t) (g : FreedFromGates arjuna t) : ¬ ∀ s ∈ chain, Claim s :=
  fun h => let ⟨t', l, e⟩ := the_chain_is_valid h t f
  let ⟨x, o⟩ := bg_16_21_gate _ t' e
  g t' l x o

/-- 11.32, the nearest thing to an answer: the warriors fall even without him. So *if* their fall is what ruins the family, his refusing does not prevent it. That these warriors are of his family, and that their
fall ruins it, is a hypothesis here; the text says neither in 11.32–34. Uses `bg_11_32` and `bg_11_34_slain`. -/
theorem refusing_does_not_save_the_family [Ch11.Textual] (their_fall_is_its_ruin : ∀ p t, SlainIn p battle t → ∃ t', t ≼ t' ∧ Befalls .ruin kula t')
    (_ : ∀ t, ¬ Performs arjuna battle t) : (∃ p t, SlainIn p battle t) ∧ ∃ t, Befalls .ruin kula t :=
  let ⟨p, s⟩ := bg_11_34_slain
  let ⟨t, d⟩ := bg_11_32 p s
  let ⟨t', _, r⟩ := their_fall_is_its_ruin p t d
  ⟨⟨p, t, d⟩, t', r⟩

/-- 1.44, what he has heard, if it were true without exception: then no one whose family duties are destroyed could be freed from desire, anger and greed, and so neither could he, if his own
family's are destroyed. Not a contradiction. Uses `bg_16_21_gate`. -/
theorem bg_1_44_if_without_exception [Ch16.Textual] [Textual] (h : Claim .heardOfHell) :
    (∀ p f t, OfFamily p f → Befalls .familyDutiesLost f t → ¬ FreedFromGates p t) ∧
      ∀ t, Befalls .familyDutiesLost kula t → ¬ FreedFromGates arjuna t :=
  have all : ∀ p f t, OfFamily p f → Befalls .familyDutiesLost f t → ¬ FreedFromGates p t :=
    fun p f t o b g => let ⟨t', l, e⟩ := h p f t o b
    let ⟨x, y⟩ := bg_16_21_gate _ t' e
    g t' l x y
  ⟨all, fun t => all _ _ t bg_1_28⟩

/-- 1.42–44 with 9.32: whatever has befallen the family, whoever of it takes refuge in Krishna reaches the highest Goal and is released. 9.32 has no exception, and names women among those of whom it is true, whom 1.41
blames. It does not say that the chain is false. Uses `Ch09.Textual.bg_9_32`. Bridge: `interp_bg_6_highest_goal_releases`. -/
theorem refuge_is_open_to_the_ruined [Ch06.Interp] [Ch09.Textual] (p : Person) (f : Family) (t : Time) (_ : OfFamily p f) (_ : Befalls .familyDutiesLost f t)
    (r : TakesRefuge p t) : ∃ t', t ≼ t' ∧ AtHighestGoal p t' ∧ Released p t' :=
  let ⟨t', l, g⟩ := Ch09.Textual.bg_9_32 p t r
  ⟨t', l, g, Ch06.Interp.interp_bg_6_highest_goal_releases p t' g⟩

/-! ## What becomes of each step -/

/-- What chapters 2 to 17 do to a step. -/
inductive Fate
  | denied        -- its negation is proved
  | deniedIfEven  -- its negation is proved for an Arjuna who acts with equanimity, or is controlled and renounces mentally
  | stands        -- neither denied nor answered, and in keeping with what Krishna says
  | unanswered    -- Krishna never speaks to it
  deriving DecidableEq, Repr

/-- A summary, not a theorem. *Denied*: `bg_1_31`, `bg_1_46`. *If even*: `bg_1_36`, `bg_1_37`. *Stands*: `bg_1_32`, `bg_1_45`. *Unanswered*: that each can be true and each can be false, whatever Krishna has said so far, is
`Model.family_chain_is_open`. -/
def fate : Step → Fate
  | .noGood | .betterKilled => .denied
  | .onlySin | .noHappiness => .deniedIfEven
  | .noHankering | .sinOfGreed => .stands
  | .ruinsFamily | .dutiesLost | .vice | .womenCorrupted | .intermingling | .hellForRuiners | .forefathersFall | .casteDutiesLost
  | .heardOfHell => .unanswered

/-! ## Verses recorded as data -/

/-- Verses kept as data. The others of 1.22–47 are in `Textual` or in `Claim`. The signs of 1.28 are in `bodilySigns`. -/
def recorded : List RecordedVerse := narrative.filter (fun v => v.verse != 22 && v.verse != 27) ++ [
  ⟨1, 29, .arjuna, "He trembles, and his hair stands on end."⟩,
  ⟨1, 30, .arjuna, "The Gandiva slips from his hand, his skin burns, he cannot stand, his mind whirls, and he sees adverse omens."⟩,
  ⟨1, 33, .arjuna, "Those for whose sake a kingdom is desired stand here, having given up life and wealth."⟩,
  ⟨1, 34, .arjuna, "Teachers, fathers, sons, grandfathers and other kinsmen."⟩]

end Gita.Ch01
