# Wes Anderson Style Skill

A standalone Claude Code skill that applies Wes Anderson film aesthetics to UI projects. Invoked via `/wes-anderson`.

## Project Structure

```
SKILL.md                          # Main skill definition (router + workflow + blending logic)
references/
  meta/                           # Universal "Wes Anderson DNA" traits
    wes-anderson-dna.md
    common-palette.md
    common-typography.md
    common-composition.md
  films/                          # Per-film aesthetic profiles (5 films)
    grand-budapest-hotel/         # profile.md, palette.md, typography.md, composition.md, texture.md
    moonrise-kingdom/
    royal-tenenbaums/
    life-aquatic/
    fantastic-mr-fox/
  synthesis/                      # Cross-film analysis documents
    color-across-films.md
    typography-across-films.md
    composition-across-films.md
    texture-across-films.md
  learned-corrections.md          # V2 placeholder — compounding feedback
  recent-generations.md           # V2 placeholder — generation history
docs/
  brainstorms/                    # Feature brainstorm documents
  plans/                          # Implementation plans
  testing/                        # Test reports
scripts/
  smoke-test.sh                   # Structural/contract validation (54 checks)
```

## Skill Overview

### Modes
- `brief` (default) — generates `.wes-anderson/brief.md` in the target project
- `apply` — reads approved brief and generates Tailwind/CSS code changes
- `audit` — compares existing UI against target aesthetic, produces visual diff brief

### Supported Films (V1)
- The Grand Budapest Hotel
- Moonrise Kingdom
- The Royal Tenenbaums
- The Life Aquatic with Steve Zissou
- Fantastic Mr. Fox
- Wes Anderson DNA (meta-style combining all films)

### Key Features
- **Per-axis control:** color, typography, layout, texture — apply individually or all
- **Weighted blending:** primary film + optional secondary with weights (default 70/30)
- **Two-step workflow:** brief first, apply on approval — no surprise code changes
- **Tech stack detection:** Tailwind (via `tailwind.config.*`) and CSS custom properties (via `.css` files)
- **Audit → Apply bridge:** audit output can be directly approved and applied

## Development Conventions

- All color values use OKLCH color space alongside hex for compatibility
- Font entries always include both the original film typeface and a free web alternative
- Each film profile must have all 5 files: profile.md, palette.md, typography.md, composition.md, texture.md
- Cross-film synthesis docs should be updated when any individual film profile changes
- The brief output contract in SKILL.md defines the exact section order — changes to brief format must update SKILL.md
- V1 scope: max 2 films in a blend, no compounding system, Tailwind + CSS only

## Adding New Films

To add a new film, create a directory under `references/films/<film-slug>/` with:
1. `profile.md` — full aesthetic overview
2. `palette.md` — 6-10 dominant colors in OKLCH + hex with role assignments
3. `typography.md` — actual typefaces used, hierarchy, free web alternatives
4. `composition.md` — symmetry, framing, spacing, grid patterns
5. `texture.md` — ornamental elements, borders, materials, patterns

Then update:
- `SKILL.md` film selection list
- `references/synthesis/*.md` cross-film documents
- `references/meta/*.md` if the new film reveals additional universal traits

## Testing

Run `./scripts/smoke-test.sh` to validate structural completeness and contract compliance. The smoke test checks:
- All required reference files exist
- Film profiles have all 5 required files
- SKILL.md contains required sections
- Brief output contract sections are defined
- Blending rules are documented per axis

## Related Skills

This skill is standalone but composable with:
- `visual-taste` — Kyle's personal design taste system (can both be active in same session)
- `frontend-design` — for generating the actual UI code after applying a Wes Anderson brief
