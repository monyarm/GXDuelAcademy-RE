.file "_F_08008C6C.S"
.thumb
F_08008C6C:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #128
    add	r1, r3, #0
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r5, r1, #31
    movs	r1, #127
    and	r3, r1
    lsr	r4, r0, #24
    movs	r0, #127
    and	r4, r0
    cmp	r3, #5
    beq	.L_skip
    cmp	r3, #5
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip
    b	.L_skip_3
.L_skip_2:
    cmp	r3, #10
    beq	.L_skip
    cmp	r3, #15
    bne	.L_skip_3
    ldr	r6, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r5, #0
    mul	r3, r0
    add	r1, r3, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bcs	.L_skip_3
    add	r0, r4, r3
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r2, =PlayerDuelData
    add	r0, r3, r4
    movs	r1, #11
    mul	r1, r5
    add	r0, r0, r1
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r2, r2, r1
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #255
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
