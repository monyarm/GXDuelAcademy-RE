.file "callFunctionBxR10.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR10:
.L__call_via_sl:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	sl
    .hword 0x46C0   @ nop	@ (mov r8, r8)
