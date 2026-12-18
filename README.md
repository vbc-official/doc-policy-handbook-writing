# Drafting Clear Employee Handbooks and Remote-Work Policies (Soạn thảo sổ tay nhân viên và chính sách làm việc từ xa rõ ràng)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-policy-handbook-writing` | **License:** MIT

- **EN:** Drafts clear, enforceable company policies and employee handbook sections (such as remote work, PTO, expense, and AI usage policies) with explicit scope, eligibility, procedures, and exception paths.
- **VI:** **Soạn thảo sổ tay nhân viên và chính sách làm việc từ xa rõ ràng** - Xây dựng chính sách công ty và sổ tay nhân viên về làm việc từ xa, nghỉ phép, chi phí và sử dụng AI với phạm vi, đối tượng, quy trình và ngoại lệ minh bạch.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Drafting Clear Employee Handbooks and Remote-Work Policies** (**Soạn thảo sổ tay nhân viên và chính sách làm việc từ xa rõ ràng**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Writing a new company policy (remote/hybrid work, equipment stipends, generative AI usage, travel & expenses).
- Updating an outdated employee handbook to reflect distributed-team realities.
- Turning informal leadership norms into consistent, fair, written policies.

**Sample Prompts (EN / VI):**
- *"Use `doc-policy-handbook-writing` to execute Drafting Clear Employee Handbooks and Remote-Work Policies for my current project."*
- *"Áp dụng skill `doc-policy-handbook-writing` (Soạn thảo sổ tay nhân viên và chính sách làm việc từ xa rõ ràng) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Drafting Clear Employee Handbooks and Remote-Work Policies."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Fairness through clarity: every employee should know exactly what is permitted, what requires approval, and what is prohibited.
- Separate policy from procedure: state the rule clearly, then list the step-by-step request or approval workflow.
- Non-legalese, respectful tone: write like a trusted colleague, avoiding punitive legalese while keeping boundaries firm.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Policy Topic & Purpose** | What the policy governs (e.g., Remote Work, AI Tools, Expense Reimbursement) and why it exists. |
| **Eligibility & Scope** | Which employee groups, contractors, or regions the policy covers (and any exclusions). |
| **Rules, Limits & Approvals** | Exact dollar caps, response-time expectations, security rules, and approver roles. |
| **Jurisdiction & Legal Caveats** | Country/state context and disclaimer that local labor law supersedes where applicable. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Policy Topic & Purpose": "<What the policy governs (e.g., Remote Work, AI T>",
  "Eligibility & Scope": "<Which employee groups, contractors, or regions t>",
  "Rules, Limits & Approvals": "<Exact dollar caps, response-time expectations, s>",
  "Jurisdiction & Legal Caveats": "<Country/state context and disclaimer that local >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Write the Policy Header and Purpose Statement
  - Include Policy Title, Owner (e.g., People Ops / Legal), Effective Date, Last Reviewed Date, and Applicability.
  - Write a 2-3 sentence Purpose explaining the values and goals behind the policy.

### Step 2: Define Eligibility, Core Rules, and Boundaries
  - State clearly who is eligible and any tenure or role prerequisites.
  - Use 'Allowed / Requires Approval / Not Permitted' groupings or tables for instant clarity.

### Step 3: Document Step-by-Step Request and Approval Workflows
  - Specify how an employee submits a request (tool/form name), who approves it, and typical SLA (e.g., 3 business days).
  - Detail reimbursement or compliance documentation requirements (e.g., itemized receipts within 30 days).

### Step 4: Add Exception Handling and Escalation Contacts
  - Explain how employees can request an accommodation or exception and who reviews it.
  - List named roles or aliases (e.g., `people-ops@`, `security@`) for questions.

### Step 5: Include Compliance Disclaimer and Review Cadence
  - Add a concise note that statutory local laws take precedence if any conflict arises, and note policy non-retaliation/equal-application standards.
  - Schedule an annual review date.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Three-Bucket Clarity: Organize complex rules into (1) Pre-Approved / Standard, (2) Requires Manager/Team Approval, (3) Prohibited.
- Zero Vague Adjectives: Replace 'reasonable expenses' or 'timely manner' with explicit caps ('$75/day') and SLAs ('within 14 calendar days').
- At-Will / Local Law Guardrail: Always flag that handbook policies are guidelines subject to local employment law.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing vague guidelines ('use good judgment') that lead to inconsistent manager enforcement.
- [!] Forgetting to specify the exact tool or form used to request approval or reimbursement.
- [!] Using intimidating legal jargon that alienates employees instead of guiding them.

### Verification Checklist
- [ ] Complete policy/handbook section with Metadata Header, Purpose, Eligibility, Core Rules, Request Workflow, and Exceptions.
- [ ] All caps, SLAs, and approver roles explicitly quantified.
- [ ] Plain-English, respectful tone verified.
- [ ] Local law precedence and review cadence noted.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-policy-handbook-writing.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-policy-handbook-writing` (Windows) or `~/.gemini/config/plugins/doc-policy-handbook-writing` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-policy-handbook-writing/` into `.agents/skills/doc-policy-handbook-writing` or `.claude/skills/doc-policy-handbook-writing`.

### Repository Layout / Cấu trúc tệp
```text
doc-policy-handbook-writing/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-policy-handbook-writing/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
