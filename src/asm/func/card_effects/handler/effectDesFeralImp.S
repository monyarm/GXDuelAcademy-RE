.file "effectDesFeralImp.S"
.thumb
EffectDesFeralImp:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r7, #15
    ldrb	r2, [r6, #8]
    and	r7, r2
    cmp	r7, #1
    bne	.L_skip
    ldrb	r1, [r6, #9]
    add	r0, r6, #0
    bl	CanTargetDesFeralImp
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    ldr	r5, =PlayerDuelData
    ldrh	r2, [r6, #0]
    lsl	r4, r2, #23
    lsr	r3, r4, #24
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
    ldrb	r6, [r6, #0]
    and	r7, r6
    movs	r0, #36
    cmp	r7, #0
    beq	.L_skip_2
    ldr	r0, =0x00008024
.L_skip_2:
    bl	F_080220D4
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
