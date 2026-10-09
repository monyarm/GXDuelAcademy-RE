.file "callFunctionBxR12.S"
.thumb
CallFunctionBxR12:
    bx	ip
    .hword 0x46C0   @ nop	@ (mov r8, r8)
