.file "_F_0806F418.S"
.thumb
F_0806F418:
    push	{r4, r5, lr}
    ldr	r4, =MonsterRecord
    add	r5, r4, #0
    add	r5, #94
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r4, #2]
    ldrb	r2, [r4, #3]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    lsr	r2, r2, #1
    movs	r3, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldrb	r3, [r4, #5]
    lsl	r2, r3, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    orr	r1, r2
    movs	r2, #4
    and	r2, r3
    orr	r1, r2
    bl	F_080188AC
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #31
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x0000803B
.L_skip_7:
    ldrb	r1, [r4, #2]
    add	r0, r2, #0
    movs	r2, #8
    bl	DrawDialogueNumber
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080185D4
    b	.L_skip_8
.L_skip_5:
    ldrb	r1, [r4, #2]
    movs	r0, #85
    movs	r2, #1
    bl	DrawDialogueNumber
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrb	r3, [r4, #3]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #2]
    ldrb	r3, [r5, #0]
    lsl	r2, r3, #26
    lsr	r2, r2, #28
    add	r3, r4, #0
    add	r3, #92
    ldrh	r3, [r3, #0]
    bl	F_0806CE2C
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #0
    b	.L_return
.L_skip_9:
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_8:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
