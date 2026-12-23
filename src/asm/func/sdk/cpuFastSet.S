.file "cpuFastSet.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
CpuFastSet:
    swi	12
.L_F_080F21FA:
    bx	lr
