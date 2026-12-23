.file "_F_080EA4D4.S"
.thumb
F_080EA4D4:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #249
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #18
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    bl	RunPuzzleScreen
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	InitPuzzleScreen
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0x4A04
    ldr	r1, =ScreenWork
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000
    lsl	r4, r2, #0
    lsl	r0, r0, #16
    .ltorg
