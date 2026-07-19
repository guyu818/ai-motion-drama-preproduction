# AI Motion Drama Preproduction Design

## Goal

Create a Codex Skill for AI 真人漫剧前期制片：把一个故事想法推进到可直接用于 Image2 生图与 Grok 官网手动图生视频的镜头交接包。Skill 不调用视频 API，不生成或剪辑视频。

## Target Project

First validation project: a 75-second, 9:16 vertical rebirth-and-revenge pilot. The fictional male lead was an underpaid delivery worker who becomes a junior employee, returns to the day he is fired, avoids being framed, and uses prior-life knowledge to win a key project.

## Workflow Boundary

1. Create a story bible, character logic, prior-life/current-life timeline, and episode hook.
2. Write a single 60–90 second episode with conflict, reversal, and cliffhanger.
3. Produce a 9:16 director shot list with 10–14 shots. Each shot has duration, narrative purpose, framing, camera movement, action, dialogue or narration, and continuity notes.
4. Create character look sheets, costume variants, scene and prop cards, then generate Image2-ready prompts for all assets and shot keyframes.
5. Create Grok handoff cards: selected first-frame asset, video duration, motion instruction, action, and a concise Grok prompt.

The workflow stops after the handoff cards. The human creator uploads the selected first frame to Grok Imagine and manually generates each video shot.

## Default Production Rules

- Format: 9:16, 1080×1920; use vertical composition and reserve lower-screen subtitle space.
- Style: fictional, cinematic live-action drama. Do not imitate a real person, celebrity, or protected character.
- Pilot length: 75 seconds; target 12 shots; each shot defaults to 5–10 seconds.
- Continuity: lock a character's face, age range, hairstyle, wardrobe variant, props, lighting logic, and screen direction before making per-shot prompts.
- Rhythm: establish the humiliation or threat within the first 3 seconds; include one visible reversal and a final unanswered escalation.
- Avoid: multi-beat shots, vague camera direction, accidental changes to a locked character, text baked into generated frames, and any automated Grok/API video action.

## Skill Structure

```text
skills/ai-motion-drama-preproduction/
├─ SKILL.md
├─ agents/openai.yaml
├─ references/
│  ├─ production-workflow.md
│  └─ prompt-contracts.md
└─ assets/
   ├─ project-manifest-template.md
   ├─ episode-script-template.md
   ├─ shot-list-template.md
   ├─ image2-task-template.md
   └─ grok-handoff-template.md
```

`SKILL.md` contains the triggers, gates, workflow, and delivery checklist. References hold detailed rules and schemas. Assets are copied into each generated drama project.

## Output Contract

For a project `<slug>`, create:

```text
projects/<slug>/
├─ 00_project-manifest.md
├─ 01_story-bible.md
├─ 02_episode-script.md
├─ 03_character-look-sheets.md
├─ 04_scene-and-prop-cards.md
├─ 05_director-shot-list.md
├─ 06_image2-generation-tasks.md
└─ 07_grok-manual-handoff.md
```

Every shot ID is stable (`S01`–`S12`) and is repeated in the script, shot list, Image2 tasks, and Grok handoff. Every image task identifies whether it is a character lock, scene asset, prop asset, or video first frame. Every Grok card identifies exactly one first-frame filename.

## Validation

Create a scenario test before writing the Skill. The baseline prompt is intentionally underspecified: “为抖音做一集外卖员重生逆袭真人漫剧，交给我生图和 Grok 视频素材。” The expected failure is a generic outline or an unsafe all-in-one video workflow without linked output files.

The completed Skill passes when, for the same prompt, it asks only for missing production-critical inputs or uses stated defaults; produces all eight project files; creates a 9:16 60–90 second episode with 10–14 shot IDs; supplies Image2 prompts and first-frame assignments; and ends without calling Grok or a video API.

## Out of Scope

- Grok/xAI API credentials, calls, polling, billing, retries, or downloads.
- Video rendering, subtitle burning, TTS, editing, or final export.
- Platform upload or content-rights review beyond reminding the creator to follow platform rules.
