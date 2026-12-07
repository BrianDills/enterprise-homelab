# Virtual Machine and Host Inventory

## Hypervisor Host

| Property | Value |
|---|---|
| Hostname | HYPERV-HOST (sanitized) |
| Hypervisor | Microsoft Hyper-V |
| Operating System | Windows 11 Pro 26H2 |
| OS Build | 26300 |
| Processor | Intel Core i7-8565U |
| Physical cores | 4 |
| Logical processors | 8 |
| Physical memory | 31.8 GiB |

## Virtual Machines

All five VMs use Generation 2 virtual hardware.

| VM | Role | Operating System | Build | vCPU | Startup RAM | Assigned RAM | Dynamic Memory |
|---|---|---|---:|---:|---:|---:|---|
| DC01 | Domain Controller | Windows Server 2028 Standard | 29706 | 4 | 4 GB | 3.3 GB | Enabled |
| DC02 | Domain Controller | Windows Server 2028 Standard | 29706 | 2 | 1.5 GB | 2 GB | Enabled |
| WS01 | Workstation | Windows 11 26H2 | 26300 | 2 | 4 GB | 2 GB | Enabled |
| WS02 | Workstation | Windows 11 26H2 | 26300 | 2 | 4 GB | 2 GB | Enabled |
| LNX01 | Linux Server | Ubuntu Server 26.04.1 LTS | N/A | 2 | 4 GB | 4 GB | Disabled |

## Resource Summary

- Total virtual machines: 5
- Total configured vCPU: 12
- Total startup memory: 17.5 GB
- Total currently assigned memory: approximately 13.3 GB
- Host physical memory: approximately 31.8 GiB

Assigned memory is a point-in-time observation and may change for VMs using Dynamic Memory.

## LNX01 Configuration

- Hostname: `lnx01`
- IPv4 address: `192.0.2.101/24`
- Virtual disk: 40 GB dynamically expanding VHDX
- Root filesystem: 36.95 GiB (LVM/ext4)
- Startup memory: 4 GB
- vCPU: 2
- OpenSSH Server: Installed and enabled
- SSH connectivity: Verified from the Hyper-V host

## Notes and Limitations

- Windows Server guests run Windows Server 2028 Standard, build 29706.
- Windows Server 2028 build 29706 is a preview build and should be treated as a lab environment, not a production-supported deployment.
- Linux storage uses LVM with the root logical volume expanded to consume available disk capacity.
- Hostname and other identifying infrastructure details are sanitized for public documentation.
