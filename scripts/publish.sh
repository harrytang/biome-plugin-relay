#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  bash scripts/publish.sh [patch|minor|major|none] [--dry-run]

Examples:
  bash scripts/publish.sh patch
  bash scripts/publish.sh minor --dry-run
  bash scripts/publish.sh none

Behavior:
  1) Runs lint and pack checks
  2) Optionally bumps version (patch/minor/major)
  3) Pushes commit and tags when version was bumped
  4) Publishes package to npm (or dry-runs publish)
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

BUMP="patch"
DRY_RUN="false"

for arg in "$@"; do
  case "$arg" in
    patch|minor|major|none)
      BUMP="$arg"
      ;;
    --dry-run)
      DRY_RUN="true"
      ;;
    *)
      echo "Unknown argument: $arg"
      usage
      exit 1
      ;;
  esac
done

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Working tree is not clean. Commit or stash changes before publishing."
  exit 1
fi

echo "Running lint checks..."
pnpm run lint

echo "Running package checks..."
pnpm run pack:check

if [[ "$BUMP" != "none" ]]; then
  echo "Bumping version: $BUMP"
  pnpm version "$BUMP"

  echo "Pushing commit and tags..."
  git push
  git push --tags
fi

if [[ "$DRY_RUN" == "true" ]]; then
  echo "Dry run publish..."
  pnpm publish --access public --dry-run
  echo "Dry run completed."
  exit 0
fi

echo "Checking npm auth..."
if ! npm whoami >/dev/null 2>&1; then
  echo "Not logged in to npm. Run: npm login"
  exit 1
fi

echo "Publishing package..."
pnpm publish --access public

echo "Publish completed successfully."
