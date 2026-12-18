#!/usr/bin/env python3
"""Python runner and input validator for doc-policy-handbook-writing."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "415",
  "slug": "doc-policy-handbook-writing",
  "title": "Drafting Clear Employee Handbooks and Remote-Work Policies",
  "description": "Drafts clear, enforceable company policies and employee handbook sections (such as remote work, PTO, expense, and AI usage policies) with explicit scope, eligibility, procedures, and exception paths.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Policy Topic & Purpose",
      "detail": "What the policy governs (e.g., Remote Work, AI Tools, Expense Reimbursement) and why it exists."
    },
    {
      "field": "Eligibility & Scope",
      "detail": "Which employee groups, contractors, or regions the policy covers (and any exclusions)."
    },
    {
      "field": "Rules, Limits & Approvals",
      "detail": "Exact dollar caps, response-time expectations, security rules, and approver roles."
    },
    {
      "field": "Jurisdiction & Legal Caveats",
      "detail": "Country/state context and disclaimer that local labor law supersedes where applicable."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Write the Policy Header and Purpose Statement",
      "actions": [
        "Include Policy Title, Owner (e.g., People Ops / Legal), Effective Date, Last Reviewed Date, and Applicability.",
        "Write a 2-3 sentence Purpose explaining the values and goals behind the policy."
      ]
    },
    {
      "stepTitle": "Define Eligibility, Core Rules, and Boundaries",
      "actions": [
        "State clearly who is eligible and any tenure or role prerequisites.",
        "Use 'Allowed / Requires Approval / Not Permitted' groupings or tables for instant clarity."
      ]
    },
    {
      "stepTitle": "Document Step-by-Step Request and Approval Workflows",
      "actions": [
        "Specify how an employee submits a request (tool/form name), who approves it, and typical SLA (e.g., 3 business days).",
        "Detail reimbursement or compliance documentation requirements (e.g., itemized receipts within 30 days)."
      ]
    },
    {
      "stepTitle": "Add Exception Handling and Escalation Contacts",
      "actions": [
        "Explain how employees can request an accommodation or exception and who reviews it.",
        "List named roles or aliases (e.g., `people-ops@`, `security@`) for questions."
      ]
    },
    {
      "stepTitle": "Include Compliance Disclaimer and Review Cadence",
      "actions": [
        "Add a concise note that statutory local laws take precedence if any conflict arises, and note policy non-retaliation/equal-application standards.",
        "Schedule an annual review date."
      ]
    }
  ],
  "rules": [
    "Three-Bucket Clarity: Organize complex rules into (1) Pre-Approved / Standard, (2) Requires Manager/Team Approval, (3) Prohibited.",
    "Zero Vague Adjectives: Replace 'reasonable expenses' or 'timely manner' with explicit caps ('$75/day') and SLAs ('within 14 calendar days').",
    "At-Will / Local Law Guardrail: Always flag that handbook policies are guidelines subject to local employment law."
  ],
  "pitfalls": [
    "Writing vague guidelines ('use good judgment') that lead to inconsistent manager enforcement.",
    "Forgetting to specify the exact tool or form used to request approval or reimbursement.",
    "Using intimidating legal jargon that alienates employees instead of guiding them."
  ],
  "checklist": [
    "Complete policy/handbook section with Metadata Header, Purpose, Eligibility, Core Rules, Request Workflow, and Exceptions.",
    "All caps, SLAs, and approver roles explicitly quantified.",
    "Plain-English, respectful tone verified.",
    "Local law precedence and review cadence noted."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
