# Wes Anderson Styles — Brainstorm

**Date:** 2026-02-14
**Status:** Draft
**Repo:** `wes-anderson-styles`

---

## What We're Building

A standalone Claude Code skill that applies Wes Anderson film aesthetics to UI projects. The skill provides per-film visual references (color palettes, typography, layout/composition, texture/ornament) and an overarching "Wes Anderson DNA" meta-style that captures the common threads across his filmography.

### Core Capabilities

1. **Per-film aesthetic profiles** — Each film is a selectable, complete design direction with extracted palettes, typography analysis, layout principles, and ornamental patterns.
2. **Weighted blending** — Select a primary film and optional secondary influences with weights (e.g., "Grand Budapest 70% + Moonrise Kingdom 30%"). Primary always wins conflicts.
3. **Per-axis intensity control** — Control color, typography, layout/composition, and texture/ornament independently. Apply full Wes Anderson colors but keep existing typography, for example.
4. **Overarching meta-style** — A "Wes Anderson DNA" profile that captures universal traits (symmetry, centering, deliberate palette, Futura-adjacent type, flat compositions) without being film-specific.
5. **Two-step workflow** — Generates a reviewable style brief first, then applies changes on approval. No surprise code changes.

### Initial Film Scope (Core 4-5)

- The Grand Budapest Hotel
- Moonrise Kingdom
- The Royal Tenenbaums
- The Life Aquatic with Steve Zissou
- Fantastic Mr. Fox

Additional films can be added incrementally following the established profile format.

---

## Why This Approach

**Structured Film Reference Library** — mirrors the proven pattern from the visual-taste skill (per-designer reference profiles with synthesis) but scoped to Wes Anderson films.

### Why not the alternatives:

- **Design Token Compositor** — Tokens capture colors and spacing but can't express composition philosophy ("arrange with symmetry," "center everything deliberately"). Loses the "feel" guidance that makes Wes Anderson's aesthetic recognizable.
- **Lightweight Prompt Layer** — Fast to build but imprecise. No compounding improvement. Quality depends on model knowledge rather than curated references. Doesn't give the per-axis control needed.

### Why standalone (not integrated into visual-taste):

- Keeps visual-taste focused on its existing designer ecosystem
- Wes Anderson is a filmmaker, not a UI designer — different reference structure needed (film-based, not portfolio-based)
- Can be invoked independently on any project without loading the full visual-taste system
- Still composable — both skills can be active in the same session if desired

---

## Key Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Architecture | Standalone skill | Self-contained, avoids bloating visual-taste, can still compose with it |
| Usage model | Per-film + blendable + meta-style | Full flexibility across all three usage patterns |
| Film scope | Core 4-5 iconic films first | Go deep before going wide; validate format before expanding |
| Output format | Style brief first, then apply | Preview before code changes; safer, more controlled |
| Intensity control | Per-axis (color, type, layout, texture) | Maximum flexibility; apply only the dimensions you want |
| Blending model | Weighted priority system | Primary film wins conflicts; secondary adds accents with explicit weights |
| Research approach | Hybrid (automated extraction + manual curation) | Fast baseline via scraping/analysis, then curated for accuracy |

---

## Skill Architecture

### Invocation

```
/wes-anderson — Main skill entry point
```

### Parameters (specified in prompt or via skill questions)

- **Film(s):** Primary film, optional secondary with weight (e.g., "Grand Budapest primary, Life Aquatic 30%")
- **Axes:** Which dimensions to apply — color | typography | layout | texture (default: all)
- **Mode:** `brief` (generate style brief) | `apply` (apply approved brief to codebase) | `audit` (review existing code against selected aesthetic)

### Reference Library Structure

```
~/.claude/skills/wes-anderson-styles/
  SKILL.md                              # Skill definition, routing, workflow
  references/
    meta/
      wes-anderson-dna.md               # Universal Wes Anderson traits
      common-palette.md                 # Shared color tendencies across films
      common-typography.md              # Shared type patterns (Futura, etc.)
      common-composition.md             # Symmetry, centering, flat staging
    films/
      grand-budapest-hotel/
        profile.md                      # Full aesthetic profile
        palette.md                      # Extracted color palette (OKLCH + hex)
        typography.md                   # Typefaces, hierarchy, usage
        composition.md                  # Layout, symmetry, framing patterns
        texture.md                      # Ornament, borders, patterns, materials
        examples/                       # Reference images + annotations
      moonrise-kingdom/
        ...same structure...
      royal-tenenbaums/
        ...same structure...
      life-aquatic/
        ...same structure...
      fantastic-mr-fox/
        ...same structure...
    synthesis/
      color-across-films.md            # Cross-film color analysis
      typography-across-films.md       # Cross-film type analysis
      composition-across-films.md      # Cross-film layout analysis
```

### Workflow

1. **User invokes skill** with film selection, axis controls, and mode
2. **Skill loads** relevant film profile(s) and meta-style
3. **Brief mode:** Generates a style brief showing proposed changes per axis — colors, fonts, layout adjustments, ornamental elements. Explains what changes and why.
4. **User reviews brief** and approves, modifies, or rejects
5. **Apply mode:** Skill reads existing project code (CSS/Tailwind/components), identifies what to change, and applies the approved brief
6. **Audit mode:** Reviews existing code and scores adherence to selected aesthetic, suggests improvements

### Blending Logic

When multiple films are selected with weights:

- **Color:** Weighted color mixing. Primary film's palette is base; secondary film's accent colors blend in at specified weight.
- **Typography:** Primary film's type choices win. Secondary film can contribute to decorative/display type only.
- **Layout:** Primary film's composition rules apply. Secondary film's patterns available as alternatives the user can choose from.
- **Texture:** Additive — ornamental elements from both films are available, weighted by priority.

---

## Research Plan

### Phase 1: Automated Extraction (per film)

- Scrape film stills galleries, movie color palette sites, and design analysis articles
- Extract dominant color palettes from stills using existing palette extraction resources
- Identify documented typeface choices (Wes Anderson's typography is well-documented)
- Collect composition/framing analysis from film criticism and design blogs

### Phase 2: Manual Curation (per film)

- Validate extracted palettes against actual film stills
- Map colors to OKLCH space with proper shade scales
- Document typography hierarchy (titles, body, captions, signage)
- Annotate composition patterns with specific examples
- Identify ornamental/texture patterns unique to each film

### Phase 3: Synthesis

- Write cross-film analysis documents
- Identify the "Wes Anderson DNA" universal traits
- Build blending rules based on how film aesthetics differ
- Create the meta-style profile

---

## Resolved Questions

1. **Font licensing:** Both — reference the original film typefaces with curated free/web-safe alternatives as fallbacks. E.g., "Use Futura if licensed, otherwise use Jost or Nunito Sans." Practical and authentic.

2. **Reference images:** External with links — don't store images in the repo or skill. Reference via URLs to existing film still galleries and design analysis sites. Lightest weight approach; URLs can be updated if sources change.

3. **Audit mode output:** Visual diff brief — side-by-side comparison showing current state vs. suggested Wes Anderson aesthetic. E.g., "Here's your current color palette vs. what Grand Budapest Hotel would look like." Most impactful format for understanding the gap.

---

## Open Questions

None — all questions resolved.
