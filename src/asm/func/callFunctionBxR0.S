.file "callFunctionBxR0.S"
.thumb
CallFunctionBxR0:
    bx	r0
    .hword 0x46C0   @ nop	@ (mov r8, r8)
