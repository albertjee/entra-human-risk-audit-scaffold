# entra-human-risk-audit-scaffold

**A reference scaffold for identifying identities with repeated multi-signal behavioral concentration in Microsoft Entra telemetry.**

By Albert Jee | IAM Consultant | Former Microsoft FastTrack Architect | 2026

---

## The Problem Nobody Sees Coming

Most Entra environments are not missing signals. They are missing a model.

Sign-in logs are generating authentication friction events. Identity Protection is surfacing risk detections. Conditional Access is recording outcome telemetry. The data exists. What most organizations have not built is a way to read that data as an identity-level story rather than a sequence of disconnected events.

When telemetry is evaluated at the event level, a user who generates twenty low-severity signals over thirty days looks identical to a user who generated one. Neither crosses a threshold. Neither triggers an alert. Neither surfaces in a weekly report. But the behavioral signature they represent is completely different. One is background noise. The other is a concentration of risk building toward an incident that your flat reporting will register as a surprise.

This scaffold implements a different question. Not: did something happen to this identity? But: which identities are generating disproportionate signal concentration across multiple families, persistently, over time?

Research consistently shows that a small fraction of identities — approximately eight percent — drives a disproportionate share of preventable human-layer incidents. The telemetry to find that eight percent already exists in your Entra tenant. This scaffold gives that telemetry a correlation model.

---

## Scope and Intent

| | Community Preview (This Repository) | Production Model (Consulting) |
|---|---|---|
| Signal families | Authentication friction, access anomalies, identity risk detections | Same, plus CASB and egress enrichment |
| Scoring thresholds | Illustrative (20 / 40 / 60) | Calibrated against tenant baseline |
| Normalization | Not included | Full identity reconciliation |
| CA-aware interpretation | Not included | Included |
| Intent classification | Not included | Not included in any version |
| SOC replacement | No | No |
| Output | Ranked identity set for architect review | Operationalized for ITDR workflows |

This repository supports the framework introduced in the Human Risk Management series on Medium:

- Part 1: The 8% Problem — Why Most Human Risk Programs Miss the Identities That Matter Most
- Part 2: The 8% Are Already in Your Logs. Here Is How to Find Them.

---

## The Detection Model

Risk is not an event. Risk is a pattern across signals.

The scaffold evaluates three signal families over a bounded observation window of 14 to 30 days.

**Authentication Friction.** Not raw MFA challenge count. What matters is the challenge-to-success ratio over time: whether interrupted sign-in attempts are trending in a direction that indicates repeated friction-driven failures rather than routine usage patterns. The telemetry comes from Entra sign-in logs. The perspective applied to it is different from standard dashboard reporting.

**Access Anomalies.** Atypical sign-in properties, unusual location patterns that do not constitute impossible travel but represent persistent access outside an established baseline, and repeated Conditional Access outcomes that indicate friction without resolution. In fifteen years of identity work, this is the signal family most likely to accumulate undetected — each instance falls below the threshold for an automated risk detection, but the pattern they form across a thirty-day window is something different. Access Anomalies are where behavioral concentration builds quietly before any alert fires.

**Identity Risk Detections.** Risk detections surfaced by Microsoft Entra Identity Protection, correlated at the identity level over the observation window rather than evaluated as isolated events. Full access to identity risk detections requires Entra ID P2 licensing. Most organizations running E5, and many running E3 with add-ons, are already generating this data.

An identity is flagged only when signals from multiple families converge. A single elevated signal does not move an identity up the list. Three conditions drive a pattern to a finding: convergence of signals across at least two distinct families, persistence across the observation period, and pattern stability over time. The output is a ranked identity set ordered by composite behavioral score, not a binary classification.

To make this concrete: an identity with an Authentication Friction score of 40 and an Access Anomaly score of 30 produces a composite of 70 — band: High-Concentration Candidate. The same identity with only the Friction score of 40 and no converging family stays Elevated. Convergence is what moves an identity up the list, not volume in a single family. The scoring thresholds (20 / 40 / 60) are illustrative starting points. Production deployments require calibration against your tenant baseline before the bands carry operational meaning.

---

## Where This Sits in Your Architecture

This audit sits between telemetry collection and enforcement. It provides identity-level prioritization and pattern-based signal interpretation as input to Conditional Access policy decisions, ITDR workflows, and access review processes. It does not replace any of those controls. It answers the question those controls have not been asked to answer: which identities warrant targeted attention based on behavioral concentration, before an incident closes the case.

---

## Output Model

The production implementation exports two artifacts. The scaffold defines the same output structure — the export functions and field schema are implemented — but produces no populated data in the community preview.

**CSV (Analyst View).** Per-user scoring breakdown with signal family contributions and concentration band assignment. Designed to be handed directly to a security analyst or CISO without additional formatting.

**JSON (Detailed Evidence).** Structured scoring output with evidence summaries. Designed for downstream integration or deeper investigation workflows.

Concentration bands: Low, Elevated, Concentrated, High-Concentration Candidate.

---

## About This Scaffold

The PowerShell syntax is valid and the function structure directly reflects the production architecture: observation window, signal family scoring, composite scoring, concentration band assignment, and CSV/JSON export. An architect or engineer reading the script will see the real shape of the model.

The data retrieval and scoring logic is intentionally stubbed with TODO markers throughout. The script loads and executes in PowerShell 5.1 without errors. It produces no output against a tenant — that is by design for the community preview.

No Microsoft Graph connection is required to review or load the scaffold. Graph connectivity, required scopes, and module dependencies are part of the production implementation.

---

## Example Output (Illustrative)

The `/examples` folder contains fabricated sample files showing the output schema. These are not real tenant data. They exist so an architect or analyst evaluating the model can see exactly what the CSV and JSON artifacts look like before committing to the production implementation.

---

## Repository Structure

```
entra-human-risk-audit-scaffold/
|
|-- README.md
|-- LICENSE
|-- SECURITY.md
|-- CHANGELOG.md
|-- .gitignore
|
|-- /docs
|   |-- architecture-overview.md
|   |-- sample-output-walkthrough.md
|   `-- related-article-links.md
|
|-- /scripts
|   |-- Invoke-EntraHumanRiskAudit-Reference.ps1
|   |-- PrivateLogic.Placeholder.ps1
|   `-- SampleUsage.ps1
|
|-- /config
|   |-- settings.example.json
|   `-- scoring.example.json
|
|-- /examples
|   |-- sample-output.csv
|   |-- sample-output.json
|   `-- sample-console-summary.txt
|
|-- /assets
|   |-- behavioral-risk-correlation-model.png
|   |-- detection-model-before-vs-after.png
|   `-- readme-preview.png
|
`-- /legal
    `-- ip-and-usage-notes.md
```

---

## Production Implementation

The production model used in consulting engagements includes calibrated scoring and thresholds, identity normalization and reconciliation, evidence synthesis across extended telemetry sources, Conditional Access-aware signal interpretation, and tenant-specific tuning against your baseline distribution.

These capabilities are intentionally excluded from the community preview. If your organization is at the point of moving from architectural understanding to environment-specific implementation, connect on LinkedIn or reach out directly via LinkedIn DM.

linkedin.com/in/albertjee

---

## License

See LICENSE for usage terms. This repository is a community preview reference implementation. It is not licensed for production deployment without modification and tenant-specific calibration.

---

Albert Jee | IAM Consultant | Former Microsoft FastTrack Architect
github.com/albertjee | linkedin.com/in/albertjee | medium.com/@albertdjee
