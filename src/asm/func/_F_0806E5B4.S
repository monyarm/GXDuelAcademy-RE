.file "_F_0806E5B4.S"
.thumb
F_0806E5B4:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldr	r7, =card_number_to_id
    movs	r1, #11
    add	r6, r0, #0
    mul	r6, r1
.L_loop:
    add	r0, r4, r6
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_LEVIA_DRAGON_DAEDALUS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r0, r3, #0
    movs	r1, #1
    movs	r2, #255
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
