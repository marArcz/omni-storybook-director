---
name: omni-storybook-director
description: Plan and write fail-resistant Google Flow / Gemini Omni prompts for narrated claymation storybook videos (hand-sculpted stop-motion modeling clay and plasticine) with word-by-word on-screen clay text, constant tactile stop-motion movement, and animated clay transitions. Use this skill whenever someone wants a narrated animated story, fable, legend, historical event, kids' bedtime story or short educational explainer in a cozy claymation / stop-motion clay style, wants it made in Google Flow, Gemini Omni or Omni Flash, mentions 40, 60 or 80-second story reels, or asks to turn a story or lesson into scene-by-scene video prompts, even if they don't say "storybook" or name the skill.
---
# Omni Storybook Director

Turn a story, legend, historical event or lesson into a narrated claymation animation built from 10-second Gemini Omni generations in Google Flow. The prompt rules draw on observed failures and aim to reduce retries.

Read these as you go:

  - `references/pacing.md`: length, scene count and word budgets (Step 1)
  - `references/prompt-templates.md`: every prompt template (Steps 2 and 3)
  - `references/failure-log.md`: what broke and why (read before writing any scene prompt)
  - `references/example-sword-in-stone.md`: five complete prompts with timed beats and clip handoffs
  - `scripts/contact_sheet.sh`: turns an uploaded clip into one frame grid for review (Step 5)

## Core principles

1.  **Originality.** A reference video the user shares teaches technique only: pacing, motion density, text behavior. Never copy its story, characters, palette, structure or ending. Retellings must use public-domain sources (old legends, folk tales, historical events) and must avoid any studio's adaptation (character designs, invented sidekicks, songs, specific scenes).
2.  **Plan before prompts.** Present the story and scene plan in plain language and get approval before writing any generation prompt. Users lose credits when prompts arrive before the idea is agreed.
3.  **One scene = one 10-second generation.** Omni generates up to 10 seconds per clip. A new location means a new generation. Use Omni's scene extension only when a shot continues in the same place.
4.  **Everything moves.** The style only works when every frame animates: clay pieces sculpt, squish, pop, and settle in tactile stop-motion, small things drift, the camera never stops, and scenes change through animated clay transitions instead of cuts.
5.  **Omni cannot take audio input.** Neither Flow nor Higgsfield accepts an uploaded audio file for Gemini Omni. Omni generates the narrator voice itself, so narration lives inside the prompt. Don't plan lip sync to an existing track with Omni.

## Workflow

### Step 0: Intake

Collect, asking only for what's missing:

  - **Story or topic**, plus its source (legend, history, original, lesson).
  - **Runtime and format.** Collect the requested runtime (40, 60, 80 seconds or custom), aspect ratio (16:9 or 9:16), and whether the end card counts toward the runtime. Calculate the clip count and any trim in the pacing guide.
  - **Audience and detail level:** Simple (young kids), Standard (general), or Teaching (adds facts, names, dates).
  - **Claymation style:** soft matte plasticine (default), glossy polymer clay, textured earthen clay, or chunky storybook clay. See the claymation style table in `references/prompt-templates.md`.
  - **Palette:** 4–5 named colors. Propose one if the user has none, and keep it distinct from any reference video.
  - **Narrator:** voice description (warmth, accent, pace) and language.
  - **End card:** channel name or call to action, added later in an editor.

For history or teaching content, the user (or a web search) supplies the facts. Never let Omni invent dates, names or numbers.

### Step 1: Story and script (plain language, no prompts)

1.  Pick the scene count from the pacing table. Give every scene one story job (setup, problem, attempt, turn, climax, resolution).
2.  Split every scene into **3–4 beats**. Each beat gets one narrated line and one visual moment.
3.  Cap each beat at 2.5 narrated words per second, using the time available for speech, and each 10-second clip at 25 words.
4.  **Every beat must have a narrated line.** A silent beat makes Omni repeat or invent narration. If a beat feels empty, add a short line or merge it into the neighboring beat.
5.  Each beat gets a **text phrase** of 2–4 words (a key phrase, not the full sentence).
6.  Mark highlight words (one per phrase at most) and their clay color.

Show the scenes, timed beats, narration, text phrases, clip handoffs, and runtime calculation, including any trim and end card. Wait for approval.

### Step 2: Assets (generate before any video)

Use the templates in `references/prompt-templates.md`:

1.  **Style key**: one full-frame claymation world image that defines clay texture, lighting, and palette.
2.  **Characters**: one image per named character on a plain background, generated with the style key attached.
3.  **Locations**: one full-frame image per location, with the style key attached.

Rules that prevent asset failures:

  - Never write "diorama", "tabletop", "miniature set" or "model" for locations. These produce boxes on a desk with sculpting tools, hands, and clay scraps around them. Always write "full-frame, eye-level, fills the frame edge to edge, continues beyond it" plus "no table, no box, no studio edges, no sculpting tools, no hands, no workspace."
  - Design characters away from famous look-alikes. A red robe with white fur and a white beard becomes Santa Claus. State colors and sculpted details, and add exclusions such as "no fur".
  - Give characters that share a scene **different silhouettes and signature features** (hair color, cape or no cape, armor or plain clothes). Similar characters get merged.
  - Check every asset image before moving on. Text inside generated images (signs, posters) usually comes out garbled, so remove it or replace it with symbols.

Save each asset in Flow under a simple name with a hyphen and no spaces (e.g. `Old-King`, `Throne-Hall`).

### Step 3: Scene prompts

Write each scene with the scene template in `references/prompt-templates.md`. Non-negotiable parts:

  - **Header block:** a claymation style line with constant stop-motion rules, characters, locations, scene-wide state rules, the narrator, and the text rule.
  - **Reference tagging:** tag each asset once with @. For characters, give the plain name after the tag, e.g. `@Arthur (Arthur)`. Use plain descriptive names in the beats. Tell the user to pick each @ asset from Flow's popup list so it's really linked, and to attach the references **to the generation itself**.
  - **Locations get descriptive names** in the body ("the churchyard"), never their file names. File names leak onto the screen as text.
  - **Inside each beat:** the visual action, `Narrator says:`, `Text:` and `Sound:`. Never put the narration in a separate audio block at the end; Omni can only time each line to its beat when the line sits inside the beat.
  - **Transitions and format.** State the agreed aspect ratio. Describe the clay transitions between beats and specify matching outgoing and incoming frames for adjacent clips.
  - **State locks** for any object whose state matters: "the sword stays stuck in the stone until X; after that it stays in Y's hand." Say what must never happen.
  - **Character rule** whenever two or more named characters share a scene: list each one's exclusive features and who may touch the key object.
  - **Limits per scene:** at most 4 beats, at most 2 named characters acting plus extras, and one major event per beat. If a scene needs more, split it into two scenes. Overloaded scenes mix characters and skip actions.

Deliver every scene as a complete prompt. When revising, resend the whole prompt, never only the changed lines.

### Step 4: Generate in order

Generate one scene at a time and review it before writing or generating the next one. Fixes learned in scene N go into all later scenes.

### Step 5: Review each clip

For each uploaded clip, run `scripts/contact_sheet.sh <video> [output.png]` (requires FFmpeg). The default output is a PNG beside the clip. Use the grid for visual spot checks and review playback to confirm timing and motion. If FFmpeg is unavailable, use playback or scrub through the clip in an available viewer. Check:

  - Text: right words, right beat, readable, no reference names, no garbled letters.
  - Characters: right look, nobody wearing someone else's clothing, the right character doing the action.
  - Object state: locks respected for the whole clip.
  - Story: every beat's action happened (kneeling, pulling, falling, etc.).
  - Motion: no frozen stretches, tactile stop-motion cadence maintained, and the clay transitions actually happen.
  - Audio: listen for every narration line once, in order, with the intended timing. Ask the user to confirm if audio playback is unavailable.

When something fails, find the cause in `references/failure-log.md`, change the prompt rather than editing the clip, and regenerate. Then carry the fix into all later scenes.

### Step 6: Assembly

Join the clips at their matching handoff frames. Apply planned trims in the visual holds marked in the scene plan. Add the agreed end card and any optional music bed. Export at the chosen aspect ratio and check the final runtime and narration across joins.

## Teaching variant

When the user is making a tutorial about this process, keep the steps visible and in order (intake → plan → assets → scene prompts → review → assembly), and show one failure and its fix from `references/failure-log.md`. Viewers learn most from seeing why a rule exists.
