.file "callFunctionBxR5.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR5:
.L__call_via_r5:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r5
F_080F23E6:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
