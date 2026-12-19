---
captured: "2026-12-19"
method: ./2026-12-19-004-livekernelreports-and-wer-report-dirs-newest-entries.sh
---

# LiveKernelReports and WER report dirs, newest entries

```sh
'bash' '-c' 'ls -la --time-style=+%F_%T /mnt/c/Windows/LiveKernelReports /mnt/c/Windows/LiveKernelReports/* 2>&1 | tail -40; echo ===; ls -lt --time-style=+%F_%T /mnt/c/ProgramData/Microsoft/Windows/WER/ReportArchive /mnt/c/ProgramData/Microsoft/Windows/WER/ReportQueue 2>&1 | head -30'
```

```
ls: cannot access '/mnt/c/Windows/LiveKernelReports/*': No such file or directory
ls: cannot open directory '/mnt/c/Windows/LiveKernelReports': Permission denied
===
/mnt/c/ProgramData/Microsoft/Windows/WER/ReportArchive:
total 0
d--x--x--x 1 bukzor bukzor 4096 2026-12-19_04:41:16 NonCritical_msedgewebview2se_8dc6769ba8a8b27c943251135095f2b727355676_00000000_6738cf86-0b76-456a-b783-35364aa03110
d--x--x--x 1 bukzor bukzor 4096 2026-12-19_02:48:34 NonCritical_Update;MoUpdateO_bfd29b63e93abceb620ad5781fbd3ddd6e44843_00000000_33bebdc0-c7c1-445a-be60-7eea12693c46
d--x--x--x 1 bukzor bukzor 4096 2026-12-15_15:15:09 NonCritical_Update;MoUpdateO_bfd29b63e93abceb620ad5781fbd3ddd6e44843_00000000_3cb21d5e-f727-41f2-a7e8-5b0df4fb57d4
d--x--x--x 1 bukzor bukzor 4096 2026-12-14_14:46:22 NonCritical_Update;_a01b891c96b63585b28ba89cd418cdbf5d7ba2_00000000_d3f57347-6571-4bfd-8759-5d51a7287249
d--x--x--x 1 bukzor bukzor 4096 2026-12-14_14:46:22 NonCritical_Update;_a01b891c96b63585b28ba89cd418cdbf5d7ba2_00000000_7bdd8345-1a57-4e44-bd3e-b74d563a696f
d--x--x--x 1 bukzor bukzor 4096 2026-12-11_15:19:31 NonCritical_Update;MoUpdateO_e8c155d4c084818b1c761153a9cc2af7c6bdf468_00000000_bac61a53-2131-4f44-a5bf-0ce1c7ee52a3
d--x--x--x 1 bukzor bukzor 4096 2026-12-11_14:50:08 NonCritical_msedgewebview2se_c11f634f5dee6d4ddd48de98dcfd0a62ac3a857_00000000_8ce5cbb9-adf4-4439-9363-484606377608
d--x--x--x 1 bukzor bukzor 4096 2026-12-09_00:34:16 NonCritical_Update;MoUpdateO_75992d3a7ffea957cf4e379f534aedfdf0ce8ea_00000000_6ed245ac-b1e9-463a-847f-6de6f3783b4f
d--x--x--x 1 bukzor bukzor 4096 2026-12-07_15:57:19 Critical_10.0.26100.10068_146bdf646a799c22e41d6e1967e1f59cd41a60_00000000_9e9778e7-a690-4ac0-9d68-edfd621629fc
d--x--x--x 1 bukzor bukzor 4096 2026-12-06_05:00:13 Critical_10.0.26100.10068_146bdf646a799c22e41d6e1967e1f59cd41a60_00000000_654b14e4-9403-42a7-86a2-2504a1c69e51
d--x--x--x 1 bukzor bukzor 4096 2026-12-05_21:46:10 NonCritical_Update;MoUpdateO_a432c4e4b388e95c559a6de7397108616a97123_00000000_13ae4992-2162-4cca-96d3-55a7fa40e820
d--x--x--x 1 bukzor bukzor 4096 2026-11-26_22:43:09 NonCritical_Update;MoUpdateO_75992d3a7ffea957cf4e379f534aedfdf0ce8ea_00000000_611f810a-2d06-4237-962d-58e441ac377d

/mnt/c/ProgramData/Microsoft/Windows/WER/ReportQueue:
total 0
d--x--x--x 1 bukzor bukzor 4096 2026-12-19_12:48:22 Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd
d--x--x--x 1 bukzor bukzor 4096 2026-12-19_12:48:22 Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522
```
