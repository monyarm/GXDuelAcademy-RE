.file "callFunctionBxR4.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR4:
_call_via_r4:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r4
.L_F_080F23E2:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
