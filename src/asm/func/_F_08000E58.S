.file "_F_08000E58.S"
.thumb
F_08000E58:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    bl	F_080DC4A4
    ldr	r0, =ScreenWork
    bl	F_080E137C
    bl	BgResetOffsets
    bl	F_080E2584
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
