.file "callFunctionBxLr.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxLr:
    bx	lr
    .hword 0x46C0   @ nop	@ (mov r8, r8)
