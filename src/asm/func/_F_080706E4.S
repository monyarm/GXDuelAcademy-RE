.file "_F_080706E4.S"
.thumb
F_080706E4:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r5, =Duelist
    ldr	r0, =0x0000566A
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    cmp	r4, #0
    beq	.L_skip_7
    ldr	r2, =0x00005669
    add	r1, r5, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_7:
    ldr	r0, =str_select_opponents_monster_to_offer
    bl	AskQuestion
    b	.L_skip_8
    .ltorg
.L_skip:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00005668
    add	r0, r5, r1
    ldrb	r3, [r0, #0]
    movs	r2, #255
    lsl	r2, r2, #8
    add	r1, r2, #0
    ldr	r0, =0x0000566C
    add	r2, r5, r0
    add	r0, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    cmp	r4, #0
    beq	.L_skip_9
    ldr	r0, =0x00008001
.L_skip_9:
    add	r1, r3, #0
    bl	QueueActionParam
.L_skip_8:
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =str_select_another_opponents_monster_to_off
    bl	AskQuestion
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00005668
    add	r0, r5, r1
    ldrb	r6, [r0, #0]
    ldr	r2, =0x0000566C
    add	r5, r5, r2
    ldrb	r0, [r5, #0]
    cmp	r6, r0
    beq	.L_skip_10
    movs	r0, #1
    cmp	r4, #0
    beq	.L_skip_11
    ldr	r0, =0x00008001
.L_skip_11:
    add	r1, r6, #0
    bl	QueueActionParam
    bl	CleanupCardActions
    ldrb	r0, [r5, #0]
    movs	r1, #1
    and	r4, r1
    lsl	r4, r4, #15
    movs	r1, #129
    orr	r4, r1
    ldr	r5, =DuelState
    ldr	r2, [r5, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	SendCardToGraveyard
    ldr	r2, [r5, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
