# Virtual Machine and Host Inventory

## Hypervisor Host

| Property | Value |
|---|---|
| Hostname | HYPERV-HOST (sanitized) |
| Hypervisor | Microsoft Hyper-V |
| Processor | Intel Core i7-8565U |
| Physical cores | 4 |
| Logical processors | 8 |
| Physical memory | 31.8 GiB |
| Reported Windows edition | Windows 10 Pro |
| OS build | 26300 |

> Note: The host was previously described as Windows 11 Pro.
> Get-ComputerInfo reported Windows 10 Pro, build 26300.
> Verify the edition label before final publication.

## Virtual Machines

All five VMs were reported as Running and Generation 2.

| VM | Role | Operating System | Build | vCPU | Startup RAM | Assigned RAM | Dynamic Memory |
|---|---|---|---:|---:|---:|---:|---|
| DC01 | Domain Controller | Windows Server 2028 Standard | 29706 | 4 | 4 GB | 3.3 GB | Enabled |
| DC02 | Domain Controller | Windows Server 2028 Standard | 29706 | 2 | 1.5 GB | 2 GB | Enabled |
| WS01 | Workstation | Windows 11 26H2 | 26300 | 2 | 4 GB | 2 GB | Enabled |
| WS02 | Workstation | Windows 11 26H2 | 26300 | 2 | 4 GB | 2 GB | Enabled |
| LNX01 | Linux Server / planned Ansible controller | Ubuntu | Pending | 2 | 2 GB | 2 GB | Disabled |

## Resource Summary

- Total virtual machines: 5
- Total configured vCPU: 12
- Total startup memory: 15.5 GB
- Total currently assigned memory: approximately 11.3 GB
- Host physical memory: approximately 31.8 GiB

Assigned memory is a point-in-time observation and may change for VMs using Dynamic Memory.

## Notes and Limitations

- Windows Server guests report Windows Server 2028 Standard, build 29706.
- This is a preview build and should be treated as a lab environment, not a production-supported deployment.
- Linux distribution version and build details remain to be collected.
- Host Windows edition requires verification because the reported edition differs from the previously stated Windows 11 Pro.
- Hostname and other identifying infrastructure details are sanitized for public documentation.

