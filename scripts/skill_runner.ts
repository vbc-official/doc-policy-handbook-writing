import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
