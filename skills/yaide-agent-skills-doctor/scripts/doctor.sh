#!/bin/sh
# Checks the install of the shared agent skills. See ../SKILL.md.
set -u

REPO="chosenusr/agent-skills"
# A fixed version, so that a new release of the skills CLI never runs unseen.
SKILLS_CLI="skills@1.11.0"
here=$(cd "$(dirname "$0")" && pwd -P)
root=$(cd "$here/../.." && pwd -P)
mode=${1:-check}
failed=0

ok()   { printf 'ok    %s\n' "$1"; }
bad()  { printf 'FAIL  %s\n' "$1"; failed=1; }
skip() { printf 'skip  %s\n' "$1"; }
news() { printf 'new   %s\n' "$1"; }

# Prints the installed commit of every skill from $REPO, one per line.
installed_commits() {
  node -e '
    const lock = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
    for (const skill of Object.values(lock.skills ?? {}))
      if (skill.source === process.argv[2] && skill.commit) console.log(skill.commit);
  ' "$HOME/.agents/.skill-lock.json" "$REPO" 2>/dev/null
}

check_update() {
  # The API answers within the time limit or not at all; a Git lookup can stall for minutes.
  latest=$(curl -fsS -m 10 -H 'Accept: application/vnd.github.sha' \
    "https://api.github.com/repos/$REPO/commits/HEAD" 2>/dev/null)
  case "$latest" in *[!0-9a-f]*) latest= ;; esac
  if [ -z "$latest" ]; then
    skip "update check (GitHub not reachable)"
  elif [ -z "$(installed_commits)" ]; then
    skip "update check (no install record)"
  elif installed_commits | grep -qv "^$latest\$"; then
    news "a newer version of the shared skills is available"
  else
    ok "shared skills are up to date"
  fi
}

# The output stays visible: it carries the security audits from skills.sh.
install() {
  npx -y "$SKILLS_CLI" add "$REPO" -g -a claude-code -a codex -a github-copilot -a kiro-cli -y </dev/null
}

find_vale() {
  if command -v vale >/dev/null 2>&1; then command -v vale
  elif [ -x "$HOME/Library/Application Support/yaide/tools/vale/current/vale" ]; then
    echo "$HOME/Library/Application Support/yaide/tools/vale/current/vale"
  fi
}

check() {
  failed=0

  if command -v node >/dev/null 2>&1 &&
     node -e 'const [a,b]=process.versions.node.split(".").map(Number);process.exit(a>22||(a===22&&b>=20)?0:1)'; then
    ok "Node.js $(node -v)"
  else
    bad "Node.js 22.20 or later is required for the skills CLI"
  fi

  case "$root" in
    "$HOME/.agents/skills") ok "shared skills in $root" ;;
    *) bad "doctor runs from $root, expected $HOME/.agents/skills" ;;
  esac

  for dir in "$root"/*/; do
    name=$(basename "$dir")
    [ -f "$dir/SKILL.md" ] || continue
    for pair in "claude:$HOME/.claude/skills" "kiro-cli:$HOME/.kiro/skills"; do
      exe=${pair%%:*}; folder=${pair#*:}
      if ! command -v "$exe" >/dev/null 2>&1; then
        skip "$name for $exe (not installed)"
      elif [ -f "$folder/$name/SKILL.md" ]; then
        ok "$name for $exe"
      else
        bad "$name is missing in $folder"
      fi
    done
    agy_link="$HOME/.gemini/config/skills/$name"
    if [ -L "$agy_link" ]; then
      bad "$agy_link is a link; Antigravity fails on linked skills"
    fi
  done

  if [ -d "$root/yaide-writing" ]; then
    vale=$(find_vale)
    if [ -z "$vale" ]; then
      bad "Vale is not installed (https://vale.sh/docs/install)"
    else
      styles=$("$vale" ls-dirs | awk -F'|' '/^StylesPath/ { gsub(/^ +| +$/, "", $2); print $2 }')
      if [ -f "$styles/Slop/WordsEN.yml" ]; then
        ok "Vale style Slop in $styles"
      else
        bad "Vale style Slop is missing in $styles"
      fi
    fi
  fi

  check_update
}

fix() {
  echo "Reinstalling the shared set from $REPO ..."
  install || echo "The install failed. Run: npx $SKILLS_CLI add $REPO -g"
  for dir in "$root"/*/; do
    agy_link="$HOME/.gemini/config/skills/$(basename "$dir")"
    [ -L "$agy_link" ] && rm "$agy_link" && echo "Removed $agy_link"
  done
  [ -x "$root/yaide-writing/scripts/setup-vale.sh" ] && "$root/yaide-writing/scripts/setup-vale.sh"
}

case "$mode" in
  check) check ;;
  --fix) check; if [ "$failed" -ne 0 ]; then fix; echo; check; fi ;;
  --update)
    echo "Updating the shared set from $REPO ..."
    install || echo "The update failed. Run: npx $SKILLS_CLI add $REPO -g"
    [ -x "$root/yaide-writing/scripts/setup-vale.sh" ] && "$root/yaide-writing/scripts/setup-vale.sh" >/dev/null
    check ;;
  *) echo "usage: doctor.sh [--fix|--update]" >&2; exit 2 ;;
esac

[ "$failed" -eq 0 ] && echo "All checks passed." || echo "Some checks failed. Run: doctor.sh --fix"
exit "$failed"
