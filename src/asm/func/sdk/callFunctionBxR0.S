.file "callFunctionBxR0.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR0:
.L__call_via_r0:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r0
    .hword 0x46C0   @ nop	@ (mov r8, r8)
