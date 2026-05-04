# 🕵️ METIS Detective Agency

> **AI-Powered Mystery Investigation** — Solve noir mysteries using AI-generated evidence, vision analysis, and narrative deduction.

---

## 🎯 Quick Start

Load this skill and say one of:

```
> play a case
> solve a mystery
> browse cases
> create a case
> make a new mystery
```

---

## 📚 About This Skill

The METIS Detective Agency is an immersive mystery investigation experience where you're the lead detective in a noir mystery game. AI-generated evidence, vision analysis, and narrative storytelling guide you through the investigation.

### What You Get

- **Pre-made cases** — Browse and play existing mysteries (easy to hard difficulty)
- **Case creation** — Generate new mysteries with AI (hand-crafted or AI-assisted)
- **Evidence examination** — View AI-generated crime scene photos, documents, suspect portraits
- **Vision analysis** — Hermes analyzes evidence with Kimi K2.6's vision capabilities
- **Investigation loop** — Examine clues, question suspects, build your theory
- **Truth reveal** — Accuse the culprit and see how close you came
- **Detective ranks** — Earn ratings from Constable to Chief Inspector

### Installation

#### Option 1: Clone from GitHub (Recommended)
```bash
git clone <your-repo-url>
cd metis-agent
./install.sh
hermes skill:run detective/SKILL.md
```

#### Option 2: Manual
```bash
# Copy cases
mkdir -p ~/.hermes/detective/cases
cp -r assets/cases/* ~/.hermes/detective/cases/

# Optionally install as a permanent skill
mkdir -p ~/.hermes/skills/metis-detective
cp detective/SKILL.md ~/.hermes/skills/metis-detective/

# Run
hermes skill:run detective/SKILL.md
```

#### Option 3: Just run from repo (no install)
```bash
git clone <your-repo-url>
cd metis-agent
hermes skill:run detective/SKILL.md
# Note: Cases must be installed first (run ./install.sh)
```

**Dependencies:**
- `catimg` (optional but recommended for image rendering)
- `curl` (for Pollinations.ai image generation)

Cases install to: `~/.hermes/detective/cases/`
Skills install to: `~/.hermes/skills/metis-detective/SKILL.md`

---

## 🎮 Core Game Loop

```
┌─────────────────────────────────────────────────────────────────┐
│                     GAME LOOP                                    │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  1. START                                                       │
│     ┌─────────────────────────────────────┐                    │
│     │  "Welcome to METIS Detective        │                    │
│     │   Agency! What would you like?"     │                    │
│     │                                     │                    │
│     │  [1] Browse existing cases          │                    │
│     │  [2] Create a new case              │                    │
│     │  [3] Exit                           │                    │
│     └─────────────────────────────────────┘                    │
│            │                       │                            │
│            ▼                       ▼                            │
│  2a. EXISTING CASE        2b. CREATE NEW CASE                  │
│      ┌─────────────────┐     ┌──────────────────────────┐      │
│      │ List cases       │     │ "Want to help craft it  │      │
│      │ User picks one   │     │  or let me handle it?"  │      │
│      └────────┬────────┘     └────────┬─────────────────┘      │
│               │                       │                         │
│               └───────────┬───────────┘                         │
│                           ▼                                     │
│  3. INVESTIGATION                                              │
│     ┌─────────────────────────────────────┐                    │
│     │ Hermes: "Here's what we know..."    │                    │
│     │ (shows briefing, lists evidence)    │                    │
│     │                                     │                    │
│     │ "What would you like to do?"        │                    │
│     │ [1] Examine evidence [show image]   │                    │
│     │ [2] Analyze evidence [vision]       │                    │
│     │ [3] Question a suspect              │                    │
│     │ [4] Make an accusation              │                    │
│     │ [5] Review notes                    │                    │
│     └─────────────────────────────────────┘                    │
│            │                                                    │
│            ▼ (loop until accusation)                            │
│                                                                  │
│  4. ACCUSATION                                                 │
│     ┌─────────────────────────────────────┐                    │
│     │ "Who is the culprit?"               │                    │
│     │ "What was the motive?"              │                    │
│     │ "How was it done?"                  │                    │
│     │                                     │                    │
│     │ "Are you sure?" ◀── confirmation    │                    │
│     │ [Yes] → Compare vs truth            │                    │
│     │ [No] → Return to investigation      │                    │
│     └─────────────────────────────────────┘                    │
│            │                                                    │
│            ▼                                                    │
│  5. REVEAL                                                     │
│     ┌─────────────────────────────────────┐                    │
│     │ Decrypt and show truth              │                    │
│     │ Show alignment stats                │                    │
│     │                                     │                    │
│     │ "What now, detective?"              │                    │
│     │ [1] Re-examine evidence             │                    │
│     │ [2] Play another case               │                    │
│     │ [3] Exit                            │                    │
│     └─────────────────────────────────────┘                    │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🕵️ Mode Detection

The skill auto-detects your intent from your input:

| Your Input | Detected Mode |
|------------|---------------|
| `play a case`, `solve`, `browse cases` | **PLAY MODE** |
| `create a case`, `make a mystery`, `design` | **CREATE MODE** |
| `accuse`, `I'm done`, `that's my theory`, `the culprit is` | **ACCUSATION MODE** |
| `I want to re-examine`, `show me how it connects` | **RE-EXAMINE MODE** |
| Everything else | **MAIN MENU** |

---

## 📂 Available Cases

### Pre-Installed Cases

Cases are installed to `~/.hermes/detective/cases/`

```
Cases:
  └── easy-01-the-stolen-lunch/      ← Easy difficulty
  └── easy-02-the-broken-vase/       ← Easy difficulty
  └── the-vanishing-dr-faraday/      ← Medium difficulty (Noir flagship)
```

### Case Format

Each case directory contains:

```
<case-name>/
├── case.yaml          ← Case data (briefing, evidence, suspects — NO TRUTH)
├── truth.enc          ← 🔒 Double-encrypted truth (spoiler-proof)
└── images/            ← All evidence images
    ├── evidence-01.jpg
    ├── evidence-02.jpg
    └── suspects/
        ├── suspect-01.jpg
        └── suspect-02.jpg
```

---

## 🔐 Truth Encryption

The truth is **double-encrypted** in `truth.enc`:

**Layer 1 (Outer):**
```
⚠️ CASE SOLUTION — SPOILER WARNING ⚠️
This file contains the solution to the case.
Only proceed if you're ready to reveal the truth.

Type 'REVEAL TRUTH' to continue:
```

**Layer 2 (Inner):**
Base64-encoded YAML with the actual truth (culprit, motive, method)

**Why double encryption?**
1. **Hermes-proofing** — The agent won't accidentally read spoilers when scanning directories
2. **Dramatic tension** — The "Are you sure?" gate creates a ritual
3. **Spoiler protection** — Even if the truth file is visible, it's unreadable without both keys

---

## 📝 Case Creation Pipeline

### Step 1: Draft
Hermes and you brainstorm the case together. You provide:
- Genre, difficulty, setting
- Victim, suspects, basic plot
- Key details to include

### Step 2: Extract Image Requirements
Hermes determines what images are needed:
- Crime scene photo
- Evidence documents (letters, telegrams, etc.)
- Suspect portraits
- Physical evidence (weapons, objects)

### Step 3: Generate Images
Images are generated via **Pollinations.ai** (free, no API key):
- Documents: "1950s noir detective aesthetic, faded parchment, typewriter text..."
- Suspects: "1950s vintage passport photograph, [description], noir case file photo..."
- Crime scenes: "Noir crime scene photograph, [location], film noir aesthetic..."

### Step 4: Create Case YAML
Hermes strips image details and truth from the draft, saving only:
- Briefing narrative
- Evidence list (IDs, names, descriptions)
- Suspect profiles (photos, alibis, motives)

### Step 5: Encrypt Truth
The actual truth (culprit, motive, method) is:
1. Double-encrypted into `truth.enc`
2. Saved **separately** from the case YAML

### Step 6: Install
The case is installed to `~/.hermes/detective/cases/<new-case-name>/`

---

## 🖼️ Image Generation (Pollinations.ai)

### Default API
```bash
GET https://image.pollinations.ai/prompt/{prompt}
```
- Returns: JPEG (768x768)
- No API key required!
- Rate-limited but free

### Prompt Templates

#### Documents
```
"1950s noir detective aesthetic, faded parchment, typewriter text, 
 mysterious letter, noir lighting, film noir style, 
 black and white with subtle warm tones, {additional_details}"
```

#### Suspect Portraits
```
"1950s vintage passport photograph, {description}, noir detective 
 case file photo, dramatic lighting, slight grain, sepia tones"
```

#### Crime Scenes
```
"Noir crime scene photograph, {location}, {details}, 
 film noir aesthetic, police evidence markers, 
 high contrast black and white, dramatic shadows"
```

#### Physical Evidence
```
"Forensic evidence photograph, {object}, evidence tag, 
 noir lighting, dramatic shadows, black and white, 
 examination table, {details}"
```

### Quality Tips
- ✅ Add: "film noir", "vintage [era]", "dramatic lighting", "high detail"
- ❌ Avoid: "cartoon", "anime", "modern", "colorful" (breaks noir mood)
- 🎨 Aspect ratios: Images are 768x768, resize as needed if you want different ratios

---

## 🔬 Evidence Examination

### Examine Evidence
```
> show evidence-01
```
- Displays the image via `catimg` (ANSI block rendering)
- Hermes describes what's in the image

### Analyze with Vision
```
> analyze evidence-01
```
- Uses Kimi K2.6's vision capabilities
- Finds hidden details, connections, clues
- Provides deeper forensic analysis

### Question Suspects
```
> question suspect-01
```
- Hermes generates a noir-style interrogation
- Suspect responds based on their alibi and knowledge
- May reveal clues or mislead you

---

## ⚖️ Accusation & Confirmation Gate

### Step 1: State Your Theory
```
> I accuse [suspect] of [motive] using [method]
```

### Step 2: Confirmation Gate
Hermes asks:
```
"You seem confident. But I must ask — are you absolutely sure?
This accusation could have real consequences in this case."

[Yes, I'm sure] → Reveal truth
[No, I need more evidence] → Return to investigation
```

**Why the gate?**
- Creates dramatic tension
- Mimics real detective caution
- Prevents careless accusations
- Makes the reveal feel earned

### Step 3: Truth Reveal
If you confirm:
1. Truth is decrypted and displayed
2. Alignment statistics calculated
3. Detective rank assigned
4. Options presented: re-examine, play again, exit

---

## 📊 Detective Ranks & Stats

### Post-Game Statistics

```
═══════════════════════════════════
🔍 INVESTIGATION COMPLETE
═══════════════════════════════════

CASE: The Vanishing of Dr. Faraday
GENRE: Noir  |  DIFFICULTY: Medium

📊 YOUR SCORE
─────────────────────────────
Alignment:      85%  (strong case)
Evidence Found:  3/4  (missed one clue)
Turns Taken:     12  (about 20 min)

🏆 RATING: DETECTIVE INSPECTOR

  ┌──────────────────────────────────┐
  │  0-30%  🚫 Misguided            │
  │ 30-50%  👮 Constable            │
  │ 50-70%  🔍 Detective Sergeant   │
  │ 70-90%  🕵️ Detective Inspector  │
  │ 90-100% ⭐ Chief Inspector       │
  └──────────────────────────────────┘

═══════════════════════════════════
[1] Re-examine evidence   [2] Play another case   [3] Exit
═══════════════════════════════════
```

### Metrics Explained

- **Alignment %** — How well your theory matches the truth
- **Evidence Found** — Number of evidence items you examined
- **Turns Taken** — Rough time estimate for pacing feel
- **Rating** — Fun progression system

---

## 🔍 Re-Examine Mode

After the truth is revealed, you can choose to **re-examine evidence**:

```
> re-examine all
> re-examine evidence-01
> re-examine suspect-02
```

**What's different?**
- Hermes now **knows the truth**
- Descriptions connect evidence to the actual culprit
- Example: "See this coffee mug in the fridge? That was Alex's. They left it behind when they grabbed your lunch box."

**Use case:**
- If you disagreed with the reveal, re-examine to see how evidence connects
- If you got partial credit, see what you missed
- To fully understand the mystery

---

## 🛠️ Developer Notes

### File Structure
```
metis-agent/
├── detective/
│   └── SKILL.md      ← This file
└── HACKATHON_PLAN.md
```

### Dependencies
- **Hermes Agent** — with Kimi K2.6 model
- **catimg** — `sudo dnf install catimg` (ANSI image rendering)
- **Pollinations.ai** — Free image generation API (no key needed)

### Case Installation
```bash
# Cases install to: ~/.hermes/detective/cases/
# Skills install to: ~/.hermes/skills/metis-detective/SKILL.md

# To browse cases:
hermes skill:run detective
```

### Testing Image Gen
```bash
# Test Pollinations directly:
curl "https://image.pollinations.ai/prompt/a+noir+detective"

# Test catimg:
catimg -w 80 -t test-image.jpg
```

### Known Limitations
- **Inline images** — `catimg` works in terminal but Hermes captures stdout as tool results. Images are described by the model, not rendered inline.
- **Vision analysis** — Works via `read` tool with Kimi K2.6's vision capabilities
- **Terminal rendering** — Requires `catimg` installed; alternative is direct terminal use

---

## 🎯 Example Session

```
> play a case

═══════════════════════════════════
🕵️ METIS Detective Agency
═══════════════════════════════════

Welcome, detective. What would you like?

[1] Browse existing cases
[2] Create a new case
[3] Exit

> 1

═══════════════════════════════════
     📂 AVAILABLE CASES
═══════════════════════════════════

Easy:
  • easy-01-the-stolen-lunch
  • easy-02-the-broken-vase

Medium:
  • the-vanishing-dr-faraday

> easy-01-the-stolen-lunch

═══════════════════════════════════
  📜 CASE BRIEFING: The Stolen Lunch
═══════════════════════════════════

"The victim's sandwich went missing. 
Only crumbs and a suspicious note remain."

Evidence available:
  • evidence-01: Torn napkin
  • evidence-02: Crumbs on table

Suspects:
  • suspect-01: The Butler
  • suspect-02: The Maid

═══════════════════════════════════
What would you like to do?

[1] Examine evidence-01
[2] Analyze evidence-01 (vision)
[3] Question suspect-01
[4] Question suspect-02
[5] Review case notes
[6] Make an accusation
[7] Back to menu

> 1

═══════════════════════════════════
  📷 EVIDENCE: Torn Napkin
═══════════════════════════════════

[Image rendered via catimg]

A white paper napkin, partially torn 
from the corner. A few crumbs of turkey 
sandwich remain, along with a faint 
smudge of ketchup near the tear.

═══════════════════════════════════
What would you like to do?

> 6

═══════════════════════════════════
  ⚖️ ACCUSATION TIME
═══════════════════════════════════

Who is the culprit?
What was the motive?
How was it done?

> The Butler stole it for food

"You seem confident. But I must ask — 
are you absolutely sure? This accusation 
could have real consequences in this case."

[Yes, I'm sure]  [No, I need more evidence]

> Yes, I'm sure

═══════════════════════════════════
  🔓 TRUTH REVEALED
═══════════════════════════════════

THE CULPRIT: The Butler

THE MOTIVE: He was hungry and the
            housekeeper had been
            withholding his lunch
            allowance.

THE METHOD: He simply took the 
            sandwich from the 
            refrigerator.

═══════════════════════════════════
📊 YOUR SCORE
─────────────────────────────
Alignment:      100%  (perfect!)
Evidence Found:  0/2  (you went straight for the accusation!)
Turns Taken:     1    (speedrun!)

🏆 RATING: DETECTIVE INSPECTOR

═══════════════════════════════════
What now, detective?

[1] Re-examine evidence
[2] Play another case
[3] Exit

> 1
```

---

## 🔗 Resources

- **Hackathon Announcement**: https://x.com/NousResearch/status/2045225469088326039
- **Hermes Agent**: https://github.com/NousResearch/hermes-agent
- **Pollinations API**: https://pollinations.ai
- **Discord**: discord.gg/nous-research → #hermes-agent-hackathon

---

## 📝 License

For Hermes Agent Hackathon 2026. Created for Nous Research + Kimi Moonshot.

---

## 📦 Distribution

To share this with others:

1. Push the repo to GitHub
2. They run:
   ```bash
   git clone <your-repo-url>
   cd metis-agent
   ./install.sh
   hermes skill:run detective/SKILL.md
   ```

**GitHub repo structure:**
```
metis-agent/
├── detective/SKILL.md          # Main skill (send this file alone? No — cases needed too)
├── assets/cases/               # All case files (3 cases bundled)
│   ├── easy-01-the-stolen-lunch/
│   ├── easy-02-the-broken-vase/
│   └── the-vanishing-dr-faraday/
├── install.sh                  # One-command install
├── HACKATHON_SUBMISSION.md     # README / submission doc
└── README.md                   # Quickstart (optional)
```

**Can you just send the SKILL.md?** No — the case files (images, truth, YAML) live separately. You need the whole repo.

**Can you publish as a Hermes skill package?** Hermes supports `hermes skill:install` from local paths. For distribution, GitHub + install.sh is the simplest approach.

---

*Last updated: May 4, 2026*  
*Status: Active and ready for play*
