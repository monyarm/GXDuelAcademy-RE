.file "cardTypeClassifier.S"
.thumb
CardTypeClassifier:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r3, [r0, #0]
    movs	r5, #0
    movs	r4, #79
    ldr	r6, =card_type_category_lut
    add	r7, r6, #0
.L_loop:
    add	r0, r5, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r2, r0, #1
    lsl	r0, r2, #4
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    cmp	r1, r3
    bne	.L_skip
    add	r0, r2, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r5, #4
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_2
    add	r0, r5, #0
    b	.L_return
.L_skip_2:
    lsl	r0, r4, #4
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_3
    add	r0, r4, #0
    b	.L_return
.L_skip_3:
    cmp	r5, r4
    bne	.L_skip_4
    movs	r0, #1
    neg	r0, r0
    b	.L_return
.L_skip_4:
    cmp	r3, r1
    ble	.L_skip_5
    add	r5, r2, #0
.L_skip_5:
    cmp	r3, r1
    bge	.L_skip_6
    add	r4, r2, #0
.L_skip_6:
    add	r0, r5, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r2
    bne	.L_loop
    add	r5, r4, #0
    b	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    add	r2, r1, #0
    ldr	r0, =0x000010A8
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #149
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r0, =0x000010B3
    cmp	r2, r0
    beq	.L_skip_7
    ldr	r0, =0x00001228
    cmp	r2, r0
    bne	.L_skip_9
.L_skip_7:
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_9:
    movs	r0, #0
.L_return_2:
    bx	lr
