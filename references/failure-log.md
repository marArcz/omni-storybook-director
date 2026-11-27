# Failure log

Each entry is a real failure from production, its cause and the prompt rule that fixed it. Read this before writing scene prompts, and use it to diagnose bad clips.

| # | What went wrong | Cause | Rule that fixed it |
|---|---|---|---|
| 1 | Omni invented its own rooms and characters; nothing matched the saved assets | References were uploaded to the project but not attached to the generation | Attach every reference to the generation itself, and pick it from the @ list |
| 2 | Locations came out as little boxes on a desk with scissors and thread | The word "diorama on a tabletop" in the style prompt | Full-frame, eye-level, edge to edge; no table, box or workspace; never say diorama |
| 3 | The old king looked like Santa Claus | Red robe + white fur + white beard, with no reference attached | Choose colors away from famous looks; add exclusions ("no fur") |
| 4 | Narration was off from the visuals | All narration in one audio block at the end of the prompt | Put `Narrator says:` inside each beat |
| 5 | On-screen text dropped words ("a throne…" without "The land had") | Long full-sentence text in one beat | Text is a 2–4-word key phrase; the narrator says the full line |
| 6 | The screen showed "The Churchyard-Stone" instead of the story text | Location file names in the prompt body leaked into the text | Descriptive names in the body ("the churchyard"); a text rule forbids reference and file names |
| 7 | The knight held a loose sword while the stone was empty | No state lock on the key object | "The sword stays stuck in the stone for the entire shot and never comes out"; state the end result ("they fall empty-handed") |
| 8 | Arthur wore Sir-Kay's cape; the wrong character pulled the sword | Two similar felt dolls plus too many events in 10s | Character rule with exclusive features; only the named character touches the object; split overloaded scenes |
| 9 | The narrator said "in front of everyone" twice | Beat 1 had no narration, so Omni filled the silence | Every beat has a line; "each line exactly once, in order. No other speech." |
| 10 | No text appeared at all | Text described as "small" letters | "Large cream sculpted clay letters … clearly readable" |
| 11 | A kneeling crowd and a crowning were skipped | Too many big actions in one 10-second scene | At most one major event per beat; split into two scenes |
| 12 | Clips felt static, unlike the reference style | Calm 2-shot scenes with one caption | 3–4 beats per scene, constant ambient motion, animated transitions, build-in openers |
| 13 | A new scene tried to "continue" a different location | Scene extension used across a location change | New location = new generation; extend only within the same place |
| 14 | The upload was rejected: "can't use audio input for video generation" | Omni doesn't accept audio references (Flow or Higgsfield) | Never plan lip sync to an existing song or voice track with Omni |

## Diagnosing a bad clip
1. Wrong look or place → check #1, #2, #3.
2. Wrong text → #5, #6, #10.
3. Wrong or duplicated voice → #4, #9.
4. Wrong object state or wrong actor → #7, #8.
5. Missing actions → #11.
6. Feels static → #12.
Fix the prompt, regenerate, and carry the fix into all later scenes.
