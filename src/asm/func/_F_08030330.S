.file "_F_08030330.S"
.thumb
F_08030330:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r3, r0, #20
    movs	r0, #192
    lsl	r0, r0, #12
    and	r0, r1
    lsr	r5, r0, #18
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r1, r1, #17
    cmp	r3, #21
    beq	.L_skip
    cmp	r3, #22
    beq	.L_skip_2
    ldr	r0, =CARD_DARK_PALADIN
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r2, r0
    bgt	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r1, #1
    bne	.L_skip_3
    movs	r0, #3
    b	.L_return
.L_skip_2:
    cmp	r1, #5
    beq	.L_skip_3
    b	.L_skip_6
.L_skip_5:
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r2, r0
    beq	.L_skip_3
    add	r0, #229
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_A_TEAM_TRAP_DISPOSAL_UNIT
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r2, r0
    bgt	.L_skip_8
    sub	r0, #113
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x00001906
.L_skip_7:
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r5, #1
    bne	.L_skip_9
    add	r0, r4, #0
    bl	IsFlipEffectMonster
    cmp	r0, #0
    beq	.L_skip_6
.L_skip_3:
    movs	r0, #2
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #1
    b	.L_return
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
