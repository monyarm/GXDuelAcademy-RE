.file "callFunctionBxR9.S"
.thumb
CallFunctionBxR9:
    bx	r9
    .hword 0x46C0   @ nop	@ (mov r8, r8)
