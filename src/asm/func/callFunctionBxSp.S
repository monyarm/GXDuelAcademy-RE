.file "callFunctionBxSp.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxSp:
    bx	sp
    .hword 0x46C0   @ nop	@ (mov r8, r8)
