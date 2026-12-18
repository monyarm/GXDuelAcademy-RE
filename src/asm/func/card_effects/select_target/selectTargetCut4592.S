.file "selectTargetCut4592.S"
.thumb
SelectTargetCut4592:
@ used only by cut card 4592 (Greenkappa); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r3, r0, #0
    movs	r0, #1
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r4, r0, r2
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #8]
    and	r0, r2
    strb	r0, [r3, #8]
    add	r0, r3, #0
    bl	ConditionCut4592
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
.L_skip:
    movs	r0, #1
    b	.L_return
.L_skip_8:
    ldr	r0, =str_select_1st_card_to_destroy
.L_loop:
    bl	AskQuestion
.L_loop_3:
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
.L_loop_2:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_5
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_9:
    ldr	r1, [pc, #4]
    add	r0, r3, #0
    movs	r2, #0
    b	.L_skip_10
    lsl	r2, r0, #0
    lsl	r2, r0, #0
.L_skip_6:
    ldr	r0, =str_select_2nd_card_to_destroy
    b	.L_loop
    .ltorg
.L_skip_7:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
    ldr	r1, =0x00020002
    add	r0, r3, #0
    movs	r2, #1
.L_skip_10:
    movs	r3, #0
    bl	F_080516E8
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
