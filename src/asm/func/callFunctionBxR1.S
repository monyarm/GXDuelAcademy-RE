.file "callFunctionBxR1.S"
.thumb
CallFunctionBxR1:
    bx	r1
    .hword 0x46C0   @ nop	@ (mov r8, r8)
