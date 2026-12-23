.file "_F_0808BC38.S"
.thumb
F_0808BC38:
    push	{lr}
    ldr	r0, =REG_BG0VOFS
    ldr	r2, =ScreenWork
    ldrh	r1, [r2, #6]
    strh	r1, [r0, #0]
    add	r0, #12
    strh	r1, [r0, #0]
    movs	r0, #1
    ldrb	r2, [r2, #23]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	ScrollRunningText
.L_skip:
    ldr	r0, =ScreenWork
    ldrb	r3, [r0, #23]
    movs	r0, #6
    and	r0, r3
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PLTT + 0x2
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #4
    movs	r0, #1
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_2
    lsl	r0, r3, #29
    lsr	r0, r0, #30
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_return
    .ltorg
.L_skip_4:
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_return
.L_skip_5:
    ldr	r1, =0x0000043F
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =0x00007826
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =0x00002BC2
.L_skip_7:
    add	r0, r1, #0
    strh	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_2:
    strh	r1, [r2, #0]
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
