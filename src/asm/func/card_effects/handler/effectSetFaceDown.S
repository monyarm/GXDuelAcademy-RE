.file "effectSetFaceDown.S"
.thumb
EffectSetFaceDown:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_30
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_30
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_31
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_30:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
