.file "canTargetInfernoFireBlast.S"
.thumb
CanTargetInfernoFireBlast:
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r6, r1, #0
    ldr	r5, =PlayerDuelData
    movs	r1, #127
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r4, #128
    add	r1, r6, #0
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    and	r0, r4
    cmp	r1, r0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip
    add	r0, r6, #0
    movs	r1, #12
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
