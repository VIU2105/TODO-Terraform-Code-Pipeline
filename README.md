# 🌐 Terraform Infra Deploy (Azure Infrastructure Automation)

This repository contains Infrastructure-as-Code (IaC) templates to **deploy Azure infrastructure using Terraform**.  
It follows a **modular, dynamic, and reusable design**, integrating with **Azure DevOps Pipelines** for continuous deployment (CD).

---

## 🚀 Project Overview

The goal of this project is to provide a **generic Terraform framework** that can deploy different Azure resources dynamically using:
- **Generic Modules** (for Public IPs, NICs, VMs, VNETs, Subnets, etc.)
- **Dynamic Blocks** to handle conditional arguments
- **Optional Arguments** for flexible configurations
- **Reusability** across multiple environments (Dev, QA, Prod)
- **Automation** via Azure DevOps Pipelines (CI/CD)

---