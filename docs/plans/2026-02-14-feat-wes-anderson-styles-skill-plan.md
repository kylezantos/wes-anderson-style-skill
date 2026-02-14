---
title: "Wes Anderson Styles Skill"
type: feat
status: active
date: 2026-02-14
brainstorm: docs/brainstorms/2026-02-14-wes-anderson-styles-brainstorm.md
---

# Wes Anderson Styles — Claude Code Skill

## Overview

Build a standalone Claude Code skill (`/wes-anderson`) that applies Wes Anderson film aesthetics to UI projects. The skill provides per-film visual references across 4 axes (color, typography, layout/composition, texture/ornament), weighted multi-film blending, and a two-step brief-then-apply workflow. Initial scope covers 5 core films with an overarching "Wes Anderson DNA" meta-style.

## Problem Statement

There's no structured, repeatable way to apply specific Wes Anderson film aesthetics to UI projects. The visual language of each film (Grand Budapest Hotel's pinks and purples, Moonrise Kingdom's earth tones, etc.) is well-documented in film criticism but not codified in a format that can drive UI design decisions. A skill solves this by encoding film-specific design knowledge into a structured reference library with controlled application workflows.

## Proposed Solution

A skill at `~/.claude/skills/wes-anderson-styles/` following the visual-taste reference library pattern but adapted for film-based aesthetic sources. Three modes (brief, apply, audit), per-axis control, and weighted film blending.

## Technical Approach

### Architecture

```
~/.claude/skills/wes-anderson-styles/
  SKILL.md                              # Router + workflow + blending logic
  references/
    meta/
      wes-anderson-dna.md               # Universal traits across all films
      common-palette.md                 # Shared color tendencies
      common-typography.md              # Shared type patterns (Futura, etc.)
      common-composition.md             # Symmetry, centering, flat staging
    films/
      grand-budapest-hotel/
        profile.md                      # Full aesthetic overview
        palette.md                      # Color palette (OKLCH + hex)
        typography.md                   # Typefaces, hierarchy, usage
        composition.md                  # Layout, symmetry, framing
        texture.md                      # Ornament, borders, patterns
      moonrise-kingdom/                 # Same structure per film
      royal-tenenbaums/
      life-aquatic/
      fantastic-mr-fox/
    synthesis/
      color-across-films.md
      typography-across-films.md
      composition-across-films.md
      texture-across-films.md
```

### Key Design Decisions (from SpecFlow)

| Gap | Resolution |
|-----|------------|
| Brief persistence | Write to `.wes-anderson/brief.md` in project root. Apply mode reads from this file. |
| No film specified | Present interactive selection menu listing available films + meta-style option |
| No mode specified | Default to `brief` |
| Apply without prior brief | Auto-generate brief inline, ask for approval, then proceed to apply |
| Default blend weights | 70/30 when user says "primary/secondary" without percentages |
| Max films in blend | V1: 2 films (primary + secondary). 3+ is a documented future enhancement |
| Tech stack support | V1: Tailwind (detect via `tailwind.config.*`) + CSS custom properties (detect via `.css` files). Error gracefully for others |
| Audit → Apply bridge | Audit output is structured identically to a brief and can be approved for application |
| Cross-axis warnings | Include advisory note when partial axes create aesthetic dissonance |
| Compounding system | Defer to V2. Create placeholder files (`learned-corrections.md`, `recent-generations.md`) but don't implement feedback loops yet |
| Git safety on apply | No automated git operations. Brief output recommends committing/branching before applying |

### Brief Output Format

The style brief is a structured markdown document written to `.wes-anderson/brief.md`:

```markdown
# Wes Anderson Style Brief
**Film:** Grand Budapest Hotel (primary) + Moonrise Kingdom (30%)
**Axes:** color, typography, layout, texture
**Generated:** 2026-02-14

## Color Palette
**Current → Proposed**
| Role | Current | Proposed | OKLCH | Source Film |
|------|---------|----------|-------|-------------|
| Background | #FFFFFF | #FAF0E6 | oklch(96% 0.01 80) | Grand Budapest |
| Primary | #3B82F6 | #C4627A | oklch(60% 0.12 10) | Grand Budapest |
| Accent | #10B981 | #7BA7BC | oklch(70% 0.06 220) | Moonrise Kingdom |
...

### CSS Custom Properties
```css
:root {
  --color-bg: oklch(96% 0.01 80);
  --color-primary: oklch(60% 0.12 10);
  ...
}
```

## Typography
**Current → Proposed**
| Role | Current | Proposed | Fallback (free) | Source Film |
|------|---------|----------|-----------------|-------------|
| Display | Inter | Futura PT | Jost | Grand Budapest |
| Body | System UI | Archer | Lora | Grand Budapest |
...

## Layout & Composition
- [ ] Center-align hero sections (Wes Anderson symmetry)
- [ ] Add equal padding gutters (min 48px)
- [ ] Shift grid to centered single-column for key content blocks
...

## Texture & Ornament
- [ ] Add thin decorative borders (1px solid, muted palette accent)
- [ ] Use rounded corners (4-8px) on cards
- [ ] Add subtle paper/linen background texture via CSS
...

## Advisory Notes
- Applying colors without typography may create dissonance — Grand Budapest's palette is designed around geometric sans-serif type
```

### Invocation and Parameter Parsing

The skill uses interactive questions (AskUserQuestion pattern) rather than structured CLI parameters:

**Step 1 — Film Selection:**
- Present available films as options
- Allow "Wes Anderson DNA (meta-style)" as an option
- If user selects two films, ask for weight or default to 70/30

**Step 2 — Axis Selection:**
- Default: all axes
- Options: color, typography, layout, texture (multi-select)

**Step 3 — Mode:**
- Default: brief
- If an existing `.wes-anderson/brief.md` is detected, ask whether to use existing brief (apply), generate new brief, or audit

### Blending Logic

```
Per-Axis Blending Rules:

COLOR:
  - Primary film palette = base
  - Secondary film accent colors blend at specified weight
  - When both use similar hue families, primary's saturation/lightness wins
  - Secondary contributes to accent and decorative color roles only

TYPOGRAPHY:
  - Primary film's type choices always win for display + body
  - Secondary film can contribute to decorative/signage type only
  - Free fallback fonts listed alongside originals

LAYOUT:
  - Primary film's composition rules apply (symmetry, centering, grid)
  - Secondary film's patterns listed as "alternatives" in the brief
  - User picks from alternatives during review

TEXTURE:
  - Additive — ornamental elements from both films are available
  - Primary film's elements listed first
  - Weight determines prominence ranking, not exclusion
```

## Implementation Phases

### Phase 1: Film Research & Extraction

Research and extract aesthetic profiles for the 5 core films using a hybrid approach (automated extraction + manual curation).

**Per film, extract:**
- Color palette (6-10 dominant colors per film, mapped to OKLCH)
- Typography (actual typefaces used, hierarchy, web-safe alternatives)
- Composition patterns (symmetry, centering, framing, aspect ratios)
- Texture/ornament patterns (borders, materials, decorative elements)

**Research sources:**
- Film color palette databases and analysis sites
- Typography identification resources and Wes Anderson typography articles
- Film criticism and cinematography analysis for composition
- Set design and production design interviews for texture/ornament

**Deliverables:**
- `references/films/[film]/palette.md` — 5 files
- `references/films/[film]/typography.md` — 5 files
- `references/films/[film]/composition.md` — 5 files
- `references/films/[film]/texture.md` — 5 files
- `references/films/[film]/profile.md` — 5 files (overview combining all axes)

### Phase 2: Meta-Style & Synthesis

Analyze across all 5 film profiles to identify the universal "Wes Anderson DNA" and write cross-film synthesis documents.

**Deliverables:**
- `references/meta/wes-anderson-dna.md` — Universal traits
- `references/meta/common-palette.md` — Shared color tendencies
- `references/meta/common-typography.md` — Shared type patterns
- `references/meta/common-composition.md` — Shared composition rules
- `references/synthesis/color-across-films.md` — How colors differ per film
- `references/synthesis/typography-across-films.md`
- `references/synthesis/composition-across-films.md`
- `references/synthesis/texture-across-films.md`

### Phase 3: SKILL.md & Workflow

Build the main skill file with routing, blending, and workflow logic.

**SKILL.md sections:**
1. YAML frontmatter (name, version, description with trigger keywords)
2. Intake flow (film selection → axis selection → mode)
3. Brief generation workflow (load profiles → apply blending → generate brief → write to file)
4. Apply workflow (read brief → detect project tech stack → generate code changes)
5. Audit workflow (read project code → compare against aesthetic → generate visual diff brief)
6. Blending rules (per-axis logic with examples)
7. Anti-patterns section (what bad Wes Anderson pastiche looks like)
8. Reference loading instructions (which files to read per film/axis)

**Additional files:**
- `references/learned-corrections.md` — Placeholder for V2 compounding
- `references/recent-generations.md` — Placeholder for V2 compounding

### Phase 4: Validation & Testing

Test the skill end-to-end on a sample project.

**Test cases:**
1. Single film, all axes, brief mode → verify brief quality and format
2. Single film, single axis (color only) → verify per-axis control and advisory notes
3. Two films blended, all axes → verify blending logic and weight application
4. Meta-style (no specific film) → verify DNA profile produces useful output
5. Apply mode on a Tailwind project → verify code generation
6. Apply mode on vanilla CSS project → verify CSS custom properties output
7. Audit mode → verify visual diff brief format
8. No arguments → verify interactive selection flow
9. Apply without prior brief → verify auto-brief fallback

## Acceptance Criteria

### Functional Requirements

- [x] Skill invocable via `/wes-anderson` in any project
- [x] 5 film profiles complete with all 4 axes (palette, typography, composition, texture)
- [x] Meta-style "Wes Anderson DNA" profile synthesized from all 5 films
- [x] Brief mode generates a structured style brief written to `.wes-anderson/brief.md`
- [x] Apply mode reads approved brief and generates code for Tailwind and/or CSS custom properties
- [x] Audit mode produces visual diff brief comparing current code to selected aesthetic
- [x] Weighted blending works for 2 films with per-axis blending rules
- [x] Per-axis control allows selective application of color, typography, layout, and/or texture
- [x] Interactive selection flow when no film/mode specified
- [x] Font entries include both original typeface and free web alternative
- [x] Advisory notes warn about cross-axis dissonance on partial application

### Quality Gates

- [x] Each film profile validated against at least 3 reference sources
- [x] Color palettes verified against actual film stills (not just secondary sources)
- [x] Typography verified against documented production design sources
- [x] Brief output format is consistent and machine-readable for apply mode
- [x] SKILL.md follows established skill patterns (frontmatter, progressive disclosure, routing)

## Dependencies & Prerequisites

- Access to film color palette resources and typography databases for research
- Firecrawl MCP available for automated web scraping during research phase
- Familiarity with OKLCH color space for palette extraction

## Risk Analysis & Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Color palette accuracy | High — wrong colors undermine the whole skill | Validate against multiple sources; manual curation pass |
| Apply mode breaking builds | High — destructive code changes | Two-step workflow; recommend git branch; V1 limited to Tailwind + CSS |
| Reference URL rot | Medium — external image links go stale | Multiple sources per reference; periodic maintenance |
| Scope creep (more films, more features) | Medium — delays V1 | Strict 5-film scope; defer compounding/3+ blending to V2 |

## Future Considerations (V2+)

- Compounding system (learned-corrections + recent-generations feedback loops)
- 3+ film blending
- Sub-axis control (e.g., accent colors only, display type only)
- Additional films (Asteroid City, The French Dispatch, Isle of Dogs, etc.)
- Integration/composability protocol with visual-taste skill
- Component-level application (apply to a specific component, not the whole project)
- Additional tech stack support (CSS-in-JS, Sass/SCSS, CSS Modules)

## References & Research

### Internal References
- Visual-taste skill (architecture model): `~/.claude/skills/visual-taste/SKILL.md`
- Visual-taste designer reference pattern: `~/.claude/skills/visual-taste/references/designers/`
- Visual-taste synthesis format: `~/.claude/skills/visual-taste/references/synthesis/`
- Design-motion-principles workflow pattern: `~/.claude/skills/design-motion-principles/SKILL.md`
- Skill creation guide: `~/.claude/plugins/marketplaces/every-marketplace/plugins/compound-engineering/skills/create-agent-skills/SKILL.md`

### Brainstorm
- `docs/brainstorms/2026-02-14-wes-anderson-styles-brainstorm.md`
