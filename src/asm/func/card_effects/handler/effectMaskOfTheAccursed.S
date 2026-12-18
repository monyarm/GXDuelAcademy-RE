.file "effectMaskOfTheAccursed.S"
.thumb
EffectMaskOfTheAccursed:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_7
    add	r0, r2, #0
    add	r1, r3, #0
    bl	EffectEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r6, =PlayerDuelData
    ldrh	r2, [r2, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r6
    add	r2, #60
    ldrb	r3, [r2, #0]
    add	r1, r3, #0
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r1, r3, #0
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r6
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
