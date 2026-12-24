.file "_F_080DC120.S"
.thumb
F_080DC120:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    ldr	r2, =0x000004A4
    mov	r8, r2
    add	r2, r0, r2
    ldrb	r1, [r2, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    cmp	r7, #0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r6, #0]
    movs	r5, #228
    lsl	r5, r5, #2
    add	r0, r0, r5
    strh	r7, [r0, #0]
    ldr	r2, =str_trade_04x_04d_04d_n - 0x4
    ldr	r0, =REG_SIOCNT
    ldrh	r1, [r0, #0]
    movs	r0, #48
    and	r0, r1
    lsr	r0, r0, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    ldr	r1, [r6, #0]
    add	r1, r1, r5
    movs	r2, #14
    bl	F_080DE47C
    ldr	r1, [r6, #0]
    ldr	r4, =0x000004A6
    add	r1, r1, r4
    strh	r0, [r1, #0]
    ldr	r1, [r6, #0]
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r3, #148
    lsl	r3, r3, #3
    add	r2, r1, r3
    add	r0, r1, r5
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #15
    and	r1, r0
    ldrh	r0, [r2, #0]
    cmp	r0, r1
    bne	.L_skip_6
    ldr	r0, =table_17F3B16
    bl	SendLinkRecord
    ldr	r0, [r6, #0]
    add	r0, r0, r4
    strh	r7, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r8
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    strh	r1, [r2, #0]
    ldr	r3, [r6, #0]
    add	r2, r3, r5
    ldrh	r0, [r2, #0]
    lsr	r1, r0, #8
    movs	r0, #240
    and	r1, r0
    cmp	r1, #176
    beq	.L_skip_8
    cmp	r1, #176
    bgt	.L_skip_9
    cmp	r1, #144
    beq	.L_skip_10
    cmp	r1, #144
    bgt	.L_skip_11
    cmp	r1, #128
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_11:
    cmp	r1, #160
    beq	.L_skip_14
    b	.L_skip_13
.L_skip_9:
    cmp	r1, #224
    beq	.L_skip_15
    cmp	r1, #224
    bgt	.L_skip_16
    cmp	r1, #208
    beq	.L_skip_17
    b	.L_skip_13
.L_skip_16:
    cmp	r1, #240
    beq	.L_skip_17
    b	.L_skip_13
.L_skip_15:
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r3, r1
    bl	SendLinkRecord
    ldr	r0, [r6, #0]
    ldr	r2, =0x000004A2
    add	r0, r0, r2
    strh	r7, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r8
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    bl	SendQueuedLinkRecord
    ldr	r2, =SysState
    movs	r0, #224
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0x000004A2
    add	r0, r0, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r1, [r2, #0]
    ldr	r2, =0x000004A4
    add	r1, r1, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r0, r2, #0
    bl	F_080DBD08
    ldr	r0, [r6, #0]
    ldr	r1, =0x000004A2
    add	r0, r0, r1
    strh	r7, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r8
    b	.L_skip_7
    .ltorg
.L_skip_10:
    add	r0, r2, #0
    bl	F_080DBD08
    ldr	r1, [r6, #0]
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, [r6, #0]
    ldr	r1, =0x000004A2
    add	r0, r0, r1
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r0, r2, #0
    bl	F_080DBD08
    ldr	r1, [r6, #0]
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, [r6, #0]
    ldr	r1, =0x000004A2
    add	r0, r0, r1
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =str_trade_04x_04d_04d_n
    ldrh	r1, [r2, #0]
    ldr	r4, =0x00000392
    add	r2, r3, r4
    ldrh	r2, [r2, #0]
    movs	r5, #229
    lsl	r5, r5, #2
    add	r3, r3, r5
    ldrh	r3, [r3, #0]
    bl	DebugPrintf
    bl	JustReturnsToo
    ldr	r0, [r6, #0]
    add	r4, r0, r4
    ldrh	r1, [r4, #0]
    ldr	r3, =0x0000082C
    add	r0, r0, r3
    strh	r1, [r0, #0]
    ldr	r0, [r6, #0]
    add	r5, r0, r5
    ldrh	r1, [r5, #0]
    ldr	r2, =0x0000082E
    add	r0, r0, r2
    strh	r1, [r0, #0]
    ldr	r0, [r6, #0]
    ldr	r3, =0x000004A2
    add	r0, r0, r3
.L_skip_19:
    strh	r7, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r8
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_13:
    ldr	r0, =table_17F3B24
    bl	SendLinkRecord
    b	.L_skip_20
    .ltorg
.L_skip_5:
    bl	SendQueuedLinkRecord
.L_skip_20:
    ldr	r0, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r3, r0, r1
    ldr	r0, [r3, #0]
    ldr	r2, =0x000004A2
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r0, [r3, #0]
    add	r1, r0, r2
    ldrh	r2, [r1, #0]
    cmp	r2, #240
    bls	.L_skip_21
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, [r3, #0]
    ldr	r0, =0x000004A4
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_21:
    ldr	r1, [r3, #0]
    ldr	r3, =0x000004A4
    add	r1, r1, r3
.L_skip_7:
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_18:
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
