# Grand Budapest Hotel - Palette

## Core Palette

| Role | Hex | OKLCH | Usage |
|---|---|---|---|
| Background | `#F9E9DA` | `oklch(95% 0.03 78)` | Page base |
| Surface | `#F1D2D8` | `oklch(89% 0.05 20)` | Cards, sections |
| Primary | `#C55C7F` | `oklch(60% 0.14 20)` | CTAs, highlights |
| Secondary | `#A887C2` | `oklch(66% 0.10 320)` | Secondary actions |
| Accent | `#8B2E4C` | `oklch(44% 0.16 14)` | Emphasis text |
| Neutral Ink | `#342B2B` | `oklch(30% 0.02 30)` | Body text |
| Border | `#B89E8A` | `oklch(71% 0.03 73)` | Hairlines |
| Decorative Gold | `#D4B06A` | `oklch(76% 0.09 84)` | Rules, badges |

## Usage Rules

- Keep pink family dominant across backgrounds and large blocks.
- Use purple only for secondary hierarchy, not body copy.
- Reserve claret and gold for emphasis and ornament.

## CSS Token Seed

```css
:root {
  --wa-bg: oklch(95% 0.03 78);
  --wa-surface: oklch(89% 0.05 20);
  --wa-primary: oklch(60% 0.14 20);
  --wa-secondary: oklch(66% 0.10 320);
  --wa-ink: oklch(30% 0.02 30);
  --wa-border: oklch(71% 0.03 73);
}
```

## Sources

- https://en.wikipedia.org/wiki/The_Grand_Budapest_Hotel
- https://www.robertyeoman.com/grand-budapest-hotel
- https://www.vogue.com/article/wes-anderson-the-grand-budapest-hotel-sets
