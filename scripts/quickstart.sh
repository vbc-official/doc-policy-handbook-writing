#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="415"
SKILL_SLUG="doc-policy-handbook-writing"
REPO_URL="https://github.com/vbc-official/doc-policy-handbook-writing.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Policy Topic & Purpose" "What the policy governs (e.g., Remote Work, AI Tools, Expense Reimbursement) and why it exists."
  printf '  - %s: %s\n' "Eligibility & Scope" "Which employee groups, contractors, or regions the policy covers (and any exclusions)."
  printf '  - %s: %s\n' "Rules, Limits & Approvals" "Exact dollar caps, response-time expectations, security rules, and approver roles."
  printf '  - %s: %s\n' "Jurisdiction & Legal Caveats" "Country/state context and disclaimer that local labor law supersedes where applicable."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Complete policy/handbook section with Metadata Header, Purpose, Eligibility, Core Rules, Request Workflow, and Exceptions."
  printf '%s\n' "2. [ ] All caps, SLAs, and approver roles explicitly quantified."
  printf '%s\n' "3. [ ] Plain-English, respectful tone verified."
  printf '%s\n' "4. [ ] Local law precedence and review cadence noted."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
