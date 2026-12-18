.file "callFunctionBxSp.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxSp:
.L__call_via_sp:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	sp
    .hword 0x46C0   @ nop	@ (mov r8, r8)
