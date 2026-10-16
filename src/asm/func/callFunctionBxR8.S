.file "callFunctionBxR8.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR8:
    bx	r8
F_080F23F2:
    .hword 0x46C0   @ nop	@ (mov r8, r8)
