.file "cpuSet.S"
.thumb
CpuSet:
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
    swi	11
    bx	lr
