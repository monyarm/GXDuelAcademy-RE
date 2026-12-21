.file "_F_080B6E78.S"
.thumb
F_080B6E78:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bhi	.L_skip
    cmp	r4, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #4
    neg	r0, r0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =card_stats
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    add	r5, r2, #0
    cmp	r0, #21
    beq	.L_skip_3
    cmp	r0, #22
    bne	.L_skip_4
    movs	r0, #2
    neg	r0, r0
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #3
    neg	r0, r0
    b	.L_return
.L_skip_4:
    add	r0, r4, #0
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r4, #0
    bl	F_080DD924
    ldr	r2, =card_stat_text
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrb	r1, [r1, #10]
    cmp	r1, #63
    bne	.L_skip_5
    movs	r0, #1
    neg	r0, r0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =card_stats
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    ldr	r0, =CardStats_def_MASK
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
