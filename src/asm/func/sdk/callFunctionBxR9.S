.file "callFunctionBxR9.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR9:
.L__call_via_r9:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r9
    .hword 0x46C0   @ nop	@ (mov r8, r8)
