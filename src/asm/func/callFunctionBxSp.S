.file "callFunctionBxSp.S"
.thumb
CallFunctionBxSp:
    bx	sp
    .hword 0x46C0   @ nop	@ (mov r8, r8)
