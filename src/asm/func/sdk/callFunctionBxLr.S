.file "callFunctionBxLr.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxLr:
.L__call_via_lr:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	lr
    .hword 0x46C0   @ nop	@ (mov r8, r8)
