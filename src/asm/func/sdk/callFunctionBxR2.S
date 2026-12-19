.file "callFunctionBxR2.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR2:
.L__call_via_r2:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r2
    .hword 0x46C0   @ nop	@ (mov r8, r8)
