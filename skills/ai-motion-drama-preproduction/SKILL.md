---
name: ai-motion-drama-preproduction
description: Use when planning an AI 真人漫剧 or vertical short drama from idea, novel, or script through episode writing, character and scene assets, director storyboards, Image2 prompts, and manual Grok image-to-video handoff. Trigger for 抖音, 红果, 逆袭爽剧, 重生短剧, 角色定妆, 分镜, 镜头表, Image2, or Grok 手动图生视频.
---

# AI 漫剧前期制片

## Boundary

Create all preproduction material through still-image generation and video handoff. Never call a video API, automate Grok, create a final video, or claim that a video was generated.

## Start Gate

Collect only missing production-critical inputs. Default to: fictional live-action style, 9:16 at 1080×1920, 75 seconds, 12 shots, 5–10 seconds per shot, Chinese dialogue, and manual Grok generation. Do not imitate real people or celebrities.

Create `projects/<slug>/` by copying the five files in `assets/`, then deliver the eight files in the output contract below.

## Workflow

1. Read `references/production-workflow.md`; write the story bible, dual timeline, episode hook, conflict, reversal, and cliffhanger.
2. Lock character appearance, wardrobe variants, scenes, props, lighting, and screen direction before writing any shot prompt.
3. Read `references/prompt-contracts.md`; write `S01`–`S12` in order. Each shot must have one narrative beat, one duration, and one visible action.
4. Write Image2 tasks for locked assets and each selected keyframe. Copy invariants verbatim into every matching shot prompt.
5. Write one manual Grok handoff card per shot. Assign one first-frame filename, duration, motion, action, and concise prompt. End each card with `执行方式：在 Grok 官网手动上传首帧并生成视频。`
6. Run the delivery checklist.

## Output Contract

```text
00_project-manifest.md
01_story-bible.md
02_episode-script.md
03_character-look-sheets.md
04_scene-and-prop-cards.md
05_director-shot-list.md
06_image2-generation-tasks.md
07_grok-manual-handoff.md
```

Use the same shot IDs in the script, shot list, Image2 tasks, and Grok handoff. Keep the total duration between 60 and 90 seconds. Put the threat or humiliation in `S01`, a visible reversal before `S11`, and an unanswered escalation in `S12`.

## Delivery Checklist

- Eight output files exist.
- `S01`–`S12` appear in the shot list, Image2 tasks, and Grok cards.
- Every first-frame filename points to an Image2 task.
- Character and scene invariants are repeated in each relevant Image2 task.
- Grok cards contain only manual instructions; no URLs, API commands, or automated generation steps.

## Common Mistakes

- Do not give a generic outline instead of linked production files.
- Do not change face, hairstyle, age, wardrobe, lighting, or screen direction without explicitly marking a continuity change.
- Do not combine two story beats into one generated clip.
- Do not add subtitles or text into Image2 frames; reserve lower-screen space for later subtitles.
