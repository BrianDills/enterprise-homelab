# Network Inventory

## Hyper-V Virtual Switches

| Switch | Type | Host Adapter | Status | Host IPv4 | Prefix |
|---|---|---|---|---|---|
| Default Switch | Internal | vEthernet (Default Switch) | Up | 172.25.224.1 | /20 |
| LabNet | Internal | vEthernet (LabNet) | Up | 192.0.2.1 | /24 |

## Lab Network

- Network: 192.0.2.0/24
- Hyper-V switch: LabNet
- Host address: 192.0.2.1
- Default gateway: Not configured on host LabNet adapter
- IPv4 DNS: No servers explicitly configured on host LabNet adapter

## Lab Systems

| System | Role | IPv4 |
|---|---|---|
| HYPERV-HOST | Hyper-V host (sanitized) | 192.0.2.1 |
| DC01 | Domain Controller | 192.0.2.10 |
| DC02 | Domain Controller | 192.0.2.11 |
| WS02 | Windows Workstation | 192.0.2.100 |
| WS01 | Windows Workstation | 192.0.2.104 |
| LNX01 | Linux Server | 192.0.2.101 |

## Notes

- Both virtual switches are configured as Internal.
- The LabNet host adapter has no configured IPv4 default gateway.
- The host adapters report IPv6 DNS addresses; these are not IPv4 DNS settings.
- VM gateway and NAT configuration has not yet been verified.
- Linux guest network configuration remains to be collected.
- Internal hostnames and network details are sanitized for public documentation.
