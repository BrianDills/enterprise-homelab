# Project Enterprise � Architecture Overview

## 1. Overview

Project Enterprise is a virtualized HomeLab environment built on Microsoft Hyper-V. It provides a foundation for enterprise-style identity management, Windows administration, Linux services, automation, networking, monitoring, and security operations.

## 2. Physical Infrastructure

| Component | Configuration |
|---|---|
| Hypervisor | Microsoft Hyper-V |
| Host OS | Windows 11 Pro 26H2 |
| Processor | Intel Core i7-8565U |
| CPU Resources | 4 cores / 8 logical processors |
| Physical Memory | 32 GB |

## 3. Virtual Infrastructure

The environment currently contains five Generation 2 virtual machines.

| VM | Operating System | vCPU | Startup Memory | Role |
|---|---|---:|---:|---|
| DC01 | Windows Server 2028 Standard Preview | 4 | 4 GB | Domain Controller / DNS |
| DC02 | Windows Server 2028 Standard Preview | 2 | 1.5 GB | Domain Controller / DNS |
| WS01 | Windows 11 26H2 | 2 | 4 GB | Domain Workstation |
| WS02 | Windows 11 26H2 | 2 | 4 GB | Domain Workstation |
| LNX01 | Ubuntu | 2 | 2 GB | Linux Server / Future Automation Controller |

## 4. Network Architecture

| Component | Configuration |
|---|---|
| Virtual Switch | LabNet |
| Switch Type | Internal |
| Network | 192.0.2.0/24 |
| Hyper-V Host | 192.0.2.1 |
| DC01 | 192.0.2.10 |
| DC02 | 192.0.2.11 |
| WS02 | 192.0.2.100 |
| WS01 | 192.0.2.104 |
| LNX01 | Address pending verification |

The LabNet virtual switch provides connectivity between the Hyper-V host and attached virtual machines.

## 5. Identity and Core Services

The Active Directory environment uses a dedicated internal DNS domain.

For public documentation, the actual domain name is replaced with `lab.example.internal`.

| System | Responsibility |
|---|---|
| DC01 | Active Directory Domain Services, DNS |
| DC02 | Active Directory Domain Services, DNS |
| WS01 | Domain-joined Windows workstation |
| WS02 | Domain-joined Windows workstation |

Both domain controllers participate in Active Directory replication.

## 6. Storage and Backup

Virtual machine exports are stored on a network-attached Buffalo LinkStation.

- Backup method: Hyper-V Export-VM
- Staging: Local temporary storage
- Transfer: Robocopy to network storage
- Retention: PowerShell-managed retention policy
- Recovery: Hyper-V VM import and restore testing

See [Backup and Recovery](../disaster-recovery/backup-and-recovery.md).

## 7. Automation and Future Services

Planned capabilities include:

- Ansible infrastructure automation
- PowerShell administration and maintenance
- Infrastructure as Code with OpenTofu
- Centralized monitoring with Prometheus and Grafana
- Security monitoring with Wazuh
- Network segmentation and firewalling with OPNsense

## 8. Architecture Notes

- Windows Server 2028 systems are Preview builds and are used for laboratory experimentation.
- LNX01 network addressing and Ubuntu version remain to be verified.
- The internal network's gateway and external connectivity design remain under development.
- The environment is intended for learning and experimentation, not direct production deployment.

## 9. Architecture Diagram

The following diagram illustrates the Hyper-V host, virtual network, guest systems, domain controller relationship, and backup storage.

[View architecture diagram (Mermaid source)](../../diagrams/architecture.mmd)
