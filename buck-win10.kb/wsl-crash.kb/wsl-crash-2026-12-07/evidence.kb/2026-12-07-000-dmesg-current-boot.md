---
captured: "2026-12-07"
method: ./2026-12-07-000-dmesg-current-boot.sh
---

# dmesg, current boot

```sh
'dmesg' '-T'
```

```
[Tue Dec  8 02:59:03 2026] Linux version 6.18.58.1-microsoft-standard-WSL2 (root@6869314ecc53) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.41) #1 SMP PREEMPT_DYNAMIC Tue Oct 27 00:24:11 UTC 2026
[Tue Dec  8 02:59:03 2026] Command line: initrd=\initrd.img WSL_ROOT_INIT=1 panic=-1 nr_cpus=12 hv_utils.timesync_implicit=1 printk.devkmsg=on page_reporting.page_reporting_order=5 hv_storvsc.storvsc_max_hw_queues=4 console=hvc0 debug pty.legacy_count=0 WSL_ENABLE_CRASH_DUMP=1
[Tue Dec  8 02:59:03 2026] KERNEL supported cpus:
[Tue Dec  8 02:59:03 2026]   Intel GenuineIntel
[Tue Dec  8 02:59:03 2026]   AMD AuthenticAMD
[Tue Dec  8 02:59:03 2026] BIOS-provided physical RAM map:
[Tue Dec  8 02:59:03 2026] BIOS-e820: [mem 0x0000000000000000-0x000000000009ffff] usable
[Tue Dec  8 02:59:03 2026] BIOS-e820: [mem 0x00000000000e0000-0x00000000000e0fff] reserved
[Tue Dec  8 02:59:03 2026] BIOS-e820: [mem 0x0000000000100000-0x00000000001fffff] ACPI data
[Tue Dec  8 02:59:03 2026] BIOS-e820: [mem 0x0000000000200000-0x00000000f7ffffff] usable
[Tue Dec  8 02:59:03 2026] BIOS-e820: [mem 0x0000000100000000-0x0000000205bfffff] usable
[Tue Dec  8 02:59:03 2026] NX (Execute Disable) protection: active
[Tue Dec  8 02:59:03 2026] APIC: Static calls initialized
[Tue Dec  8 02:59:03 2026] DMI not present or invalid.
[Tue Dec  8 02:59:03 2026] Hypervisor detected: Microsoft Hyper-V
[Tue Dec  8 02:59:03 2026] Hyper-V: privilege flags low 0xae7f, high 0x3b8030, ext 0x2, hints 0x900c2c, misc 0xe0bed7b6
[Tue Dec  8 02:59:03 2026] Hyper-V: Nested features: 0x4a0000
[Tue Dec  8 02:59:03 2026] Hyper-V: LAPIC Timer Frequency: 0xc3500
[Tue Dec  8 02:59:03 2026] Hyper-V: Using hypercall for remote TLB flush
[Tue Dec  8 02:59:03 2026] clocksource: hyperv_clocksource_tsc_page: mask: 0xffffffffffffffff max_cycles: 0x24e6a1710, max_idle_ns: 440795202120 ns
[Tue Dec  8 02:59:03 2026] clocksource: hyperv_clocksource_msr: mask: 0xffffffffffffffff max_cycles: 0x24e6a1710, max_idle_ns: 440795202120 ns
[Tue Dec  8 02:59:03 2026] tsc: Detected 3593.295 MHz processor
[Tue Dec  8 02:59:03 2026] e820: update [mem 0x00000000-0x00000fff] usable ==> reserved
[Tue Dec  8 02:59:03 2026] e820: remove [mem 0x000a0000-0x000fffff] usable
[Tue Dec  8 02:59:03 2026] last_pfn = 0x205c00 max_arch_pfn = 0x400000000
[Tue Dec  8 02:59:03 2026] MTRR map: 5 entries (4 fixed + 1 variable; max 20), built from 8 variable MTRRs
[Tue Dec  8 02:59:03 2026] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT  
[Tue Dec  8 02:59:03 2026] last_pfn = 0xf8000 max_arch_pfn = 0x400000000
[Tue Dec  8 02:59:03 2026] Using GB pages for direct mapping
[Tue Dec  8 02:59:03 2026] RAMDISK: [mem 0x03c78000-0x03fccfff]
[Tue Dec  8 02:59:03 2026] ACPI: Early table checksum verification disabled
[Tue Dec  8 02:59:03 2026] ACPI: RSDP 0x00000000000E0000 000024 (v02 VRTUAL)
[Tue Dec  8 02:59:03 2026] ACPI: XSDT 0x0000000000100000 000044 (v01 VRTUAL MICROSFT 00000001 MSFT 00000001)
[Tue Dec  8 02:59:03 2026] ACPI: FACP 0x0000000000101000 000114 (v06 VRTUAL MICROSFT 00000001 MSFT 00000001)
[Tue Dec  8 02:59:03 2026] ACPI: DSDT 0x00000000001011B8 01E11C (v02 MSFTVM DSDT01   00000001 INTL 20230628)
[Tue Dec  8 02:59:03 2026] ACPI: FACS 0x0000000000101114 000040
[Tue Dec  8 02:59:03 2026] ACPI: OEM0 0x0000000000101154 000064 (v01 VRTUAL MICROSFT 00000001 MSFT 00000001)
[Tue Dec  8 02:59:03 2026] ACPI: SRAT 0x000000000011F2D4 000370 (v02 VRTUAL MICROSFT 00000001 MSFT 00000001)
[Tue Dec  8 02:59:03 2026] ACPI: APIC 0x000000000011F644 0000A8 (v04 VRTUAL MICROSFT 00000001 MSFT 00000001)
[Tue Dec  8 02:59:03 2026] ACPI: Reserving FACP table memory at [mem 0x101000-0x101113]
[Tue Dec  8 02:59:03 2026] ACPI: Reserving DSDT table memory at [mem 0x1011b8-0x11f2d3]
[Tue Dec  8 02:59:03 2026] ACPI: Reserving FACS table memory at [mem 0x101114-0x101153]
[Tue Dec  8 02:59:03 2026] ACPI: Reserving OEM0 table memory at [mem 0x101154-0x1011b7]
[Tue Dec  8 02:59:03 2026] ACPI: Reserving SRAT table memory at [mem 0x11f2d4-0x11f643]
[Tue Dec  8 02:59:03 2026] ACPI: Reserving APIC table memory at [mem 0x11f644-0x11f6eb]
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x00000000-0xf7ffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x100000000-0x205bfffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x205c00000-0x9ffdfffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x1000000000-0xfcffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x10000000000-0x1ffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x20000000000-0x3ffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x40000000000-0x7ffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x80000000000-0xfffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x100000000000-0x1fffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x200000000000-0x3fffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x400000000000-0x7fffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x800000000000-0xffffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x1000000000000-0x1ffffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x2000000000000-0x3ffffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x4000000000000-0x7ffffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] ACPI: SRAT: Node 0 PXM 0 [mem 0x8000000000000-0xfffffffffffff] hotplug
[Tue Dec  8 02:59:03 2026] NUMA: Node 0 [mem 0x00001000-0xf7ffffff] + [mem 0x100000000-0x205bfffff] -> [mem 0x00001000-0x205bfffff]
[Tue Dec  8 02:59:03 2026] NODE_DATA(0) allocated [mem 0x205bde400-0x205bfffff]
[Tue Dec  8 02:59:03 2026] Zone ranges:
[Tue Dec  8 02:59:03 2026]   DMA32    [mem 0x0000000000001000-0x00000000ffffffff]
[Tue Dec  8 02:59:03 2026]   Normal   [mem 0x0000000100000000-0x0000000205bfffff]
[Tue Dec  8 02:59:03 2026]   Device   empty
[Tue Dec  8 02:59:03 2026] Movable zone start for each node
[Tue Dec  8 02:59:03 2026] Early memory node ranges
[Tue Dec  8 02:59:03 2026]   node   0: [mem 0x0000000000001000-0x000000000009ffff]
[Tue Dec  8 02:59:03 2026]   node   0: [mem 0x0000000000200000-0x00000000f7ffffff]
[Tue Dec  8 02:59:03 2026]   node   0: [mem 0x0000000100000000-0x0000000205bfffff]
[Tue Dec  8 02:59:03 2026] Initmem setup node 0 [mem 0x0000000000001000-0x0000000205bfffff]
[Tue Dec  8 02:59:03 2026] On node 0, zone DMA32: 1 pages in unavailable ranges
[Tue Dec  8 02:59:03 2026] On node 0, zone DMA32: 352 pages in unavailable ranges
[Tue Dec  8 02:59:03 2026] On node 0, zone Normal: 9216 pages in unavailable ranges
[Tue Dec  8 02:59:03 2026] ACPI: PM-Timer IO Port: 0x408
[Tue Dec  8 02:59:03 2026] ACPI: LAPIC_NMI (acpi_id[0x01] dfl dfl lint[0x1])
[Tue Dec  8 02:59:03 2026] IOAPIC[0]: apic_id 12, version 17, address 0xfec00000, GSI 0-23
[Tue Dec  8 02:59:03 2026] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
[Tue Dec  8 02:59:03 2026] ACPI: Using ACPI (MADT) for SMP configuration information
[Tue Dec  8 02:59:03 2026] CPU topo: Max. logical packages:   1
[Tue Dec  8 02:59:03 2026] CPU topo: Max. logical dies:       1
[Tue Dec  8 02:59:03 2026] CPU topo: Max. dies per package:   1
[Tue Dec  8 02:59:03 2026] CPU topo: Max. threads per core:   2
[Tue Dec  8 02:59:03 2026] CPU topo: Num. cores per package:     6
[Tue Dec  8 02:59:03 2026] CPU topo: Num. threads per package:  12
[Tue Dec  8 02:59:03 2026] CPU topo: Allowing 12 present CPUs plus 0 hotplug CPUs
[Tue Dec  8 02:59:03 2026] random: crng init done
[Tue Dec  8 02:59:03 2026] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
[Tue Dec  8 02:59:03 2026] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x001fffff]
[Tue Dec  8 02:59:03 2026] PM: hibernation: Registered nosave memory: [mem 0xf8000000-0xffffffff]
[Tue Dec  8 02:59:03 2026] [mem 0xf8000000-0xffffffff] available for PCI devices
[Tue Dec  8 02:59:03 2026] Booting paravirtualized kernel on Hyper-V
[Tue Dec  8 02:59:03 2026] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645519600211568 ns
[Tue Dec  8 02:59:03 2026] setup_percpu: NR_CPUS:512 nr_cpumask_bits:12 nr_cpu_ids:12 nr_node_ids:1
[Tue Dec  8 02:59:03 2026] percpu: Embedded 55 pages/cpu s186776 r8192 d30312 u262144
[Tue Dec  8 02:59:03 2026] pcpu-alloc: s186776 r8192 d30312 u262144 alloc=1*2097152
[Tue Dec  8 02:59:03 2026] pcpu-alloc: [0] 00 01 02 03 04 05 06 07 [0] 08 09 10 11 -- -- -- -- 
[Tue Dec  8 02:59:03 2026] Hyper-V: PV spinlocks enabled
[Tue Dec  8 02:59:03 2026] PV qspinlock hash table entries: 256 (order: 0, 4096 bytes, linear)
[Tue Dec  8 02:59:03 2026] Kernel command line: initrd=\initrd.img WSL_ROOT_INIT=1 panic=-1 nr_cpus=12 hv_utils.timesync_implicit=1 printk.devkmsg=on page_reporting.page_reporting_order=5 hv_storvsc.storvsc_max_hw_queues=4 console=hvc0 debug pty.legacy_count=0 WSL_ENABLE_CRASH_DUMP=1
[Tue Dec  8 02:59:03 2026] Unknown kernel command line parameters "WSL_ROOT_INIT=1 WSL_ENABLE_CRASH_DUMP=1", will be passed to user space.
[Tue Dec  8 02:59:03 2026] printk: log buffer data + meta data: 131072 + 458752 = 589824 bytes
[Tue Dec  8 02:59:03 2026] Dentry cache hash table entries: 1048576 (order: 11, 8388608 bytes, linear)
[Tue Dec  8 02:59:03 2026] Inode-cache hash table entries: 524288 (order: 10, 4194304 bytes, linear)
[Tue Dec  8 02:59:03 2026] software IO TLB: area num 16.
[Tue Dec  8 02:59:03 2026] Fallback order for Node 0: 0 
[Tue Dec  8 02:59:03 2026] Built 1 zonelists, mobility grouping on.  Total pages: 2087583
[Tue Dec  8 02:59:03 2026] Policy zone: Normal
[Tue Dec  8 02:59:03 2026] mem auto-init: stack:off, heap alloc:on, heap free:off
[Tue Dec  8 02:59:03 2026] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=12, Nodes=1
[Tue Dec  8 02:59:03 2026] ftrace: allocating 54299 entries in 214 pages
[Tue Dec  8 02:59:03 2026] ftrace: allocated 214 pages with 5 groups
[Tue Dec  8 02:59:03 2026] Dynamic Preempt: none
[Tue Dec  8 02:59:03 2026] rcu: Preemptible hierarchical RCU implementation.
[Tue Dec  8 02:59:03 2026] rcu: 	RCU restricting CPUs from NR_CPUS=512 to nr_cpu_ids=12.
[Tue Dec  8 02:59:03 2026] 	Trampoline variant of Tasks RCU enabled.
[Tue Dec  8 02:59:03 2026] 	Rude variant of Tasks RCU enabled.
[Tue Dec  8 02:59:03 2026] 	Tracing variant of Tasks RCU enabled.
[Tue Dec  8 02:59:03 2026] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
[Tue Dec  8 02:59:03 2026] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=12
[Tue Dec  8 02:59:03 2026] RCU Tasks: Setting shift to 4 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=12.
[Tue Dec  8 02:59:03 2026] RCU Tasks Rude: Setting shift to 4 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=12.
[Tue Dec  8 02:59:03 2026] RCU Tasks Trace: Setting shift to 4 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=12.
[Tue Dec  8 02:59:03 2026] Using NULL legacy PIC
[Tue Dec  8 02:59:03 2026] NR_IRQS: 33024, nr_irqs: 520, preallocated irqs: 0
[Tue Dec  8 02:59:03 2026] rcu: srcu_init: Setting srcu_struct sizes based on contention.
[Tue Dec  8 02:59:03 2026] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
[Tue Dec  8 02:59:03 2026] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
[Tue Dec  8 02:59:03 2026] Console: colour dummy device 80x25
[Tue Dec  8 02:59:03 2026] ACPI: Core revision 20250807
[Tue Dec  8 02:59:03 2026] Failed to register legacy timer interrupt
[Tue Dec  8 02:59:03 2026] APIC: Switch to symmetric I/O mode setup
[Tue Dec  8 02:59:03 2026] Hyper-V: Host Build 10.0.26100.10068-10-0
[Tue Dec  8 02:59:03 2026] Hyper-V: enabling crash_kexec_post_notifiers
[Tue Dec  8 02:59:03 2026] Hyper-V: Using IPI hypercalls
[Tue Dec  8 02:59:03 2026] APIC: send_IPI() replaced with hv_send_ipi()
[Tue Dec  8 02:59:03 2026] APIC: send_IPI_mask() replaced with hv_send_ipi_mask()
[Tue Dec  8 02:59:03 2026] APIC: send_IPI_mask_allbutself() replaced with hv_send_ipi_mask_allbutself()
[Tue Dec  8 02:59:03 2026] APIC: send_IPI_allbutself() replaced with hv_send_ipi_allbutself()
[Tue Dec  8 02:59:03 2026] APIC: send_IPI_all() replaced with hv_send_ipi_all()
[Tue Dec  8 02:59:03 2026] APIC: send_IPI_self() replaced with hv_send_ipi_self()
[Tue Dec  8 02:59:03 2026] Hyper-V: Using enlightened APIC (xapic mode)
[Tue Dec  8 02:59:03 2026] APIC: eoi() replaced with hv_apic_eoi_write()
[Tue Dec  8 02:59:03 2026] APIC: read() replaced with hv_apic_read()
[Tue Dec  8 02:59:03 2026] APIC: write() replaced with hv_apic_write()
[Tue Dec  8 02:59:03 2026] APIC: icr_write() replaced with hv_apic_icr_write()
[Tue Dec  8 02:59:03 2026] APIC: icr_read() replaced with hv_apic_icr_read()
[Tue Dec  8 02:59:03 2026] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb957071a, max_idle_ns: 440795343561 ns
[Tue Dec  8 02:59:03 2026] Calibrating delay loop (skipped), value calculated using timer frequency.. 7186.59 BogoMIPS (lpj=14373180)
[Tue Dec  8 02:59:03 2026] x86/cpu: User Mode Instruction Prevention (UMIP) activated
[Tue Dec  8 02:59:03 2026] Last level iTLB entries: 4KB 1024, 2MB 1024, 4MB 512
[Tue Dec  8 02:59:03 2026] Last level dTLB entries: 4KB 2048, 2MB 2048, 4MB 1024, 1GB 0
[Tue Dec  8 02:59:03 2026] mitigations: Enabled attack vectors: user_kernel, user_user, guest_host, guest_guest, SMT mitigations: auto
[Tue Dec  8 02:59:03 2026] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
[Tue Dec  8 02:59:03 2026] Speculative Return Stack Overflow: IBPB-extending microcode not applied!
[Tue Dec  8 02:59:03 2026] Speculative Return Stack Overflow: WARNING: See https://kernel.org/doc/html/latest/admin-guide/hw-vuln/srso.html for mitigation options.
[Tue Dec  8 02:59:03 2026] Spectre V2 : Mitigation: Retpolines
[Tue Dec  8 02:59:03 2026] RETBleed: Mitigation: untrained return thunk
[Tue Dec  8 02:59:03 2026] Spectre V2 : Selecting STIBP always-on mode to complement retbleed mitigation
[Tue Dec  8 02:59:03 2026] Spectre V2 : User space: Mitigation: STIBP always-on protection
[Tue Dec  8 02:59:03 2026] Speculative Return Stack Overflow: Vulnerable: Safe RET, no microcode
[Tue Dec  8 02:59:03 2026] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
[Tue Dec  8 02:59:03 2026] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
[Tue Dec  8 02:59:03 2026] Spectre V2 : Enabling Speculation Barrier for firmware calls
[Tue Dec  8 02:59:03 2026] active return thunk: retbleed_return_thunk
[Tue Dec  8 02:59:03 2026] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
[Tue Dec  8 02:59:03 2026] active return thunk: srso_return_thunk
[Tue Dec  8 02:59:03 2026] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
[Tue Dec  8 02:59:03 2026] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[Tue Dec  8 02:59:03 2026] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[Tue Dec  8 02:59:03 2026] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[Tue Dec  8 02:59:03 2026] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
[Tue Dec  8 02:59:03 2026] Freeing SMP alternatives memory: 52K
[Tue Dec  8 02:59:03 2026] pid_max: default: 32768 minimum: 301
[Tue Dec  8 02:59:03 2026] LSM: initializing lsm=capability,landlock,yama,safesetid,selinux,bpf,ima
[Tue Dec  8 02:59:03 2026] landlock: Up and running.
[Tue Dec  8 02:59:03 2026] Yama: becoming mindful.
[Tue Dec  8 02:59:03 2026] SELinux:  Initializing.
[Tue Dec  8 02:59:03 2026] LSM support for eBPF active
[Tue Dec  8 02:59:03 2026] Mount-cache hash table entries: 16384 (order: 5, 131072 bytes, linear)
[Tue Dec  8 02:59:03 2026] Mountpoint-cache hash table entries: 16384 (order: 5, 131072 bytes, linear)
[Tue Dec  8 02:59:03 2026] smpboot: CPU0: AMD Ryzen 5 3600 6-Core Processor (family: 0x17, model: 0x71, stepping: 0x0)
[Tue Dec  8 02:59:03 2026] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
[Tue Dec  8 02:59:03 2026] ... version:                   0
[Tue Dec  8 02:59:03 2026] ... bit width:                 48
[Tue Dec  8 02:59:03 2026] ... generic counters:          6
[Tue Dec  8 02:59:03 2026] ... generic bitmap:            000000000000003f
[Tue Dec  8 02:59:03 2026] ... fixed-purpose counters:    0
[Tue Dec  8 02:59:03 2026] ... fixed-purpose bitmap:      0000000000000000
[Tue Dec  8 02:59:03 2026] ... value mask:                0000ffffffffffff
[Tue Dec  8 02:59:03 2026] ... max period:                00007fffffffffff
[Tue Dec  8 02:59:03 2026] ... global_ctrl mask:          000000000000003f
[Tue Dec  8 02:59:03 2026] signal: max sigframe size: 1776
[Tue Dec  8 02:59:03 2026] rcu: Hierarchical SRCU implementation.
[Tue Dec  8 02:59:03 2026] rcu: 	Max phase no-delay instances is 1000.
[Tue Dec  8 02:59:03 2026] Timer migration: 2 hierarchy levels; 8 children per group; 2 crossnode level
[Tue Dec  8 02:59:03 2026] smp: Bringing up secondary CPUs ...
[Tue Dec  8 02:59:03 2026] smpboot: x86: Booting SMP configuration:
[Tue Dec  8 02:59:03 2026] .... node  #0, CPUs:        #2  #4  #6  #8 #10  #1  #3  #5  #7  #9 #11
[Tue Dec  8 02:59:03 2026] Spectre V2 : Update user space SMT mitigation: STIBP always-on
[Tue Dec  8 02:59:03 2026] smp: Brought up 1 node, 12 CPUs
[Tue Dec  8 02:59:03 2026] smpboot: Total of 12 processors activated (86239.08 BogoMIPS)
[Tue Dec  8 02:59:03 2026] node 0 deferred pages initialised in 16ms
[Tue Dec  8 02:59:03 2026] Memory: 8077736K/8350332K available (18792K kernel code, 2626K rwdata, 13312K rodata, 4120K init, 3304K bss, 264048K reserved, 0K cma-reserved)
[Tue Dec  8 02:59:03 2026] devtmpfs: initialized
[Tue Dec  8 02:59:03 2026] x86/mm: Memory block size: 128MB
[Tue Dec  8 02:59:03 2026] posixtimers hash table entries: 8192 (order: 5, 131072 bytes, linear)
[Tue Dec  8 02:59:03 2026] futex hash table entries: 4096 (262144 bytes on 1 NUMA nodes, total 256 KiB, linear).
[Tue Dec  8 02:59:03 2026] pinctrl core: initialized pinctrl subsystem
[Tue Dec  8 02:59:03 2026] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[Tue Dec  8 02:59:03 2026] audit: initializing netlink subsys (disabled)
[Tue Dec  8 02:59:03 2026] audit: type=2000 audit(1796698743.048:1): state=initialized audit_enabled=0 res=1
[Tue Dec  8 02:59:03 2026] thermal_sys: Registered thermal governor 'step_wise'
[Tue Dec  8 02:59:03 2026] thermal_sys: Registered thermal governor 'user_space'
[Tue Dec  8 02:59:03 2026] cpuidle: using governor ladder
[Tue Dec  8 02:59:03 2026] cpuidle: using governor menu
[Tue Dec  8 02:59:03 2026] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[Tue Dec  8 02:59:03 2026] dca service started, version 1.12.1
[Tue Dec  8 02:59:03 2026] PCI: Fatal: No config space access function found
[Tue Dec  8 02:59:03 2026] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
[Tue Dec  8 02:59:03 2026] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[Tue Dec  8 02:59:03 2026] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[Tue Dec  8 02:59:03 2026] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[Tue Dec  8 02:59:03 2026] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
[Tue Dec  8 02:59:03 2026] ACPI: Added _OSI(Module Device)
[Tue Dec  8 02:59:03 2026] ACPI: Added _OSI(Processor Device)
[Tue Dec  8 02:59:03 2026] ACPI: Added _OSI(Processor Aggregator Device)
[Tue Dec  8 02:59:03 2026] ACPI: 1 ACPI AML tables successfully acquired and loaded
[Tue Dec  8 02:59:03 2026] ACPI: Interpreter enabled
[Tue Dec  8 02:59:03 2026] ACPI: PM: (supports S0 S5)
[Tue Dec  8 02:59:03 2026] ACPI: Using IOAPIC for interrupt routing
[Tue Dec  8 02:59:03 2026] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
[Tue Dec  8 02:59:03 2026] PCI: Using E820 reservations for host bridge windows
[Tue Dec  8 02:59:03 2026] ACPI: Enabled 1 GPEs in block 00 to 0F
[Tue Dec  8 02:59:03 2026] iommu: Default domain type: Translated
[Tue Dec  8 02:59:03 2026] iommu: DMA domain TLB invalidation policy: lazy mode
[Tue Dec  8 02:59:03 2026] SCSI subsystem initialized
[Tue Dec  8 02:59:03 2026] pps_core: LinuxPPS API ver. 1 registered
[Tue Dec  8 02:59:03 2026] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
[Tue Dec  8 02:59:03 2026] PTP clock support registered
[Tue Dec  8 02:59:03 2026] hv_vmbus: Vmbus version:5.3
[Tue Dec  8 02:59:03 2026] hv_vmbus: Unknown GUID: 6e382d18-3336-4f4b-acc4-2b7703d4df4a
[Tue Dec  8 02:59:03 2026] hv_vmbus: Unknown GUID: dde9cbc0-5060-4436-9448-ea1254a5d177
[Tue Dec  8 02:59:03 2026] NetLabel: Initializing
[Tue Dec  8 02:59:03 2026] NetLabel:  domain hash size = 128
[Tue Dec  8 02:59:03 2026] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
[Tue Dec  8 02:59:03 2026] NetLabel:  unlabeled traffic allowed by default
[Tue Dec  8 02:59:03 2026] PCI: Using ACPI for IRQ routing
[Tue Dec  8 02:59:03 2026] PCI: System does not support PCI
[Tue Dec  8 02:59:03 2026] vgaarb: loaded
[Tue Dec  8 02:59:03 2026] clocksource: Switched to clocksource tsc-early
[Tue Dec  8 02:59:03 2026] VFS: Disk quotas dquot_6.6.0
[Tue Dec  8 02:59:03 2026] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
[Tue Dec  8 02:59:03 2026] netfs: FS-Cache loaded
[Tue Dec  8 02:59:03 2026] pnp: PnP ACPI init
[Tue Dec  8 02:59:03 2026] pnp: PnP ACPI: found 0 devices
[Tue Dec  8 02:59:03 2026] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
[Tue Dec  8 02:59:03 2026] NET: Registered PF_INET protocol family
[Tue Dec  8 02:59:03 2026] IP idents hash table entries: 131072 (order: 8, 1048576 bytes, linear)
[Tue Dec  8 02:59:03 2026] tcp_listen_portaddr_hash hash table entries: 4096 (order: 4, 65536 bytes, linear)
[Tue Dec  8 02:59:03 2026] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[Tue Dec  8 02:59:03 2026] TCP established hash table entries: 65536 (order: 7, 524288 bytes, linear)
[Tue Dec  8 02:59:03 2026] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes, linear)
[Tue Dec  8 02:59:03 2026] TCP: Hash tables configured (established 65536 bind 65536)
[Tue Dec  8 02:59:03 2026] UDP hash table entries: 4096 (order: 6, 262144 bytes, linear)
[Tue Dec  8 02:59:03 2026] UDP-Lite hash table entries: 4096 (order: 6, 262144 bytes, linear)
[Tue Dec  8 02:59:03 2026] NET: Registered PF_UNIX/PF_LOCAL protocol family
[Tue Dec  8 02:59:03 2026] NET: Registered PF_XDP protocol family
[Tue Dec  8 02:59:03 2026] PCI: CLS 0 bytes, default 64
[Tue Dec  8 02:59:03 2026] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[Tue Dec  8 02:59:03 2026] software IO TLB: mapped [mem 0x00000000f4000000-0x00000000f8000000] (64MB)
[Tue Dec  8 02:59:03 2026] Trying to unpack rootfs image as initramfs...
[Tue Dec  8 02:59:03 2026] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb957071a, max_idle_ns: 440795343561 ns
[Tue Dec  8 02:59:03 2026] clocksource: Switched to clocksource tsc
[Tue Dec  8 02:59:03 2026] Initialise system trusted keyrings
[Tue Dec  8 02:59:03 2026] Key type blacklist registered
[Tue Dec  8 02:59:03 2026] workingset: timestamp_bits=36 max_order=21 bucket_order=0
[Tue Dec  8 02:59:03 2026] squashfs: version 4.0 (2009/01/31) Phillip Lougher
[Tue Dec  8 02:59:03 2026] fuse: init (API version 7.45)
[Tue Dec  8 02:59:03 2026] Freeing initrd memory: 3412K
[Tue Dec  8 02:59:03 2026] SGI XFS with ACLs, security attributes, realtime, verbose warnings, quota, no debug enabled
[Tue Dec  8 02:59:03 2026] 9p: Installing v9fs 9p2000 file system support
[Tue Dec  8 02:59:03 2026] cryptd: max_cpu_qlen set to 1000
[Tue Dec  8 02:59:04 2026] Key type asymmetric registered
[Tue Dec  8 02:59:04 2026] Asymmetric key parser 'x509' registered
[Tue Dec  8 02:59:04 2026] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 244)
[Tue Dec  8 02:59:04 2026] io scheduler mq-deadline registered
[Tue Dec  8 02:59:04 2026] io scheduler kyber registered
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_pci
[Tue Dec  8 02:59:04 2026] hv_pci c4b741f5-5582-4c98-8f8b-2e082933c396: PCI VMBus probing: Using version 0x10004
[Tue Dec  8 02:59:04 2026] hv_pci c4b741f5-5582-4c98-8f8b-2e082933c396: PCI host bridge to bus 5582:00
[Tue Dec  8 02:59:04 2026] pci_bus 5582:00: root bus resource [mem 0x9ffe00000-0x9ffe02fff window]
[Tue Dec  8 02:59:04 2026] pci_bus 5582:00: No busn resource found for root bus, will use [bus 00-ff]
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: [1af4:1043] type 00 class 0x010000 conventional PCI endpoint
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 0 [mem 0x9ffe00000-0x9ffe00fff 64bit]
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 2 [mem 0x9ffe01000-0x9ffe01fff 64bit]
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 4 [mem 0x9ffe02000-0x9ffe02fff 64bit]
[Tue Dec  8 02:59:04 2026] pci_bus 5582:00: busn_res: [bus 00-ff] end is updated to 00
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 0 [mem 0x9ffe00000-0x9ffe00fff 64bit]: assigned
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 2 [mem 0x9ffe01000-0x9ffe01fff 64bit]: assigned
[Tue Dec  8 02:59:04 2026] pci 5582:00:00.0: BAR 4 [mem 0x9ffe02000-0x9ffe02fff 64bit]: assigned
[Tue Dec  8 02:59:04 2026] hv_pci 6e374fd6-2d31-4b0d-9841-3892fff9fd54: PCI VMBus probing: Using version 0x10004
[Tue Dec  8 02:59:04 2026] hv_pci 6e374fd6-2d31-4b0d-9841-3892fff9fd54: PCI host bridge to bus 2d31:00
[Tue Dec  8 02:59:04 2026] pci_bus 2d31:00: No busn resource found for root bus, will use [bus 00-ff]
[Tue Dec  8 02:59:04 2026] pci 2d31:00:00.0: [1414:008e] type 00 class 0x030200 conventional PCI endpoint
[Tue Dec  8 02:59:04 2026] pci_bus 2d31:00: busn_res: [bus 00-ff] end is updated to 00
[Tue Dec  8 02:59:04 2026] ioatdma: Intel(R) QuickData Technology Driver 5.00
[Tue Dec  8 02:59:04 2026] virtio-pci 5582:00:00.0: enabling device (0000 -> 0002)
[Tue Dec  8 02:59:04 2026] Serial: 8250/16550 driver, 8 ports, IRQ sharing enabled
[Tue Dec  8 02:59:04 2026] ACPI: bus type drm_connector registered
[Tue Dec  8 02:59:04 2026] [drm] Initialized vgem 1.0.0 for vgem on minor 0
[Tue Dec  8 02:59:04 2026] printk: legacy console [hvc0] enabled
[Tue Dec  8 02:59:04 2026] brd: module loaded
[Tue Dec  8 02:59:04 2026] loop: module loaded
[Tue Dec  8 02:59:04 2026] Loading iSCSI transport class v2.0-870.
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_storvsc
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_netvsc
[Tue Dec  8 02:59:04 2026] i8042: PNP: No PS/2 controller found.
[Tue Dec  8 02:59:04 2026] scsi host0: storvsc_host_t
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hyperv_keyboard
[Tue Dec  8 02:59:04 2026] rtc_cmos PNP0B00:00: RTC can wake from S4
[Tue Dec  8 02:59:04 2026] rtc_cmos PNP0B00:00: registered as rtc0
[Tue Dec  8 02:59:04 2026] scsi 0:0:0:0: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
[Tue Dec  8 02:59:04 2026] rtc_cmos PNP0B00:00: setting system clock to 2026-12-08T02:59:03 UTC (1796698743)
[Tue Dec  8 02:59:04 2026] rtc_cmos PNP0B00:00: alarms up to one month, 114 bytes nvram
[Tue Dec  8 02:59:04 2026] device-mapper: core: CONFIG_IMA_DISABLE_HTABLE is disabled. Duplicate IMA measurements will not be recorded in the IMA log.
[Tue Dec  8 02:59:04 2026] device-mapper: uevent: version 1.0.3
[Tue Dec  8 02:59:04 2026] scsi 0:0:0:1: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
[Tue Dec  8 02:59:04 2026] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
[Tue Dec  8 02:59:04 2026] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
[Tue Dec  8 02:59:04 2026] hv_utils: Registering HyperV Utility Driver
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_utils
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_balloon
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver dxgkrnl
[Tue Dec  8 02:59:04 2026] hv_utils: TimeSync IC version 4.0
[Tue Dec  8 02:59:04 2026] hv_balloon: Using Dynamic Memory protocol version 2.0
[Tue Dec  8 02:59:04 2026] Free page reporting enabled
[Tue Dec  8 02:59:04 2026] hv_balloon: Cold memory discard hint enabled with order 5
[Tue Dec  8 02:59:04 2026] drop_monitor: Initializing network drop monitor service
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: Attached scsi generic sg0 type 0
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: [sda] 1480544 512-byte logical blocks: (758 MB/723 MiB)
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: Attached scsi generic sg1 type 0
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: [sda] Write Protect is on
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: [sdb] 199456 512-byte logical blocks: (102 MB/97.4 MiB)
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: [sdb] Write Protect is on
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: [sdb] Mode Sense: 0f 00 80 00
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: [sdb] Write cache: disabled, read cache: enabled, doesn't support DPO or FUA
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: [sda] Mode Sense: 0f 00 80 00
[Tue Dec  8 02:59:04 2026] NET: Registered PF_INET6 protocol family
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: [sda] Write cache: disabled, read cache: enabled, doesn't support DPO or FUA
[Tue Dec  8 02:59:04 2026] Segment Routing with IPv6
[Tue Dec  8 02:59:04 2026] In-situ OAM (IOAM) with IPv6
[Tue Dec  8 02:59:04 2026] NET: Registered PF_PACKET protocol family
[Tue Dec  8 02:59:04 2026] 9pnet: Installing 9P2000 support
[Tue Dec  8 02:59:04 2026] NET: Registered PF_VSOCK protocol family
[Tue Dec  8 02:59:04 2026] hv_vmbus: registering driver hv_sock
[Tue Dec  8 02:59:04 2026] IPI shorthand broadcast: enabled
[Tue Dec  8 02:59:04 2026] sched_clock: Marking stable (508007631, 651864)->(543631504, -34972009)
[Tue Dec  8 02:59:04 2026] registered taskstats version 1
[Tue Dec  8 02:59:04 2026] Loading compiled-in X.509 certificates
[Tue Dec  8 02:59:04 2026] Demotion targets for Node 0: null
[Tue Dec  8 02:59:04 2026] ima: No TPM chip found, activating TPM-bypass!
[Tue Dec  8 02:59:04 2026] ima: Allocated hash algorithm: sha256
[Tue Dec  8 02:59:04 2026] ima: No architecture policies found
[Tue Dec  8 02:59:04 2026] RAS: Correctable Errors collector initialized.
[Tue Dec  8 02:59:04 2026] clk: Disabling unused clocks
[Tue Dec  8 02:59:04 2026] sd 0:0:0:0: [sda] Attached SCSI disk
[Tue Dec  8 02:59:04 2026] sd 0:0:0:1: [sdb] Attached SCSI disk
[Tue Dec  8 02:59:04 2026] Freeing unused kernel image (initmem) memory: 4120K
[Tue Dec  8 02:59:04 2026] Write protecting the kernel read-only data: 34816k
[Tue Dec  8 02:59:04 2026] Freeing unused kernel image (text/rodata gap) memory: 1684K
[Tue Dec  8 02:59:04 2026] Freeing unused kernel image (rodata/data gap) memory: 1024K
[Tue Dec  8 02:59:04 2026] Run /init as init process
[Tue Dec  8 02:59:04 2026]   with arguments:
[Tue Dec  8 02:59:04 2026]     /init
[Tue Dec  8 02:59:04 2026]   with environment:
[Tue Dec  8 02:59:04 2026]     HOME=/
[Tue Dec  8 02:59:04 2026]     TERM=linux
[Tue Dec  8 02:59:04 2026]     WSL_ROOT_INIT=1
[Tue Dec  8 02:59:04 2026]     WSL_ENABLE_CRASH_DUMP=1
[Tue Dec  8 02:59:04 2026] WSL (1 - ): WSL version 3.0.5.0
[Tue Dec  8 02:59:04 2026] scsi 0:0:0:2: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: Attached scsi generic sg2 type 0
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] 4194312 512-byte logical blocks: (2.15 GB/2.00 GiB)
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] 4096-byte physical blocks
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] Write Protect is off
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] Mode Sense: 0f 00 00 00
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[Tue Dec  8 02:59:04 2026] WSL (1 - mini_init): WSL user cgroup created with memory.max=8257286144 (totalram=8290840576, reserved=33554432)
[Tue Dec  8 02:59:04 2026] WSL (1 - mini_init): WSL user cgroup cpu.max=1199000 100000 (nproc=12, reserved=1000us)
[Tue Dec  8 02:59:04 2026] sd 0:0:0:2: [sdc] Attached SCSI disk
[Tue Dec  8 02:59:04 2026] EXT4-fs (sda): mounted filesystem 00000000-0000-0000-0000-000000000000 ro without journal. Quota mode: none.
[Tue Dec  8 02:59:04 2026] EXT4-fs (sdb): mounted filesystem 00000000-0000-0000-0000-000000000000 ro without journal. Quota mode: none.
[Tue Dec  8 02:59:04 2026] tun: Universal TUN/TAP device driver, 1.6
[Tue Dec  8 02:59:04 2026] Adding 2097152k swap on /dev/sdc.  Priority:-2 extents:1 across:2097152k 
[Tue Dec  8 02:59:04 2026] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
[Tue Dec  8 02:59:04 2026] Bridge firewalling registered
[Tue Dec  8 02:59:04 2026] hv_netvsc fc232fd7-4443-4791-a539-deef713ec4d4 loopback0: renamed from eth1
[Tue Dec  8 02:59:05 2026] hv_pci d0e1cd18-9c63-48a6-9fa2-ac062b94c926: PCI VMBus probing: Using version 0x10004
[Tue Dec  8 02:59:05 2026] hv_pci d0e1cd18-9c63-48a6-9fa2-ac062b94c926: PCI host bridge to bus 9c63:00
[Tue Dec  8 02:59:05 2026] pci_bus 9c63:00: root bus resource [mem 0xc00000000-0xe00001fff window]
[Tue Dec  8 02:59:05 2026] pci_bus 9c63:00: No busn resource found for root bus, will use [bus 00-ff]
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: [1af4:105a] type 00 class 0x088000 conventional PCI endpoint
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 0 [mem 0xe00000000-0xe00000fff 64bit pref]
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 2 [mem 0xe00001000-0xe00001fff 64bit pref]
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 4 [mem 0xc00000000-0xdffffffff 64bit pref]
[Tue Dec  8 02:59:05 2026] pci_bus 9c63:00: busn_res: [bus 00-ff] end is updated to 00
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 4 [mem 0xc00000000-0xdffffffff 64bit pref]: assigned
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 0 [mem 0xe00000000-0xe00000fff 64bit pref]: assigned
[Tue Dec  8 02:59:05 2026] pci 9c63:00:00.0: BAR 2 [mem 0xe00001000-0xe00001fff 64bit pref]: assigned
[Tue Dec  8 02:59:05 2026] virtio-pci 9c63:00:00.0: enabling device (0000 -> 0002)
[Tue Dec  8 02:59:05 2026] virtiofs virtio1: discovered new tag: wslg
[Tue Dec  8 02:59:05 2026] virtiofs virtio1: Cache len: 0x200000000 @ 0xc00000000
[Tue Dec  8 02:59:05 2026] scsi 0:0:0:3: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: Attached scsi generic sg3 type 0
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] 536870912 512-byte logical blocks: (275 GB/256 GiB)
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] 4096-byte physical blocks
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] Write Protect is off
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] Mode Sense: 0f 00 00 00
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[Tue Dec  8 02:59:05 2026] sd 0:0:0:3: [sdd] Attached SCSI disk
[Tue Dec  8 02:59:05 2026] EXT4-fs (sdd): mounted filesystem 3255683f-53a2-4fdf-91cf-b4c1041e2a62 r/w with ordered data mode. Quota mode: none.
[Tue Dec  8 02:59:05 2026] WSL (1 - init(Alpine)) ERROR: ConfigApplyWindowsLibPath:2200: open /etc/ld.so.conf.d/ld.wsl.conf failed 2
[Tue Dec  8 02:59:06 2026] process 'python/cpython-3.12.12-linux-x86_64-musl/bin/python3.12' started with executable stack
[Tue Dec  8 02:59:06 2026] misc dxg: dxgk: dxgkio_is_feature_enabled: Ioctl failed: -22
[Tue Dec  8 02:59:06 2026] misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -22
[Tue Dec  8 02:59:06 2026] misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -22
[Tue Dec  8 02:59:06 2026] misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -22
[Tue Dec  8 02:59:06 2026] misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -2
[Tue Dec  8 02:59:06 2026] TCP: eth0: Driver has suspect GRO implementation, TCP performance may be compromised.
[Tue Dec  8 02:59:10 2026] WSL (160) ERROR: CheckConnection: getaddrinfo() failed: -5
[Tue Dec  8 02:59:10 2026] WSL (160) ERROR: CheckConnection: getaddrinfo() failed: -5
[Tue Dec  8 02:59:10 2026] WSL (160) ERROR: CheckConnection: connect() failed: 101
[Tue Dec  8 02:59:52 2026] hv_balloon: Max. dynamic memory size: 8156 MB
[Tue Dec  8 03:01:54 2026] MemoryReclaim (161): drop_caches: 3
[Tue Dec  8 03:06:35 2026] MemoryReclaim (161): drop_caches: 3
[Tue Dec  8 03:08:45 2026] MemoryReclaim (161): drop_caches: 3
```
