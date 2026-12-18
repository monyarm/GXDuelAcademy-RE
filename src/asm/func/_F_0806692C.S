.file "_F_0806692C.S"
.thumb
F_0806692C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r5, r1, #0
    add	r7, r2, #0
    mov	r8, r3
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    beq	.L_skip
    b	.L_return
.L_skip:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    add	r3, r1, #0
    cmp	r2, r0
    bne	.L_skip_2
    b	.L_return
.L_skip_2:
    cmp	r2, r0
    bgt	.L_skip_3
    ldr	r0, =0x00001472
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ORD_5935
    cmp	r2, r0
    bne	.L_skip_5
    b	.L_return
.L_skip_5:
    add	r0, #218
.L_skip_4:
    cmp	r2, r0
    bne	.L_skip_6
    b	.L_return
.L_skip_6:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NEEDLE_BURROWER
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_8
    sub	r0, #63
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #70
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_return
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_EMES_THE_INFINITY
    cmp	r1, r0
    ble	.L_skip_10
    b	.L_return
.L_skip_10:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_11
    b	.L_return
.L_skip_11:
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_13
    ldr	r0, =CARD_ABSORBING_KID_FROM_THE_SKY
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #200
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_ELEMENTAL_HERO_FLAME_WINGMAN
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #123
    cmp	r1, r0
    bne	.L_return
.L_skip_14:
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_return
.L_skip_8:
    lsl	r0, r6, #31
    movs	r2, #255
    and	r2, r5
    ldr	r1, =0x26600000
    orr	r1, r2
    orr	r0, r1
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    mov	r3, r8
    lsl	r2, r3, #16
    orr	r1, r2
    bl	F_080234F4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r7, =0x000018D0
    add	r0, r5, #0
    add	r1, r7, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    ble	.L_return
    movs	r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    ldr	r3, =PlayerDuelData
    mov	r8, r3
    add	r5, r7, #0
.L_loop:
    add	r0, r6, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	F_0800E6A0
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_15
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r5
    bne	.L_skip_15
    movs	r0, #87
    cmp	r6, #0
    beq	.L_skip_16
    ldr	r0, =0x00008057
.L_skip_16:
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    movs	r2, #1
    bl	DrawDialogueNumber
    b	.L_skip_17
    .ltorg
.L_skip_15:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
.L_skip_17:
    movs	r0, #1
    sub	r0, r0, r6
    ldr	r1, [sp, #28]
    bl	F_0801ABF0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
