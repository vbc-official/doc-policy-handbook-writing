<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-policy-handbook-writing.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-policy-handbook-writing'
)

$ErrorActionPreference = 'Stop'
$SkillId = '415'
$SkillSlug = 'doc-policy-handbook-writing'
$RepoUrl = 'https://github.com/vbc-official/doc-policy-handbook-writing.git'

$RequiredInputs = @(
    @{ Field = 'Policy Topic & Purpose'; Detail = 'What the policy governs (e.g., Remote Work, AI Tools, Expense Reimbursement) and why it exists.' },
    @{ Field = 'Eligibility & Scope'; Detail = 'Which employee groups, contractors, or regions the policy covers (and any exclusions).' },
    @{ Field = 'Rules, Limits & Approvals'; Detail = 'Exact dollar caps, response-time expectations, security rules, and approver roles.' },
    @{ Field = 'Jurisdiction & Legal Caveats'; Detail = 'Country/state context and disclaimer that local labor law supersedes where applicable.' }
)
$Checklist = @(
    'Complete policy/handbook section with Metadata Header, Purpose, Eligibility, Core Rules, Request Workflow, and Exceptions.',
    'All caps, SLAs, and approver roles explicitly quantified.',
    'Plain-English, respectful tone verified.',
    'Local law precedence and review cadence noted.'
)

$WorkflowSteps = @(
    @{ Step = 'Write the Policy Header and Purpose Statement'; Actions = @('Include Policy Title, Owner (e.g., People Ops / Legal), Effective Date, Last Reviewed Date, and Applicability.', 'Write a 2-3 sentence Purpose explaining the values and goals behind the policy.') },
    @{ Step = 'Define Eligibility, Core Rules, and Boundaries'; Actions = @('State clearly who is eligible and any tenure or role prerequisites.', 'Use ''Allowed / Requires Approval / Not Permitted'' groupings or tables for instant clarity.') },
    @{ Step = 'Document Step-by-Step Request and Approval Workflows'; Actions = @('Specify how an employee submits a request (tool/form name), who approves it, and typical SLA (e.g., 3 business days).', 'Detail reimbursement or compliance documentation requirements (e.g., itemized receipts within 30 days).') },
    @{ Step = 'Add Exception Handling and Escalation Contacts'; Actions = @('Explain how employees can request an accommodation or exception and who reviews it.', 'List named roles or aliases (e.g., `people-ops@`, `security@`) for questions.') },
    @{ Step = 'Include Compliance Disclaimer and Review Cadence'; Actions = @('Add a concise note that statutory local laws take precedence if any conflict arises, and note policy non-retaliation/equal-application standards.', 'Schedule an annual review date.') }
)
$Rules = @(
    'Three-Bucket Clarity: Organize complex rules into (1) Pre-Approved / Standard, (2) Requires Manager/Team Approval, (3) Prohibited.',
    'Zero Vague Adjectives: Replace ''reasonable expenses'' or ''timely manner'' with explicit caps (''$75/day'') and SLAs (''within 14 calendar days'').',
    'At-Will / Local Law Guardrail: Always flag that handbook policies are guidelines subject to local employment law.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Drafting Clear Employee Handbooks and Remote-Work Policies'
            Category = 'Technical & Business Writing'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
