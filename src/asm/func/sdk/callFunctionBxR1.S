.file "callFunctionBxR1.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR1:
_call_via_r1:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r1
.L_F_080F23D6:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
