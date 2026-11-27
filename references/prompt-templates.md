# Prompt templates

Replace everything in [brackets]. Keep the structure; every line exists because leaving it out caused a failure (see failure-log.md).

## Contents
1. Claymation style table (look + transition set)
2. Style key image
3. Character image
4. Location image
5. Scene prompt (10 seconds)

---

## 1. Claymation style table

| Clay Style | Look words | Transition set (pick one per scene change) |
|---|---|---|
| Soft matte plasticine (default) | hand-sculpted matte modeling clay with subtle fingerprint textures, soft rounded edges, gentle stop-motion micro-jitter, warm tactile studio lighting | **Clay wipe:** a rolling wave of modeling clay sweeps across the frame and sculpts into the next scene. **Clay morph:** the foreground elements squish, melt, and reshape into the next scene. **Pinch iris:** the scene pinches inward into a round clay ball and blooms open into the next scene. |
| Glossy polymer clay | smooth satin-gloss polymer clay with crisp sculpted details, vibrant saturated colors, soft specular highlights, playful stop-motion cadence | **Clay pop:** the scene squishes into a glossy clay bead that pops open into the next scene. **Smear wipe:** a streak of colorful clay smears sideways across the screen to reveal the next scene. |
| Textured earthen clay | rustic hand-molded terracotta and stoneware clay with organic tool marks, grainy matte surface, earthy painterly tones, handcrafted stop-motion feel | **Crumble reform:** the scene breaks into soft clay chunks that roll together and mold into the next scene. **Slab slide:** a sculpted clay wall slides across the frame, revealing the next scene behind it. |
| Chunky storybook clay | bold, chunky hand-pinched clay shapes with exaggerated proportions, visible thumbprints, cozy warm lighting, bouncy stop-motion rhythm | **Squish bounce:** the scene squishes flat like a clay pancake and bounces back up as the next scene. **Roll over:** the scene rolls up like a sheet of clay to uncover the next scene. |

Vary transitions between beats as the selected style allows. For adjacent clips, choose a shared edge-to-edge clay frame. End the outgoing clip fully covered and begin the incoming clip on the same color and texture before revealing the next shot.

---

## 2. Style key image
```
A full-frame stop-motion claymation storybook world made entirely of [clay style look words]: [setting, e.g. a medieval kingdom with rolling clay hills, a small sculpted castle, a sun and a sky], in [palette: 4–5 named colors]. Eye-level view from inside the world, the scene fills the entire frame edge to edge. No table, no box, no studio edges, no sculpting tools, no hands, no workspace. Warm, cozy, soft lighting, [aspect ratio: 16:9 or 9:16]. No text, no people.
```

---

## 3. Character image
Attach the style key.
```
A [clay style] claymation character in the attached style: [Name], [age and role], [face and hair], [build], [clothing with exact colors and sculpted clay details], [signature item]. Subtle fingerprint textures, expressive rounded clay features. [Exclusions, e.g. no fur, no cape, no armor]. Front view, full body, standing on a plain cream background. No text.
```
Checklist:
- Does the outfit resemble a famous character (Santa, a Disney design, a mascot)? Change the colors and shapes.
- Do two characters who will share a scene have different hair colors, silhouettes and signature items?

---

## 4. Location image
Attach the style key.
```
In the attached [clay style] claymation style, a full-frame [interior/exterior] of [place] seen from eye level, as if standing inside it. [Key objects with colors and positions, all sculpted from clay]. The scene fills the entire frame edge to edge and continues beyond it. No table, no box, no studio edges, no sculpting tools, no hands, no open sides, no workspace. [aspect ratio: 16:9 or 9:16]. No text, no people.
```
Never write: diorama, tabletop, miniature, model set, shadow box.

---

## 5. Scene prompt (10 seconds)

```
10-second [aspect ratio] [clay style] stop-motion animation matching @[Style-Key]. Tactile hand-sculpted clay worlds with expressive rounded clay characters, subtle fingerprint textures, and natural stop-motion cadence. Constant motion in every frame: clay pieces squish, pop, sculpt, bounce and settle, [2–3 ambient motions: clay clouds drift, flags ripple, sparkles twinkle], a slow camera drift never stops. Nothing stays still longer than 1.5 seconds. Use the specified animated clay transitions.
Characters: @[Name] ([Name]), [full text description]. [Repeat for each named character.] [Extras, e.g. a crowd of small clay villagers in plain cream and brown sculpted clothes.]
Character rule: [only when 2+ named characters]: [Name A] never [B's features] and always has [A's signature]. [Name B] is the only character with [B's signature features]. Only [Name] ever touches the [key object].
Location: [descriptive name, e.g. the churchyard], shown in @[Location-File]: [short description].
Rule for the whole scene: [object state lock, e.g. the sword stays stuck in the stone until Arthur pulls it out in Beat 2; after that it stays in Arthur's hand and the stone stays empty].
Narrator: [voice description]. The narrator speaks only the lines below, each exactly once, in order. No other speech. [Music bed, e.g. Soft lute music plays throughout.]
Clip handoff: [opening frame if matching a preceding clip] and [closing frame if matching a following clip]. [Include any planned trimmable visual hold.]
Text rule: in every beat, the short phrase written after "Text:" appears as large cream sculpted clay letters that pop and build word by word at the top of the frame, clearly readable. Never show reference names, file names or any other words.

Beat 1 (0–[t]s): [shot size]. [Visual action with named characters; how the scene builds or moves.]
Narrator says: "[line]"
Text: "[2–4 words]" [optional: with "[word]" in [color] clay.]
Sound: [effects for this beat].

Transition, [name]: [one-line description].

Beat 2 ([t]–[t]s): ...
(3–4 beats total, ending at 10s)
```

### Opening a scene with a build-in
For the first beat of the film, or any new location, start on an empty background and assemble the scene:
```
plain [color] clay background [match the incoming handoff frame when applicable]. [Location] sculpts and builds itself piece by piece: [layer 1] rolls up, [objects] pop up and squish into place one by one, [main object] drops in and bounces into place.
```

A build-in is part of the opening narrated beat. Reserve any narration-free trim time for a continuation of an existing visual.
