.file "effectThestalosTheFirestormMonarch.S"
.thumb
EffectThestalosTheFirestormMonarch:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #120
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #0]
    lsl	r3, r4, #31
    lsr	r0, r3, #31
    movs	r4, #1
    sub	r0, r4, r0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r3, #31
    sub	r0, r4, r0
    movs	r1, #1
    movs	r2, #1
    bl	F_08026ADC
    movs	r0, #120
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =PlayerDuelData
    ldr	r1, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r3, r1
    ldrh	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    add	r0, r2, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    add	r1, r2, #0
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    movs	r2, #100
    mul	r1, r2
    bl	F_0801ABF0
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
