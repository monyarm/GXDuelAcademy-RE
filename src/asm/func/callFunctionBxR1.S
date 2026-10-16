.file "callFunctionBxR1.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR1:
    bx	r1
F_080F23D6:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
