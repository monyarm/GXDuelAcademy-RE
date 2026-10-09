.file "callFunctionBxR2.S"
.thumb
CallFunctionBxR2:
    bx	r2
    .hword 0x46C0   @ nop	@ (mov r8, r8)
