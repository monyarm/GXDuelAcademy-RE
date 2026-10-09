.file "callFunctionBxR11.S"
.thumb
CallFunctionBxR11:
    bx	fp
    .hword 0x46C0   @ nop	@ (mov r8, r8)
