.file "conditionBubbleShuffle.S"
.thumb
ConditionBubbleShuffle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r3, #0
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #31
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r1, r5
    mov	r8, r1
    add	r7, r0, #0
    ldr	r0, =card_number_to_id
    mov	ip, r0
.L_loop:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r8
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldr	r1, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    movs	r4, #1
.L_skip:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    cmp	r4, #0
    beq	.L_skip_2
    movs	r3, #0
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    lsl	r6, r7, #31
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r7, r5, r1
.L_loop_2:
    lsr	r1, r6, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #51
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #27
    cmp	r0, #0
    bge	.L_skip_3
    lsl	r0, r2, #26
    cmp	r0, #0
    blt	.L_skip_3
    movs	r4, #1
.L_skip_3:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_2
    cmp	r4, #0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
