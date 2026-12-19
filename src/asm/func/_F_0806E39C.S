.file "_F_0806E39C.S"
.thumb
F_0806E39C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    bl	F_08011228
    ldr	r1, =CARD_THE_SANCTUARY_IN_THE_SKY
    cmp	r0, r1
    beq	.L_skip
    b	.L_skip_2
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =card_number_to_id
    mov	r8, r0
.L_loop_2:
    movs	r0, #11
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r4, r0, r6
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_WARRIOR_OF_ZERA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_3
    add	r0, r3, #0
    movs	r1, #1
    movs	r2, #255
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_loop
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
