---
name: pair-o-docs
description: >
  Mine paradoxical puns from arbitrary source material (Wikipedia articles, documents, topics).
  A paradoxical pun is NOT mere irony — it requires a single English word or phrase that
  activates two simultaneous meanings which contradict each other in context. This skill
  encapsulates the full methodology: fetching random source material, extracting punnable
  features, generating candidates, applying a strict grading rubric, and surfacing only
  the best results. Use this skill when the user asks to find puns, generate wordplay,
  mine humor from articles or topics, play pun games, or explore the intersection of
  linguistics and humor. Also trigger when the user mentions "paradoxical puns,"
  "contradictory wordplay," "pun mining," or wants to automate pun generation.
---

# Pair-o-docs

## Why the Name

On the surface: "pair-o-docs" is a homophone for "paradox." You hear it, you groan,
you move on. Classic dad-joke scaffolding.

Underneath: the name describes exactly what the tool produces. A paradoxical pun is,
structurally, a **pair of docs** — two documented meanings of the same word, placed
side by side so you can see them contradict each other. The output of every successful
mining run is literally a pair of definitions (Meaning A, Meaning B) with a pivot word
holding them together.

Underneath that: **"pair"** is the quiet pivot. Pairing implies harmony — things that
go together, that match, that belong side by side. But the pairs this tool finds are
defined by *opposition*. Two meanings yoked together by spelling, at war in semantics.
Every pair-o-doc is an anti-pair: coupled because they refuse to couple.

Three layers: homophone, literal description, and a soft paradox in the word "pair" itself.
None of those layers is a 10/10 paradoxical pun on its own. But the skill isn't named
after a single pun — it's named after the structure of what it finds.

> *The runner-up was "Cleave Hitch" — named after the clove hitch, a fundamental*
> *sailing knot whose name derives from "cloven," the past tense of "cleave." Cleave*
> *is the most famous auto-antonym in English: it means both "to split apart" and*
> *"to cling together." A cleave hitch is a binding made from splitting — which is*
> *exactly what a paradoxical pun does. The name was ultimately too opaque for a tool*
> *name (clarity score: 1/3), but the word "cleave" remains the perfect example of*
> *what this tool mines for. If you need to explain what a paradoxical pun IS to*
> *someone, start with cleave.*

## What This Skill Does

Mines **paradoxical puns** from arbitrary source material. A paradoxical pun is the rarest
and most interesting form of wordplay: a single word or phrase whose two simultaneous
meanings create a logical contradiction in context.

This is NOT irony. This is NOT a clever observation. The test is strict:

> Can you point to ONE word where Meaning A and Meaning B are both active,
> and where A contradicts B?

If you can't point to the word, it's not a pun. Throw it out.

## The Taxonomy: Know What You're Looking For

Read `pun-taxonomy.md` before generating. It contains the formal definitions,
the grading rubric, and worked examples at every quality tier (10/10 down to 2/10).
**You must read this file first.** Do not skip it.

## Anti-Sycophancy Rules

Read `AGENTS.md` before scoring ANY user-submitted candidate.
The core rule: apply the same rubric to the user's ideas as to your own.
If you would strike through your own version, strike through theirs.
**Honest scoring is the service. Flattery is the failure mode.**

## Procedure

### Step 1: Acquire Source Material

**Batch mode (automated, for Claude Code):**

```bash
bash /path/to/pair-o-docs/fetch_articles.sh 5
```

If `curl` is available, fetch articles directly. If not, use web search with
deliberately obscure/random queries to simulate randomness:
- Search for a random year + random country + random domain (e.g., "1847 Bhutan agriculture")
- Use Wikipedia's random category pages
- The user may also provide URLs or topics directly

**Single article mode:** The user provides a URL or topic. Fetch it.

For each article, extract into a structured brief:
- **Subject**: What is this about?
- **Key facts**: 5-10 notable details (names, numbers, mechanisms, terminology)
- **Domain-specific vocabulary**: Technical terms from the relevant field
- **Proper nouns**: Names of people, places, things
- **Inherent contradictions or tensions**: Anything ironic, paradoxical, or surprising

### Step 2: Generate Candidates (Cast a Wide Net)

For each article, attempt to generate **10-20 candidate puns**. Most will fail.
That's expected. The yield rate for genuine paradoxical puns is roughly 1-3 per article
on a good article, and 0 on many articles.

**Mining strategies (try all of them):**

1. **Polysemy mining**: List every word associated with the subject that has multiple
   dictionary meanings. For each, ask: do any two meanings contradict in this context?

2. **Domain collision**: What words exist in BOTH the article's domain AND everyday English
   with different meanings? (e.g., "striking" in marine biology vs. aesthetics;
   "release" in music industry vs. letting go; "study" in art vs. academic labor)

3. **Name decomposition**: Break proper nouns into constituent English words.
   Do any of those words have meanings that contradict the person/thing's story?

4. **Antonym-in-disguise**: Find words whose two meanings are near-antonyms.
   (e.g., "outstanding" = exceptional AND standing outside; "counterproductive" =
   making counters AND failing to produce; "cleave" = split apart AND cling together)

5. **Technical term hijack**: Find jargon from the article's field that has a
   contradictory everyday meaning.

6. **Compound fracture**: Break compound words or phrases apart. Do the components
   mean something different (and contradictory) when separated?

### Step 3: Grade Ruthlessly

Read the grading rubric in `pun-taxonomy.md`. Apply it to every candidate.

**The three fatal questions (ask for EVERY candidate):**

1. **Is there a pivot word?** Can I point to exactly one word/phrase doing double duty?
   → If no: this is IRONY, not a pun. Score 0. Discard.

2. **Are both meanings genuinely active?** Does the sentence context support BOTH
   readings simultaneously, or does one require squinting?
   → If only one is natural: this is a WEAK PUN. Score 3-5.

3. **Do the two meanings contradict?** Is there a logical tension — where Meaning A
   being true makes Meaning B surprising, inappropriate, or impossible?
   → If no contradiction: this is a REGULAR PUN, not paradoxical. Score 5-6.

**Score thresholds:**
- **9-10**: Genuine paradoxical pun. Both meanings fully active, clean contradiction,
  no squinting required. The pivot word does all the work. **SURFACE THIS.**
- **7-8**: Strong pun with real contradiction but minor imperfection (one meaning
  slightly strained, or the contradiction is more ironic than truly paradoxical).
  **SURFACE WITH CAVEAT.**
- **5-6**: Regular pun without paradox, or paradox without a pivot word.
  **SHOW AS "ALMOST" EXAMPLE** with explanation of what's missing.
- **3-4**: Weak wordplay or forced connection. **STRIKETHROUGH.**
- **1-2**: Not a pun at all. Irony, observation, or just a joke. **STRIKETHROUGH.**

### Step 4: Present Results

Format output as follows:

```
## [Article Title] — Pair-o-docs Mining Results

### GEMS (9-10)
[Full pun with explanation of pivot word and both meanings]

### STRONG (7-8)
[Full pun with explanation + note on what keeps it from 10]

### ALMOST (5-6)
[Pun with explanation of what's missing — shown as learning examples]

### ~~RUBBLE (1-4)~~
~~[Struck through, with brief note on why it failed]~~
```

For each surfaced pun (7+), always explain:
- **Pivot word**: The exact word doing double duty
- **Meaning A**: First reading
- **Meaning B**: Second reading
- **The contradiction**: Why A and B are in tension
- **Score**: X/10 with one-line justification

### Step 5: Reflect on Yield

After processing, report:
- Articles processed: N
- Total candidates generated: N
- Gems (9-10): N
- Strong (7-8): N
- Almost (5-6): N
- Rubble (1-4): N
- **Yield rate**: Gems per article

If yield is 0 gems across 5+ articles, note that this is normal — paradoxical puns
are genuinely rare. Suggest the user try articles from domains with richer polysemy
(medicine, law, music, cooking, sports, architecture).

## Domain Tips

Some domains are richer than others for pair-o-docs mining:

- **Music**: "release," "flat," "sharp," "natural," "rest," "bar," "score," "note,"
  "pitch," "key," "bridge," "resolution," "movement," "composition"
- **Medicine**: "patient," "terminal," "vital," "critical," "discharge," "culture,"
  "operation," "practice," "case," "condition," "gross," "benign"
- **Law**: "sentence," "appeal," "court," "brief," "charge," "case," "execution,"
  "fine," "motion," "bar," "bench," "trust"
- **Cooking**: "seasoned," "tender," "rare," "well-done," "dressed," "fired,"
  "reduction," "fold," "proof," "blind"
- **Architecture**: "foundation," "story," "vault," "frame," "elevation," "pitch,"
  "plan," "draw," "draft," "order"
- **Military**: "rank," "discharge," "engagement," "battery," "campaign," "mine,"
  "arms," "fire," "company," "post"
- **Sailing**: "cleave," "port," "stern," "bow," "draft," "berth," "fast," "tide,"
  "current," "sound," "boom," "sheet"

## Running in Batch (Claude Code)

To mine puns from N random articles without user intervention:

```
Mine paradoxical puns from 10 random Wikipedia articles.
For each article, generate candidates, score them, and surface only 7+ results.
At the end, compile a leaderboard of all gems sorted by score.
```

The skill handles the full pipeline. No user intervention needed between articles.
