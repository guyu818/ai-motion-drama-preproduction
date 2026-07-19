# AI Motion Drama Preproduction Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publish a reusable Codex Skill for AI 真人漫剧前期制片 through Image2 and manual Grok handoff, without video generation.

**Architecture:** A concise `SKILL.md` drives the preproduction gates. References define production and prompt contracts; Markdown templates make outputs repeatable. A PowerShell validator checks the sample pilot.

**Tech Stack:** Markdown, YAML, PowerShell, Git, GitHub CLI.

---

### Task 1: Create public repository and branch

**Files:**
- Create: `.gitignore`
- Create: GitHub repository `guyu818/ai-motion-drama-preproduction`

- [ ] **Step 1: Create the repository without starter files**

Run:
```powershell
gh repo create guyu818/ai-motion-drama-preproduction --public --description "Codex Skill for AI motion-drama preproduction: scripts, storyboards, Image2 prompts, and manual Grok handoff." --disable-wiki --disable-issues
```

Expected: a repository URL ending in `guyu818/ai-motion-drama-preproduction`.

- [ ] **Step 2: Initialize and branch**

Run:
```powershell
git init -b main
git remote add origin https://github.com/guyu818/ai-motion-drama-preproduction.git
git checkout -b agent/ai-motion-drama-preproduction
```

Expected: branch `agent/ai-motion-drama-preproduction` and an `origin` remote.

### Task 2: Create the failing acceptance scenario

**Files:**
- Create: `tests/validate-pilot-output.ps1`
- Create: `tests/baseline-without-skill.md`

- [ ] **Step 1: Write the validator before the Skill**

The validator accepts `-ProjectRoot`, requires the eight named delivery files, all `S01`–`S12` IDs in the shot list, Image2 tasks, and Grok cards; it exits nonzero on a missing requirement.

- [ ] **Step 2: Record the baseline**

Write the prompt `为抖音做一集外卖员重生逆袭真人漫剧，交给我生图和 Grok 视频素材。` and record the expected generic-outline failure: no stable shot IDs or manual-Grok boundary.

- [ ] **Step 3: Run the failing validator**

Run:
```powershell
pwsh -File tests/validate-pilot-output.ps1 -ProjectRoot projects/deliveryman-rebirth-pilot
```

Expected: nonzero exit naming a missing delivery file.

### Task 3: Create and validate the Skill

**Files:**
- Create: `skills/ai-motion-drama-preproduction/SKILL.md`
- Create: `skills/ai-motion-drama-preproduction/agents/openai.yaml`
- Create: `skills/ai-motion-drama-preproduction/references/production-workflow.md`
- Create: `skills/ai-motion-drama-preproduction/references/prompt-contracts.md`
- Create: `skills/ai-motion-drama-preproduction/assets/*-template.md`

- [ ] **Step 1: Initialize**

Run:
```powershell
python C:\Users\guyu_\.codex\skills\.system\skill-creator\scripts\init_skill.py ai-motion-drama-preproduction --path D:\codeLab\codex-drama\skills --resources references,assets --interface display_name="AI 漫剧前期制片" --interface short_description="剧本、分镜、Image2 与 Grok 手动交接" --interface default_prompt="Use $ai-motion-drama-preproduction to plan a 75-second 9:16 AI motion-drama pilot."
```

- [ ] **Step 2: Implement**

Write 9:16 pacing, hook/reversal/cliffhanger, continuity locks, Image2 prompt contracts, stable shot IDs, and a hard stop before any Grok/API video call. Add templates for the manifest, script, shot list, Image2 tasks, and Grok handoff cards.

- [ ] **Step 3: Validate the package**

Run:
```powershell
python C:\Users\guyu_\.codex\skills\.system\skill-creator\scripts\quick_validate.py D:\codeLab\codex-drama\skills\ai-motion-drama-preproduction
```

Expected: no structure or frontmatter errors.

### Task 4: Generate and verify the 75-second pilot

**Files:**
- Create: `projects/deliveryman-rebirth-pilot/00_project-manifest.md`
- Create: `projects/deliveryman-rebirth-pilot/01_story-bible.md`
- Create: `projects/deliveryman-rebirth-pilot/02_episode-script.md`
- Create: `projects/deliveryman-rebirth-pilot/03_character-look-sheets.md`
- Create: `projects/deliveryman-rebirth-pilot/04_scene-and-prop-cards.md`
- Create: `projects/deliveryman-rebirth-pilot/05_director-shot-list.md`
- Create: `projects/deliveryman-rebirth-pilot/06_image2-generation-tasks.md`
- Create: `projects/deliveryman-rebirth-pilot/07_grok-manual-handoff.md`

- [ ] **Step 1: Generate the pilot**

Use the agreed premise: delivery worker Lu Chuan relives the day he is fired, avoids a framing attempt, wins a key project, and ends with his former manager seeing the reversal.

- [ ] **Step 2: Run the validator**

Run:
```powershell
pwsh -File tests/validate-pilot-output.ps1 -ProjectRoot projects/deliveryman-rebirth-pilot
```

Expected: exit code 0 and `Pilot output is valid.`

### Task 5: Publish

- [ ] **Step 1: Commit verified files**

Run:
```powershell
git add .gitignore docs skills tests projects
git commit -m "feat: add AI motion drama preproduction skill"
```

- [ ] **Step 2: Push and open a draft PR**

Run:
```powershell
git push -u origin agent/ai-motion-drama-preproduction
gh pr create --draft --base main --head agent/ai-motion-drama-preproduction --title "Add AI motion drama preproduction skill" --body "Adds the reusable preproduction skill and a validated 75-second pilot. Video generation remains manual."
```

Expected: a draft PR URL targeting `main`.

