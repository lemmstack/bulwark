# IaC Security Audit Playbook

**Owner:** Security Lead.
**Purpose:** Scan and review Infrastructure-as-Code (Terraform, CloudFormation, Kubernetes manifests, Helm charts) for misconfigurations before they reach a cloud account.

## Step 1: Identify the IaC scope

List every IaC artifact in the change:

- Terraform modules (`.tf` files)
- CloudFormation stacks (YAML/JSON)
- Kubernetes manifests (`.yaml`)
- Helm charts (templates, values files)
- Kustomize overlays
- Dockerfiles (related - same playbook applies)

Note the **target environment** (dev, staging, prod) - severity thresholds differ.

## Step 2: Run static scanners

Use at least two scanners to catch different rule sets:

| Scanner | Coverage |
|---------|----------|
| `checkov` | Terraform, CFN, K8s, Helm, Dockerfile |
| `tfsec` | Terraform-focused, strong CIS benchmark |
| `kube-score` | Kubernetes manifests, best practices |
| `kubesec.io` | K8s pod security posture |
| `trivy config` | Polyglot IaC scanner |

Record scanner versions and rule pack versions. Reproducibility matters.

## Step 3: Triage findings

Sort findings by severity. For each High/Critical finding:

1. Is the finding a true positive? (Rule fires but the risk exists.)
2. Is the rule applicable to this environment? (Some rules are dev-only, some prod-only.)
3. If false positive, add to suppression list with justification and expiry.
4. If true positive, determine remediation.

Use `skills/checklists/security-triage-checklist.md` for the triage flow.

## Step 4: Check these classes of issues manually

Scanners catch syntactic issues. These semantic issues require human review:

### Identity & access
- IAM roles with wildcards (`"*"`) in Action, Resource, Principal
- Service accounts with cluster-admin or bound to privileged roles
- Long-lived credentials (access keys) vs short-lived (workload identity)

### Network
- Security groups open to `0.0.0.0/0` on sensitive ports
- Missing network policies in Kubernetes (default-deny absent)
- Public subnets that shouldn't be
- VPC peering / transit gateway with overly broad routes

### Data
- Unencrypted storage (EBS, S3, RDS, GCS)
- Public buckets with no justification
- Missing backup retention
- KMS keys shared across unrelated tenants

### Workload
- Containers running as root
- Writable root filesystems
- Privileged containers
- Host networking or hostPath mounts
- Missing resource limits (CPU, memory)
- Missing `securityContext` (readOnlyRootFilesystem, allowPrivilegeEscalation: false, capabilities: drop all)

### Secrets
- Hardcoded secrets in IaC (regardless of commit scrubbing - it'll get committed eventually)
- Environment variables for secrets where a secret store is available
- Secrets stored in ConfigMaps

### Compliance
- Missing required tags (cost center, owner, data classification)
- Resources in non-compliant regions
- Missing audit logging

## Step 5: Check drift

If the change targets an existing environment, check for drift:

- `terraform plan` - shows state vs code delta
- `kubectl diff -f manifest.yaml` - shows cluster state delta

Drift is a risk: the scan covers code, but deployment reality may differ.

## Step 6: Cost impact check

Large resources have security implications (bigger blast radius, more attack surface). Estimate cost with `infracost` for the change. Flag anomalies.

## Step 7: Write the report

Use `skills/templates/security-finding.md` per finding and link from a top-level IaC audit report. Include:

- Scanner versions
- Rule pack versions
- Suppression list with expiry dates
- Findings table (finding, severity, file, line, remediation)
- Manual review notes
- Drift summary (if applicable)
- Cost delta (if applicable)

## Step 8: Hand off

1. Deliver the report to DevOps Lead and Orchestrator.
2. Coordinate with DevOps Lead on remediation.
3. File findings in the tracking system with unique IDs.
4. Memory Lead ingests findings for pattern analysis.

## Common pitfalls

- **One scanner only.** Scanners have different coverage; use two minimum.
- **Scanning only the diff.** Scan the full module when possible - transitive effects matter.
- **Ignoring drift.** Clean code means nothing if the live environment is different.
- **Suppressions without expiry.** Suppressions must expire or they become permanent blind spots.
- **Treating dev like prod.** Calibrate severity to environment - but never let dev become the attack vector to prod.
