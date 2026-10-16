.file "callFunctionBxR7.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR7:
    bx	r7
    .hword 0x46C0   @ nop	@ (mov r8, r8)
