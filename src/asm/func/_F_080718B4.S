.file "_F_080718B4.S"
.thumb
F_080718B4:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r4, r1, #0
    ldrb	r3, [r4, #2]
    lsl	r0, r3, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldrh	r1, [r4, #2]
    lsr	r0, r1, #3
    ldrb	r4, [r4, #4]
    lsl	r1, r4, #13
    orr	r1, r0
    lsl	r1, r1, #11
    ldrh	r4, [r7, #2]
    lsr	r2, r4, #3
    ldrb	r4, [r7, #4]
    lsl	r0, r4, #13
    orr	r0, r2
    lsl	r0, r0, #11
    cmp	r1, r0
    bgt	.L_skip_7
    ldrb	r7, [r7, #2]
    lsl	r0, r7, #31
    cmp	r0, #0
    bne	.L_skip_4
    lsl	r0, r3, #31
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_7:
    movs	r0, #1
    b	.L_return
.L_skip:
    ldrb	r1, [r7, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r0, #0
    blt	.L_skip_8
    cmp	r0, #3
    bgt	.L_skip_8
    cmp	r0, #2
    bge	.L_skip_7
.L_skip_8:
    ldrh	r2, [r4, #2]
    lsr	r0, r2, #3
    ldrb	r3, [r4, #4]
    lsl	r1, r3, #13
    orr	r1, r0
    lsl	r1, r1, #11
    ldrh	r0, [r7, #2]
    lsr	r2, r0, #3
    ldrb	r3, [r7, #4]
    lsl	r0, r3, #13
    orr	r0, r2
    lsl	r0, r0, #11
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r5, =PlayerDuelData
    ldrb	r4, [r4, #0]
    movs	r2, #127
    add	r0, r2, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r1, #128
    add	r0, r1, #0
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r3, r3, r0
    add	r5, #40
    add	r3, r3, r5
    ldrb	r4, [r7, #0]
    and	r2, r4
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    and	r1, r4
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r1, [r3, #0]
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_4
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldrb	r1, [r7, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    cmp	r0, #2
    bne	.L_skip_4
    b	.L_skip_9
.L_skip_6:
    ldrb	r1, [r7, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    cmp	r0, #3
    bgt	.L_skip_4
    cmp	r0, #2
    blt	.L_skip_4
.L_skip_9:
    ldrh	r2, [r4, #2]
    lsr	r0, r2, #3
    ldrb	r4, [r4, #4]
    lsl	r1, r4, #13
    orr	r1, r0
    lsl	r1, r1, #11
    ldrh	r3, [r7, #2]
    lsr	r2, r3, #3
    ldrb	r7, [r7, #4]
    lsl	r0, r7, #13
    orr	r0, r2
    lsl	r0, r0, #11
    cmp	r1, r0
    bgt	.L_skip_7
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
