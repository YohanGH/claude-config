#!/usr/bin/env bash
# checks.sh — l'unique batterie qualité de ce dépôt.
#
# Trois appelants, un script, pour que la barrière ne dérive pas selon qui commite :
#
#   .claude/scripts/checks.sh          vous, depuis le terminal
#   .githooks/pre-commit               chaque commit humain
#   phase 06 du pipeline spec          chaque commit de Claude
#
# Usage : checks.sh [--all|--quick] [--quiet]
#   --all     (défaut) format, lint, typecheck, tests
#   --quick   tout sauf les tests
#   --quiet   seulement le résumé et les échecs
#
# Codes de sortie : 0 tout est vert · 1 une vérification a échoué · 2 non configuré
#
# ---------------------------------------------------------------------------
# CONFIGURE — `/spec-init` écrit ces quatre lignes en détectant la stack.
# Corrigez-les à la main pour tout ce qu'il aurait mal deviné. Une commande vide
# est sautée et rapportée comme sautée, jamais comme réussie.
# ---------------------------------------------------------------------------

FORMAT_CMD=""
LINT_CMD=""
TYPECHECK_CMD=""
TEST_CMD=""

# ---------------------------------------------------------------------------

set -u

RUN_TESTS=1
QUIET=0

while [ $# -gt 0 ]; do
  case "$1" in
    --all)     RUN_TESTS=1 ;;
    --quick)   RUN_TESTS=0 ;;
    --quiet)   QUIET=1 ;;
    -h|--help) sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    "")        ;;
    *)         printf 'checks : option inconnue : %s\n' "$1" >&2 ;;
  esac
  shift
done

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT" || exit 2

say() { [ "$QUIET" -eq 1 ] || printf '%s\n' "$*"; }

RUN=0
FAILED=0
SKIPPED=0
SUMMARY=""

# run_step <libellé> <chaîne de commande>
run_step() {
  label="$1"
  cmd="$2"

  if [ -z "$cmd" ]; then
    SKIPPED=$((SKIPPED + 1))
    SUMMARY="${SUMMARY}  skip  ${label}  (aucune commande configurée)
"
    return 0
  fi

  RUN=$((RUN + 1))
  say "── ${label} : ${cmd}"

  if out="$(bash -c "$cmd" 2>&1)"; then
    SUMMARY="${SUMMARY}  pass  ${label}
"
  else
    FAILED=$((FAILED + 1))
    SUMMARY="${SUMMARY}  FAIL  ${label}
"
    printf '%s\n' "$out" | tail -n 40 >&2
  fi
  return 0
}

if [ -z "${FORMAT_CMD}${LINT_CMD}${TYPECHECK_CMD}${TEST_CMD}" ]; then
  printf 'checks : non configuré — lancez /spec-init, ou remplissez le bloc CONFIGURE dans %s\n' "$0" >&2
  printf 'CHECKS_RESULT unconfigured run=0 failed=0 skipped=4\n'
  exit 2
fi

run_step format    "$FORMAT_CMD"
run_step lint      "$LINT_CMD"
run_step typecheck "$TYPECHECK_CMD"
[ "$RUN_TESTS" -eq 1 ] && run_step tests "$TEST_CMD"

say ""
say "── résumé"
printf '%s' "$SUMMARY"

if [ "$FAILED" -gt 0 ]; then
  printf 'CHECKS_RESULT fail run=%s failed=%s skipped=%s\n' "$RUN" "$FAILED" "$SKIPPED"
  exit 1
fi

printf 'CHECKS_RESULT pass run=%s failed=%s skipped=%s\n' "$RUN" "$FAILED" "$SKIPPED"
exit 0
