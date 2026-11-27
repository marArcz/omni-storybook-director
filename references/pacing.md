# Pacing: length, scenes and word budgets

## Scene count by length
Each scene is one 10-second generation. The table gives story runtimes. If the end card counts toward the requested runtime, subtract its agreed duration before choosing the number of clips. Otherwise add its duration to the final export runtime.

| Target length | Scenes | Typical story shape |
|---|---|---|
| 30s | 3 | setup → turn → resolution |
| 40s | 4 | setup → problem → turn → resolution |
| 50s | 5 | setup → problem → attempt fails → turn → resolution |
| 60s | 6 | setup → problem → attempt fails → turn → climax → resolution |
| 80s | 8 | setup → world → problem → attempt 1 → attempt 2 → turn → climax → resolution |
| custom | round story seconds ÷ 10 up | add attempt or detail scenes in the middle, never at the ends |

For an exact story runtime, reserve the excess time as an animated hold after the final narrated beat, then trim that hold in the editor. For example, a 60s export with a 3s end card needs six clips. Finish the story by second 57 and trim the final clip’s last 3s. If the remainder is too short for the final beats, distribute the excess across planned narration-free visual holds at earlier clip boundaries while preserving the matching frames. A hold continues an existing visual and adds no story beat.

## Word budget per 10-second scene
| Detail level | Narrated words per scene | Text phrase length | Notes |
|---|---|---|---|
| Simple (young kids) | 15–18 | 2–4 words | slower narrator, more visual gags |
| Standard | 20–25 | 2–4 words | the default; the worked example uses this |
| Teaching | 22–25 | 2–4 words | one fact beat per scene; use more scenes rather than denser ones |

For each beat, multiply the seconds available for narration by 2.5 and round down. Allow time for pauses and any transition that needs silence. Cap the whole 10-second clip at 25 words. Denser narration can rush or cut off.
Hard floor: every beat has a line. Too little narration makes Omni repeat lines or invent filler.

## Beats per scene
- 3 beats: about 3–3.5s each. Best when one beat has a big action.
- 4 beats: about 2–2.5s each. Best for build-ups and lists.
- Never 5 or more beats in 10 seconds.
- A beat with a big physical action (pulling, falling, kneeling crowd) needs at least 3 seconds.

## When to split a scene
Split into two 10-second scenes when any of these is true:
- more major events than can each fit in their own beat, e.g. "pulls the sword", "everyone kneels" and "is crowned" together
- more than 2 named characters acting
- the narration exceeds the beat or clip budget after a rewrite
- a location change plus a big action both have to happen inside one 3-second beat

## Detail levels in practice
- **Simple:** one idea per scene, a repeated catchphrase in the text, and gentle humor.
- **Standard:** a classic story arc with one emotional beat in the climax.
- **Teaching:** the narration carries the facts (who, when, why it mattered). The text phrase is the fact's keyword (a year, a name). Get facts from the user or a web search, and give Omni the exact wording.
