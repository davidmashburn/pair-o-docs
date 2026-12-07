# Batch Processing Template

When running pair-o-docs in batch mode (e.g., "mine puns from 10 random articles"),
follow this exact sequence for each article:

## Per-Article Pipeline

```
1. READ the article content
2. EXTRACT the brief:
   - Subject (1 sentence)
   - Key facts (5-10 bullets)
   - Domain vocabulary (list terms with multiple English meanings)
   - Proper nouns (decompose into English words where possible)
   - Inherent tensions (what's surprising, contradictory, or ironic about this subject?)

3. MINE candidates using ALL SIX strategies:
   a) Polysemy mining: list every polysemous word related to the subject
   b) Domain collision: words that live in this field AND everyday English
   c) Name decomposition: break proper nouns into English component words
   d) Antonym-in-disguise: words whose two meanings are near-opposites
   e) Technical term hijack: jargon with contradictory everyday meaning
   f) Compound fracture: break compound words/phrases into contradictory parts

4. For EACH candidate, answer the three fatal questions:
   - Is there a pivot word? (If no → irony, score 0)
   - Are both meanings genuinely active? (If not → weak, score 3-5)
   - Do the two meanings contradict? (If not → regular pun, score 5-6)

5. Score each candidate 1-10 per the rubric
6. Format output per the presentation template
```

## Compilation Template (after all articles)

After processing all articles, compile a final leaderboard:

```markdown
# Pair-o-docs — Batch Results

## Session Stats
- Articles processed: N
- Total candidates generated: N
- Gems (9-10): N
- Strong (7-8): N
- Almost (5-6): N
- Rubble (1-4): N
- Yield rate: X gems per article

## Leaderboard (sorted by score)

### 1. [Score]/10 — "[Pivot Word]" (from: [Article Title])
> [The pun, fully written out]
- **Pivot**: [word]
- **Meaning A**: [first reading]
- **Meaning B**: [second reading]
- **Contradiction**: [why they clash]

### 2. ...

## Best "Almost" Examples (5-6, for learning)
[Show 2-3 near-misses with explanation of what's missing]

## Notable Failures (for calibration)
[Show 2-3 candidates that SEEMED like puns but failed the three fatal questions,
with explanation of which question they failed]
```

## Tips for Honest Self-Assessment

The hardest part of this skill is being honest about what IS and ISN'T a pun.
When you've been staring at an article for a while, everything starts looking
like wordplay. Here are recalibration checks:

1. **The stranger test**: If you showed this to someone with no context, would
   they laugh or groan? Or would they say "I don't get it"? If the latter,
   you probably wrote irony, not a pun.

2. **The dictionary test**: Can you look up the pivot word and find both meanings
   listed as separate definitions? If meaning B requires a creative interpretation
   not in any dictionary, it's forced.

3. **The substitution test**: Replace the pivot word with a synonym for Meaning A.
   Does the sentence still make sense? Now replace with a synonym for Meaning B.
   Does it ALSO still make sense? If both substitutions work, both meanings are
   genuinely active. If only one works, you have a regular sentence, not a pun.

4. **The contradiction test**: Write "Meaning A says X. Meaning B says Y."
   Are X and Y genuinely in tension? Or are they just... different?
   "Release = publish" and "release = let go" are in tension when publishing
   something is what lets it go. "Sharp = musically sharp" and "sharp = intelligent"
   are just... two different things. No contradiction.
