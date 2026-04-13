# SBOM Generation Playbook

**Owner:** Security Lead.
**Purpose:** Produce a Software Bill of Materials (SBOM) for a project, as required for supply chain auditing and CVE correlation.

## What is an SBOM

A machine-readable list of every dependency (direct and transitive) in a project, with versions, licenses, and hashes. Two dominant formats:

- **CycloneDX** (OWASP) - JSON or XML
- **SPDX** (Linux Foundation) - JSON, YAML, tag-value

Bulwark defaults to **CycloneDX JSON** unless downstream tooling requires SPDX.

## Step 1: Identify the project type

Different ecosystems have different SBOM tooling:

| Ecosystem | Recommended tool |
|-----------|------------------|
| JavaScript / Node | `@cyclonedx/cyclonedx-npm` or `syft` |
| Python | `cyclonedx-bom` or `syft` |
| Go | `cyclonedx-gomod` or `syft` |
| Rust | `cargo-cyclonedx` or `syft` |
| Java / Maven | `cyclonedx-maven-plugin` |
| Container images | `syft` |
| Polyglot repos | `syft` (handles most ecosystems) |

**`syft` is the safest default.** It supports most ecosystems, containers, and filesystems.

## Step 2: Generate the SBOM

### For source code

```
syft dir:. -o cyclonedx-json > sbom.cdx.json
```

### For a container image

```
syft <image-ref> -o cyclonedx-json > sbom.cdx.json
```

### For a specific lockfile

Use the ecosystem-native tool for highest accuracy (ecosystem-native parsers handle transitive resolution better).

## Step 3: Verify completeness

The SBOM must include:

1. All direct dependencies
2. All transitive dependencies
3. Version strings (semver or commit SHA)
4. License identifiers (SPDX format)
5. Package URLs (purl)
6. Component hashes where available

Manually spot-check: pick three direct dependencies and confirm they appear with the correct version.

## Step 4: Correlate with CVE feeds

Run vulnerability correlation:

```
grype sbom:sbom.cdx.json -o json > vulns.json
```

`grype` (from the same vendor as `syft`) matches the SBOM against NVD, GitHub Security Advisories, and OSV.

Alternative: `osv-scanner --sbom=sbom.cdx.json`.

## Step 5: Review findings

Sort findings by severity. For each finding, apply the security triage checklist (`skills/checklists/security-triage-checklist.md`).

## Step 6: License compliance

Pull the license list from the SBOM. Flag any license that is:

- **Forbidden** by team policy (e.g., GPL in a proprietary project)
- **Unknown / Custom** - requires manual review
- **Incompatible** - conflicts with another dependency's license

## Step 7: Store and publish

1. Commit `sbom.cdx.json` to the project repo at a stable path.
2. Attach the SBOM to the release artifact.
3. Notify Memory Lead to index the SBOM for future priming and diff comparison.

## Step 8: Diff against prior SBOM

When regenerating for a new release:

- Compare against the previous SBOM
- Flag new dependencies (for supply chain review)
- Flag version upgrades (for CVE delta check)
- Flag removed dependencies (could indicate accidental removal)

## Common pitfalls

- **Running syft on a build without installing dependencies first.** The SBOM will be incomplete. Install/restore dependencies before scanning.
- **Mixing source and lockfile scanning.** Prefer lockfile scanning when available for deterministic results.
- **Storing SBOM as a one-off.** The value is in regeneration per build and diff over time.
- **Skipping license compliance.** Security is not just CVEs - license violations are legal risk.
