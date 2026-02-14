#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

pass_count=0
fail_count=0

pass() {
  echo "PASS: $1"
  pass_count=$((pass_count + 1))
}

fail() {
  echo "FAIL: $1"
  fail_count=$((fail_count + 1))
}

expect_file() {
  local f="$1"
  local label="$2"
  if [[ -f "$f" ]]; then
    pass "$label"
  else
    fail "$label (missing: $f)"
  fi
}

expect_pattern() {
  local pattern="$1"
  local file="$2"
  local label="$3"
  if rg -q --fixed-strings -- "$pattern" "$file"; then
    pass "$label"
  else
    fail "$label (pattern not found: $pattern in $file)"
  fi
}

# Case 1: skill entrypoint exists and uses /wes-anderson name
expect_file "SKILL.md" "SKILL.md exists"
expect_pattern "name: wes-anderson" "SKILL.md" "Skill name supports /wes-anderson"

# Case 2: core modes available
expect_pattern '- `brief` (default): generate `.wes-anderson/brief.md`' "SKILL.md" "Brief mode contract"
expect_pattern '- `apply`: read approved brief and generate code changes' "SKILL.md" "Apply mode contract"
expect_pattern '- `audit`: compare current UI against target aesthetic and produce a diff-style brief' "SKILL.md" "Audit mode contract"

# Case 3: no-mode default behavior
expect_pattern 'If no mode is specified, run `brief`.' "SKILL.md" "No-argument defaults to brief"

# Case 4: blend rules and limits
expect_pattern 'default `70/30`' "SKILL.md" "Default blend weight 70/30"
expect_pattern "V1 supports max 2 films." "SKILL.md" "Two-film blend limit"

# Case 5/6: apply stack support
expect_pattern "Tailwind project" "SKILL.md" "Tailwind apply support"
expect_pattern "CSS custom properties workflow" "SKILL.md" "CSS custom property apply support"

# Case 7: apply fallback when brief missing
expect_pattern "If file is missing, auto-generate a brief inline" "SKILL.md" "Apply fallback behavior"

# Case 8: interactive film and axis selection
expect_pattern "### Step 1: Film Selection" "SKILL.md" "Interactive film selection"
expect_pattern "### Step 2: Axis Selection" "SKILL.md" "Interactive axis selection"

# Case 9: advisory note requirement for partial axes
expect_pattern "If partial axes are chosen, add a cross-axis dissonance advisory." "SKILL.md" "Partial-axis dissonance warning"

# Reference corpus completeness
films=(
  "grand-budapest-hotel"
  "moonrise-kingdom"
  "royal-tenenbaums"
  "life-aquatic"
  "fantastic-mr-fox"
)
axes=("profile" "palette" "typography" "composition" "texture")

for film in "${films[@]}"; do
  for axis in "${axes[@]}"; do
    expect_file "references/films/${film}/${axis}.md" "${film} ${axis} reference"
  done

done

# Each film profile has at least 3 sources
for film in "${films[@]}"; do
  profile="references/films/${film}/profile.md"
  src_count=$(rg -c "^- https?://" "$profile" || true)
  if [[ "${src_count:-0}" -ge 3 ]]; then
    pass "${film} profile has 3+ sources"
  else
    fail "${film} profile has 3+ sources (found ${src_count:-0})"
  fi

done

# Meta + synthesis + placeholders
expect_file "references/meta/wes-anderson-dna.md" "Meta DNA reference"
expect_file "references/meta/common-palette.md" "Meta common palette"
expect_file "references/meta/common-typography.md" "Meta common typography"
expect_file "references/meta/common-composition.md" "Meta common composition"
expect_file "references/synthesis/color-across-films.md" "Synthesis color"
expect_file "references/synthesis/typography-across-films.md" "Synthesis typography"
expect_file "references/synthesis/composition-across-films.md" "Synthesis composition"
expect_file "references/synthesis/texture-across-films.md" "Synthesis texture"
expect_file "references/learned-corrections.md" "V2 learned-corrections placeholder"
expect_file "references/recent-generations.md" "V2 recent-generations placeholder"

echo
echo "Summary: ${pass_count} passed, ${fail_count} failed"
if [[ "$fail_count" -gt 0 ]]; then
  exit 1
fi
