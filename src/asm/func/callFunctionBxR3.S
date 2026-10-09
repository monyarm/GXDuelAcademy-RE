.file "callFunctionBxR3.S"
.thumb
CallFunctionBxR3:
    bx	r3
    .hword 0x46C0   @ nop	@ (mov r8, r8)
