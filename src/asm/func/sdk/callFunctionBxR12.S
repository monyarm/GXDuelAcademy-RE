.file "callFunctionBxR12.S"
.thumb
@ stays asm: libgcc lib1funcs.asm _call_via_rX
CallFunctionBxR12:
.L__call_via_ip:   @ libgcc name, what agbcc calls for a call through a pointer
    bx	ip
    .hword 0x46C0   @ nop	@ (mov r8, r8)
