.file "callFunctionBxR8.S"
.thumb
CallFunctionBxR8:
    bx	r8
F_080F23F2:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
