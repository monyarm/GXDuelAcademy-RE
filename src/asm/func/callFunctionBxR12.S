.file "callFunctionBxR12.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR12:
    bx	ip
    .hword 0x46C0   @ nop	@ (mov r8, r8)
