.file "_F_08099FE4.S"
.thumb
    push	{lr}
    ldr	r2, =DuelFieldState
    ldrh	r1, [r2, #10]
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
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005631
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #9
    bhi	.L_skip_6
    ldr	r1, =str_start_over
    ldr	r0, =0x00000DB4
    add	r2, r1, r0
    add	r3, r1, #0
    add	r3, #66
    movs	r0, #0
    bl	AskMultiple
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =str_surrender_2
    ldr	r0, =0xFFFFF28E
    add	r2, r1, r0
    movs	r0, #0
    bl	AskBinaryQuestion
.L_skip_7:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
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
    strh	r0, [r2, #10]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x00005631
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #9
    bhi	.L_skip_8
    cmp	r1, #1
    beq	.L_skip_9
    cmp	r1, #1
    bgt	.L_skip_10
    cmp	r1, #0
    beq	.L_skip_11
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r1, #2
    beq	.L_skip_12
    b	.L_skip_4
.L_skip_11:
    bl	F_08005E0C
.L_skip_12:
    movs	r0, #1
    b	.L_return
.L_skip_8:
    cmp	r1, #0
    beq	.L_skip_12
    cmp	r1, #1
    bne	.L_skip_4
.L_skip_9:
    bl	F_08005F40
    b	.L_skip_12
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
F_0809A0C8:
    push	{r4, lr}
    movs	r4, #0
    ldr	r1, =DuelFieldState
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    bl	F_08093678
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #3
    ldrh	r0, [r0, #0]
    and	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r4, r0, #31
.L_skip_13:
    bl	F_08006210
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
