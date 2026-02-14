---
name: wes-anderson
description: Apply Wes Anderson film aesthetics to UI projects through a brief-first workflow with film selection, weighted blending, and per-axis control for color, typography, layout/composition, and texture.
argument-hint: [film or mode]
---

# Wes Anderson Styles

Use this skill to generate, apply, or audit a Wes Anderson-inspired interface direction grounded in curated film references.

## Modes

- `brief` (default): generate `.wes-anderson/brief.md`
- `apply`: read approved brief and generate code changes
- `audit`: compare current UI against target aesthetic and produce a diff-style brief

If no mode is specified, run `brief`.

## Supported Inputs

- Films: one primary film, optional secondary film
- Blend weights: explicit percentages or default `70/30` for primary/secondary phrasing
- Axes: `color`, `typography`, `layout`, `texture` (default all)
- Meta-style option: `Wes Anderson DNA`

## Intake Flow

### Step 1: Film Selection

Ask the user:
1. Which direction?
- `Grand Budapest Hotel`
- `Moonrise Kingdom`
- `The Royal Tenenbaums`
- `The Life Aquatic with Steve Zissou`
- `Fantastic Mr. Fox`
- `Wes Anderson DNA` (meta-style)
2. Optional secondary influence?
3. If two films are selected and no numeric split is given, default to `70/30`.

### Step 2: Axis Selection

Ask which axes to apply:
- `all` (default)
- `color`
- `typography`
- `layout`
- `texture`

If partial axes are chosen, add a cross-axis dissonance advisory.

### Step 3: Mode Resolution

- If mode missing, choose `brief`.
- If `.wes-anderson/brief.md` exists, offer:
1. apply existing brief
2. generate a new brief
3. run an audit

## Brief Workflow

1. Load references:
- one film: `references/films/<film>/*`
- two films: both film folders plus relevant synthesis files
- meta-style: `references/meta/*` plus synthesis files
2. Apply blending rules (see Blending Rules section).
3. Produce a structured markdown brief.
4. Write the brief to `.wes-anderson/brief.md` in the project root.
5. Ask user approval before any apply-mode code edits.

### Brief Output Contract

Always emit these sections in order:
1. Header (`Film`, `Axes`, `Generated`)
2. `## Color Palette` with current-to-proposed mapping table
3. `### CSS Custom Properties` block
4. `## Typography` with original + fallback table
5. `## Layout & Composition` checklist
6. `## Texture & Ornament` checklist
7. `## Advisory Notes`

Required advisory rules:
- Warn when color is applied without typography.
- Warn when texture is applied without layout constraints.
- Recommend committing/branching before apply mode.

## Apply Workflow

### Preconditions

- Read `.wes-anderson/brief.md`.
- If file is missing, auto-generate a brief inline, ask approval, then continue.
- Never run git commands automatically.

### Stack Detection

Detect support in this order:

1. Tailwind project if any of these exist:
- `tailwind.config.js`
- `tailwind.config.cjs`
- `tailwind.config.ts`
- `tailwind.config.mjs`

2. CSS custom properties workflow if one or more `.css` files exist.

3. Otherwise: explain V1 limitation and stop gracefully.

### Apply Output

- For Tailwind: provide token updates and theme extension snippets.
- For CSS: provide `:root` custom properties and minimal component usage examples.
- For layout/texture: provide concrete class/style adjustments mapped to brief checklist items.

## Audit Workflow

1. Ask target film (or meta-style) and axes.
2. Inspect project styles/components.
3. Return a structured comparison using the same schema as the brief.
4. Include:
- Current state summary
- Gap table by axis
- Priority-ranked recommendations
5. Offer to convert audit output into an apply-ready brief.

## Blending Rules

V1 supports max 2 films.

### Color

- Primary palette is base.
- Secondary contributes accents/decorative roles.
- If hues overlap, primary saturation and lightness win.

### Typography

- Primary display/body choices always win.
- Secondary can contribute decorative/signage styles only.

### Layout

- Primary composition system is default.
- Secondary patterns are listed as optional alternates.

### Texture

- Additive across both films.
- Weight controls ordering/prominence, not hard exclusion.

## Anti-Patterns

Avoid these failures:

- Symmetry without hierarchy (everything centered and equally loud).
- Pastel dumping (adding pink/yellow without tonal structure).
- Decorative borders on every element.
- Hypermodern UI chrome that clashes with handcrafted references.
- Mixing more than two film identities in V1.

## Reference Loading Map

Use these files directly:

- Meta:
- `references/meta/wes-anderson-dna.md`
- `references/meta/common-palette.md`
- `references/meta/common-typography.md`
- `references/meta/common-composition.md`

- Film profiles:
- `references/films/grand-budapest-hotel/profile.md`
- `references/films/moonrise-kingdom/profile.md`
- `references/films/royal-tenenbaums/profile.md`
- `references/films/life-aquatic/profile.md`
- `references/films/fantastic-mr-fox/profile.md`

- Axis-specific details:
- `references/films/<film>/palette.md`
- `references/films/<film>/typography.md`
- `references/films/<film>/composition.md`
- `references/films/<film>/texture.md`

- Cross-film synthesis:
- `references/synthesis/color-across-films.md`
- `references/synthesis/typography-across-films.md`
- `references/synthesis/composition-across-films.md`
- `references/synthesis/texture-across-films.md`

- V2 placeholders:
- `references/learned-corrections.md`
- `references/recent-generations.md`

## Safety and Scope

- V1 scope is strictly 5 films + meta-style.
- V1 blending scope is max 2 films.
- No automatic git operations.
- Always keep output reviewable before any code application.
