.file "_F_08099EF8.S"
.thumb
F_08099EF8:
    push	{r4, lr}
    ldr	r4, =DuelFieldState
    ldrh	r1, [r4, #10]
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =str_status
.ifdef REGION_JP
    ldr	r0, =0xFFFFF5FC
.else
    ldr	r0, =0xFFFFF6F4
.endif
    add	r2, r1, r0
.ifdef REGION_JP
    ldr	r0, =0x0000044E
.else
    ldr	r0, =0x00000406
.endif
    add	r3, r1, r0
    movs	r0, #0
    bl	AskMultiple
    ldrh	r0, [r4, #10]
    add	r0, #1
    strh	r0, [r4, #10]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_4
    movs	r0, #2
    strh	r0, [r4, #10]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r1, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_6
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_6:
    cmp	r2, #1
    beq	.L_skip_7
    cmp	r2, #1
    bgt	.L_skip_8
    cmp	r2, #0
    beq	.L_skip_9
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r2, #2
    beq	.L_skip_10
    b	.L_skip_4
.L_skip_9:
    ldr	r2, =DuelState
    movs	r0, #135
    lsl	r0, r0, #3
    add	r1, r2, r0
    movs	r0, #61
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #7
    b	.L_skip_11
    .ltorg
.L_skip_7:
    ldr	r2, =DuelState
    ldr	r3, =0x00000436
    add	r1, r2, r3
    movs	r0, #15
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #5
.L_skip_11:
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_10:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
