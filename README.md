# DevSecOps & Agentic CI/CD Pipelines (GitHub Actions & Azure DevOps)

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-Reusable_Workflows-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-ADO_Pipelines-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white)](https://azure.microsoft.com/services/devops/)
[![Checkov](https://img.shields.io/badge/Security-Checkov_%2B_Trivy-00C853?style=for-the-badge)](#pipeline-stages)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)

Enterprise reusable DevSecOps CI/CD pipeline templates supporting both **GitHub Actions** (`GitHub MCP`) and **Azure DevOps** (`ADO MCP`) for deploying the Multi-Region Azure 3-Tier Landing Zone (`India` & `USA`) and Kubernetes/Agentic AI workloads.

---

## Pipeline Architecture

```mermaid
flowchart LR
    Commit["Git Push / PR"] --> Validate["Stage 1: Validate<br/>fmt + validate + lint"]
    Validate --> Security["Stage 2: Security Scan<br/>Checkov + Trivy + Secrets"]
    Security --> Cost["Stage 3: Cost Estimation<br/>Infracost Diff"]
    Cost --> Apply["Stage 4: Apply<br/>Manual Gate -> Prod Deploy"]
    Apply --> Drift["Stage 5: Drift Detection<br/>Scheduled State Audit"]
```

---

## Repository Structure

```text
devsecops-agentic-cicd-pipelines/
├── .github/workflows/
│   ├── reusable-iac-devsecops.yml   # 5-stage reusable GitHub Actions workflow
│   └── scheduled-drift-check.yml    # Daily drift detection & alert workflow
├── azure-pipelines/
│   └── ado-multistage-iac.yml       # Azure DevOps (ADO) multi-stage YAML template
├── scripts/
│   ├── validate-policy-compliance.ps1
│   └── check-drift.sh
├── .gitignore
├── LICENSE
└── README.md
```

---

## Pipeline Stages

| Stage | Purpose | Tools / Gates |
|---|---|---|
| **1. Validate** | Syntax, formatting, and module graph validation | `terraform fmt -check`, `terraform validate`, `tflint` |
| **2. Security Scan** | IaC misconfiguration, container CVE & secret scanning | `Checkov`, `Trivy`, `Gitleaks` |
| **3. Cost Estimation** | Monthly Azure spend delta before merge | `Infracost` PR comment |
| **4. Apply** | Environment-gated deployment (`dev` -> `uat` -> `prod`) | OIDC / Workload Identity + Approval Gate |
| **5. Drift Detection** | Scheduled detection of out-of-band portal changes | `terraform plan -detailed-exitcode` |

---

## Quick Start

```bash
# Run local policy & IaC validation script
pwsh ./scripts/validate-policy-compliance.ps1 -Environment prod
```

---

## Author

**Abhinesh Srivastava** — DevSecOps Engineer & Cloud Solutions Architect  
[GitHub](https://github.com/abhineshsrivastav) · [LinkedIn](https://www.linkedin.com/in/abhinesh-srivastav-7a60b83b9)
