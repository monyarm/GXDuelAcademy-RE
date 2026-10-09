.file "callFunctionBxLr.S"
.thumb
CallFunctionBxLr:
    bx	lr
    .hword 0x46C0   @ nop	@ (mov r8, r8)
