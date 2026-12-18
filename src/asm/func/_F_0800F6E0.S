.file "_F_0800F6E0.S"
.thumb
F_0800F6E0:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldr	r5, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r4, r4, r0
    add	r6, r4, r5
    ldrh	r1, [r6, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_0806162C
    add	r2, r0, #0
    add	r5, #112
    add	r4, r4, r5
    ldr	r5, [r4, #0]
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    bne	.L_skip_2
    ldr	r1, =card_stats
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    beq	.L_skip
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =card_effect_table
    lsl	r1, r2, #3
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r0, #8
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    bne	.L_skip
.L_skip_3:
    movs	r5, #1
    neg	r5, r5
.L_skip:
    ldr	r0, =0xFFFBFFFF
    and	r5, r0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    beq	.L_skip_4
    ldr	r0, =CARD_SASUKE_SAMURAI
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_4:
    movs	r0, #128
    lsl	r0, r0, #11
    orr	r5, r0
.L_skip_5:
    add	r0, r7, #0
    bl	F_0800DC38
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =0xFFFDFFFF
    and	r5, r0
.L_skip_6:
    add	r0, r5, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
