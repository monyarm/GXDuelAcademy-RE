.file "conditionSpiritualWaterArtAoi.S"
.thumb
ConditionSpiritualWaterArtAoi:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r3, =PlayerDuelData
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r5, #0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r7, r3, r1
.L_loop_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_3
    add	r0, r4, #0
    movs	r1, #3
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
