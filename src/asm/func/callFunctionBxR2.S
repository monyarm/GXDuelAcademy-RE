.file "callFunctionBxR2.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR2:
    bx	r2
    .hword 0x46C0   @ nop	@ (mov r8, r8)
