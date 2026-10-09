.file "callFunctionBxR4.S"
.thumb
CallFunctionBxR4:
    bx	r4
    .hword 0x46C0   @ nop	@ (mov r8, r8)
