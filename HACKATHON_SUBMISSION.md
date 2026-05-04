# 🕵️ METIS Detective Agency

> **AI-Powered Mystery Investigation** — Solve noir mysteries using AI-generated evidence, vision analysis, and narrative deduction.

---

## 🎯 One-Liner

A fully immersive, multi-modal detective experience where you investigate AI-generated noir mysteries using the Hermes Agent's vision capabilities and narrative storytelling.

---

## 🏆 Hackathon Entry

- **Event**: Hermes Agent Creative Hackathon 2026
- **Deadline**: May 3, 2026
- **Prize Pool**: $25,000 USD
- **Sponsors**: Nous Research + Kimi Moonshot
- **Theme**: Creative applications of Hermes Agent

---

## 🎮 What Is It?

**METIS Detective Agency** is a single-skill mystery investigation game where:

1. You browse pre-made noir mysteries (easy to medium difficulty)
2. Examine AI-generated evidence (crime scenes, documents, suspect portraits)
3. Use Hermes Agent's **vision capabilities** to analyze clues
4. Question suspects through noir-style interrogations
5. Build your theory and make an accusation
6. Get scored on alignment with the truth, earning detective ranks from Constable to Chief Inspector

### Core Innovation

The first detective game that:
- **Generates all visual evidence** with AI (Pollinations.ai)
- **Uses vision models** to analyze evidence (Kimi K2.6)
- **Operates entirely in CLI/TUI** — no web, no video, no audio
- **Runs as a single Hermes skill** — everything in one place
- **Implements dramatic confirmation gates** before truth reveals

---

## 🚀 Quick Start

### Installation

```bash
# Install the skill
hermes skill:install metis-detective

# Or load directly from the repo
hermes skill:run /home/shoko/repositories/metis-agent/detective/SKILL.md
```

### Playing

```bash
hermes skill:run detective/SKILL.md
```

Then say:
```
> play a case
> browse cases
> create a new case
```

---

## 🎯 Key Features

| Feature | Description |
|---------|-------------|
| **Pre-made Cases** | 3+ cases bundled (easy & medium difficulty) |
| **AI Image Generation** | All evidence generated via Pollinations.ai (free, no API key) |
| **Vision Analysis** | Kimi K2.6 analyzes evidence images for hidden clues |
| **Case Creation** | Generate new mysteries with AI assistance |
| **Investigation Loop** | Examine → Analyze → Question → Accuse → Reveal |
| **Confirmation Gates** | Dramatic "Are you sure?" before truth reveal |
| **Detective Ranks** | Constable → Inspector → Sergeant → Chief Inspector |
| **Re-Examine Mode** | Post-reveal evidence walkthrough with truth context |
| **Single Skill** | Everything in one `SKILL.md` — no complexity |

---

## 📂 File Structure

```
metis-agent/
├── HACKATHON_PLAN.md              ← Development planning document
├── HACKATHON_SUBMISSION.md        ← This README
└── detective/                     ← ⭐ Main skill
    └── SKILL.md                   ← Single unified skill file

Installed cases:
└── ~/.hermes/detective/cases/
    ├── easy-01-the-stolen-lunch/
    ├── easy-02-the-broken-vase/
    └── the-vanishing-dr-faraday/
```

---

## 🎮 Gameplay Example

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

> the-vanishing-dr-faraday
```

The game then:
1. Presents the noir briefing
2. Lists available evidence and suspects
3. Guides you through the investigation
4. Renders evidence images via `catimg`
5. Analyzes evidence with vision (Kimi K2.6)
6. Confirms your accusation
7. Reveals the truth with alignment stats

---

## 🛠️ Technical Architecture

### Single Skill Design

**Decision**: Everything in one `detective/SKILL.md`

**Why?**
- Single entrypoint — user loads one skill to start
- Cleaner workflow — case selection, creation, and playing all flow naturally
- Less cognitive load — no switching between skills
- Better demo experience — everything works from one file

### Mode Detection

The skill auto-detects user intent:

| Input | Mode |
|-------|------|
| `play`, `solve`, `browse cases` | **PLAY** |
| `create`, `make a mystery`, `design` | **CREATE** |
| `accuse`, `I'm done`, `that's my theory` | **ACCUSATION** |
| `re-examine`, `show how it connects` | **RE-EXAMINE** |
| Everything else | **MAIN MENU** |

### Image Generation Pipeline

```
┌──────────────┐
│  Draft       │ ← User + Hermes brainstorm
│  (concept)   │
└──────┬───────┘
       │
       ▼
┌──────────────────┐
│  Extract Image    │ ← What images do we need?
│  Requirements     │
└──────┬───────────┘
       │
       ▼
┌──────────────────┐
│  Generate Images  │ ← Pollinations API
│  via AI           │
└──────┬───────────┘
       │
       ▼
┌──────────────────┐
│  Strip & Save     │ ← Remove image details + truth
│  to Case YAML     │
└──────┬───────────┘
       │
       ▼
┌──────────────────┐
│  Encrypt Truth    │ ← Double-encrypt, save separately
│  to truth.enc     │
└──────────────────┘
```

### Truth Encryption (Double-Layer)

**Layer 1 (Outer)**: Spoiler warning + confirmation prompt
```
⚠️ CASE SOLUTION — SPOILER WARNING ⚠️
This file contains the solution to the case.
Only proceed if you're ready to reveal the truth.

Type 'REVEAL TRUTH' to continue:
```

**Layer 2 (Inner)**: Base64-encoded YAML with actual truth

**Purpose**:
- Hermes-proofing — Agent won't accidentally read spoilers
- Dramatic tension — "Are you sure?" gate creates ritual
- Spoiler protection — Even if file is visible, it's unreadable

---

## 🖼️ Image Generation

### Default: Pollinations.ai

```bash
GET https://image.pollinations.ai/prompt/{prompt}
```

**Why Pollinations?**
- ✅ Free, no API key required
- ✅ Public API since 2023
- ✅ Returns JPEG (768x768) directly
- ✅ Rate-limited but sufficient for hackathon

**Prompt Templates:**

#### Documents
```
"1950s noir detective aesthetic, faded parchment, typewriter text, 
 mysterious letter, noir lighting, film noir style, 
 black and white with subtle warm tones, {details}"
```

#### Suspects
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

### Quality Tips
- ✅ Add: "film noir", "vintage [era]", "dramatic lighting", "high detail"
- ❌ Avoid: "cartoon", "anime", "modern", "colorful"

---

## 🔬 Vision Analysis

The game leverages **Kimi K2.6's vision capabilities** to:

1. **Analyze evidence** — Find hidden details the player might miss
2. **Connect clues** — Show relationships between different pieces of evidence
3. **Generate descriptions** — Rich noir prose describing what's in images
4. **Support deduction** — Help players build stronger theories

**Usage:**
```
> analyze evidence-01
```

The skill calls the `read` tool with vision-enabled model to analyze each evidence image.

---

## 🎯 Detective Ranks

Post-game scoring assigns a rank based on alignment percentage:

| Range | Rank | Badge |
|-------|------|-------|
| 0-30% | 🚫 Misguided | (none) |
| 30-50% | 👮 Constable | 🥉 |
| 50-70% | 🔍 Detective Sergeant | 🥈 |
| 70-90% | 🕵️ Detective Inspector | 🥇 |
| 90-100% | ⭐ Chief Inspector | 🌟 |

### Stats Shown After Reveal

```
📊 YOUR SCORE
─────────────────────────────
Alignment:      85%  (strong case)
Evidence Found:  3/4  (missed one clue)
Turns Taken:     12  (about 20 min)
```

---

## 🎨 Pre-Installed Cases

### 1. The Vanishing of Dr. Faraday (Medium)
**Genre**: Classic Noir  
**Setting**: 1950s, old manor house  
**Victim**: Dr. Faraday (researcher)  
**Key Clues**: Torn letter, bloodied cufflink  
**Suspects**: Victoria Ashford (estranged wife), James Whitaker (research partner)

### 2. The Stolen Lunch (Easy)
**Genre**: Light Noir  
**Setting**: Modern household  
**Victim**: Sandwich (metaphorically)  
**Key Clues**: Torn napkin, crumbs  
**Suspects**: Butler, Maid

### 3. The Broken Vase (Easy)
**Genre**: Light Noir  
**Setting**: 1950s living room  
**Victim**: Antique vase  
**Key Clues**: Broken glass, footprints  
**Suspects**: Family members

---

## 🎬 Case Creation Workflow

Users can create new cases with two modes:

### Mode A: Full AI Generation
```
> create a case

"Let me handle everything. Tell me:
- Genre? (Noir / Modern / Period / Random)
- Difficulty? (Easy / Medium / Hard)
- Setting? (Mansion / Train / Office / Free-form)
"
```

### Mode B: Collaborative Creation
```
> create a case

"Let's craft this together. Answer a few questions:
[1] Genre: Noir / Modern / Period / Random
[2] Difficulty: Easy / Medium / Hard
[3] Setting: Mansion / Train / Office / [Free-form...]

→ After choices, generate draft
→ You can tweak: "Make the victim a musician"
→ Hermes generates images
→ Save case to ~/.hermes/detective/cases/
```

---

## 🐛 Known Limitations

### 1. Inline Image Rendering
**Issue**: `catimg` works in terminal, but Hermes captures stdout as tool results, so images aren't rendered inline in the chat.

**Workaround**: 
- User can run `catimg` directly in terminal
- Hermes describes what the image shows
- Vision analysis provides detailed descriptions

**Future**: Custom TUI panel or web dashboard with evidence viewer.

### 2. Terminal Protocol Support
**Issue**: Kitty/Sixel protocols blocked by tmux.

**Solution**: Using `catimg` ANSI block rendering instead.

### 3. Single Genre (Noir)
**Issue**: Only noir aesthetic supported.

**Future**: Template system for other genres (modern, period, etc.)

---

## 📈 Future Enhancements

| Feature | Status | Notes |
|---------|--------|-------|
| ✅ Single skill design | Complete | All in one SKILL.md |
| ✅ Pollinations integration | Complete | Free, no API key |
| ✅ Case creation pipeline | Complete | Draft → images → YAML → encrypt |
| ✅ Double encryption | Complete | Spoiler-proof |
| ✅ Detective ranks | Complete | Fun progression system |
| ✅ Re-examine mode | Complete | Post-game walkthrough |
| ⏳ Web evidence viewer | Planned | Custom dashboard panel |
| ⏳ Multiple genres | Planned | Template system |
| ⏳ User-uploaded images | Planned | Stretch goal |
| ⏳ Procedural generation | Planned | Infinite replayability |

---

## 🎓 Design Decisions

### Why Single Skill?

**Alternative options considered:**
1. Multiple skills (create/play/separate) — ❌ Too complex
2. Command-line tool — ❌ Not Hermes-native
3. Web application — ❌ Against hackathon scope

**Chosen**: Single skill with mode detection
- ✅ Single entrypoint
- ✅ Cleaner UX
- ✅ Less cognitive load
- ✅ Better demo experience

### Why Double Encryption?

**Layer 1**: "Are you sure you want spoilers?"
**Layer 2**: Base64-encoded truth YAML

**Why?**
- Hermes might accidentally read `truth.enc` when scanning directories
- Even if visible, Layer 1 shows a confirmation prompt, not the spoiler
- Layer 2 prevents reading without both keys
- Creates dramatic "Are you sure?" ritual

### Why Pollinations.ai?

**Criteria:**
- Free ✅
- No API key ✅
- Public and stable ✅
- Returns images directly ✅
- No signup required ✅

**Alternatives considered:**
- GPT Image 2 — Requires API key, heavier
- FLUX — Requires API key, heavier
- Stable Diffusion — Local setup complexity

**Chosen**: Pollinations for hackathon scope (free, simple, works)

### Why Noir Only?

**Rationale:**
- Strong, consistent aesthetic (monochrome, shadows, trench coats)
- Iconic image prompts (film noir style is instantly recognizable)
- Every evidence type works in noir
- Simple prompt templates — no branching logic
- Ships one genre well; add others later

---

## 🧪 Testing

### Verify Installation
```bash
hermes skill:list | grep detective
```

### Test Case Loading
```bash
hermes skill:run detective/SKILL.md
```

### Test Image Generation
```bash
# Test Pollinations directly:
curl "https://image.pollinations.ai/prompt/a+noir+detective"

# Test catimg:
catimg -w 80 -t ~/.hermes/detective/cases/the-vanishing-dr-faraday/images/evidence-01.jpg
```

### Test Vision Analysis
```bash
# Read a case file (vision-enabled):
hermes read ~/.hermes/detective/cases/the-vanishing-dr-faraday/images/evidence-01.jpg
```

---

## 📝 License

Created for **Hermes Agent Creative Hackathon 2026**.

Sponsors: **Nous Research** + **Kimi Moonshot**

---

## 🙏 Acknowledgments

- **Hermes Agent Team** — For the amazing TUI and skill system
- **Kimi Moonshot** — For the powerful K2.6 vision model
- **Pollinations.ai** — For the free image generation API
- **Hackathon Community** — For inspiration and feedback

---

## 📞 Contact & Feedback

- **Hackathon Discord**: discord.gg/nous-research → #hermes-agent-hackathon
- **Hermes Agent Repo**: https://github.com/NousResearch/hermes-agent
- **Pollinations.ai**: https://pollinations.ai

---

**Made with ❤️ for the Hermes Agent Community**

*Last updated: May 2, 2026*  
*Status: Ready for submission*
