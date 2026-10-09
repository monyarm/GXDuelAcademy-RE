.file "callFunctionBxR10.S"
.thumb
CallFunctionBxR10:
    bx	sl
    .hword 0x46C0   @ nop	@ (mov r8, r8)
