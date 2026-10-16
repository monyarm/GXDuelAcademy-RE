.file "callFunctionBxR4.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR4:
    bx	r4
F_080F23E2:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
