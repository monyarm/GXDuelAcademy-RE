.file "_F_08010814.S"
.thumb
F_08010814:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    cmp	r6, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    mov	ip, r0
    add	r3, r6, #0
    and	r3, r0
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r4, #128
    mov	r8, r4
    add	r0, r6, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r4
    mov	r4, r9
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    add	r4, r1, r2
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, ip
    and	r1, r0
    mov	sl, r2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_4
    cmp	r5, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r5, #2
    bgt	.L_skip_7
    cmp	r5, #1
    beq	.L_skip_8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r5, #3
    beq	.L_skip_9
    cmp	r5, #4
    bne	.L_skip_10
    b	.L_skip_6
.L_skip_10:
    b	.L_skip_2
.L_skip_8:
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    cmp	r0, #2
    bge	.L_skip_11
    b	.L_skip_6
.L_skip_11:
    cmp	r0, #4
    bgt	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    cmp	r0, #11
    bne	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    b	.L_skip_6
.L_skip_9:
    cmp	r7, #255
    bne	.L_skip_14
    b	.L_skip_6
.L_skip_14:
    ldr	r2, =card_number_to_id
    add	r0, r7, #0
    mov	r1, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    mov	r3, r8
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r4, r9
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    movs	r0, #189
    lsl	r0, r0, #5
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    sub	r0, #4
.L_loop:
    cmp	r2, r0
    beq	.L_skip_2
    b	.L_skip_6
    .ltorg
.L_skip_15:
    ldr	r0, =0x000017B8
    b	.L_loop
    .ltorg
.L_skip_4:
    ldr	r2, =card_stats
    ldrh	r4, [r4, #36]
    lsl	r3, r4, #17
    lsr	r0, r3, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    mov	r8, r2
    cmp	r0, #20
    bls	.L_skip_17
    ldr	r1, =card_number_to_id
    lsr	r0, r3, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    ldr	r0, =0x00001472
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_17
    add	r0, #218
.L_skip_19:
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_17:
    cmp	r7, #255
    beq	.L_skip_20
    movs	r5, #127
    add	r3, r7, #0
    and	r3, r5
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_20
    ldr	r2, =card_number_to_id
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r4, #128
    add	r0, r7, #0
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MAN_THRO_TRO
    add	r7, r2, #0
    cmp	r1, r0
    beq	.L_skip_21
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #251
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =0x000017E1
.L_skip_23:
    cmp	r1, r0
    beq	.L_skip_24
    b	.L_skip_20
    .ltorg
.L_skip_21:
    add	r1, r6, #0
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r6, r4
    asr	r1, r6, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, sl
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip_24:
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
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_DARK_MAGICIAN_OF_CHAOS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
.L_skip_6:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_20:
    bl	F_0802D130
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
