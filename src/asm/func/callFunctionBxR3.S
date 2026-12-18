.file "callFunctionBxR3.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR3:
.L__call_via_r3:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	r3
    .hword 0x46C0   @ nop	@ (mov r8, r8)
