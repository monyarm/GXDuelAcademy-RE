.file "_F_08074B2C.S"
.thumb
F_08074B2C:
    push	{r4, r5, r6, r7, lr}
    mov	ip, r0
    add	r5, r1, #0
    add	r6, r2, #0
    add	r7, r3, #0
    movs	r2, #0
    cmp	r2, r5
    bge	.L_skip
    mov	r1, ip
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, r6
    beq	.L_skip_2
    add	r1, #2
    add	r2, #1
    cmp	r2, r5
    blt	.L_loop
.L_skip:
    cmp	r7, #1
    beq	.L_skip_3
    cmp	r7, #8
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_3:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    blt	.L_skip_6
    cmp	r0, #4
    ble	.L_skip_5
    movs	r7, #2
    cmp	r0, #6
    ble	.L_skip_5
.L_skip_6:
    movs	r7, #3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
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
    ldr	r0, =CARD_CHAOS_SORCERER
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_8
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    blt	.L_skip_5
    add	r0, #33
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_5
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #25
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_8:
    movs	r7, #7
.L_skip_5:
    lsl	r2, r5, #1
    add	r2, ip
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    lsl	r0, r7, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    add	r5, #1
.L_skip_2:
    add	r0, r5, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
