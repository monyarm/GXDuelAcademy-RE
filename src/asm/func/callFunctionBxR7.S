.file "callFunctionBxR7.S"
.thumb
CallFunctionBxR7:
    bx	r7
    .hword 0x46C0   @ nop	@ (mov r8, r8)
