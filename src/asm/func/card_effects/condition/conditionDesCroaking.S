.file "conditionDesCroaking.S"
.thumb
ConditionDesCroaking:
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r0, r5
    mov	ip, r0
    ldr	r7, =card_number_to_id
.L_loop:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, ip
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r5
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_DES_FROG
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r4, #1
    cmp	r4, #2
    ble	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
