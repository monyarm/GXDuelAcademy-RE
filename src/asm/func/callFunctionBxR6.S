.file "callFunctionBxR6.S"
.thumb
CallFunctionBxR6:
    bx	r6
    .hword 0x46C0   @ nop	@ (mov r8, r8)
