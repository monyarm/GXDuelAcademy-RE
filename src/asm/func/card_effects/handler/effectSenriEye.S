.file "effectSenriEye.S"
.thumb
EffectSenriEye:
    push	{r4, r5, lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r0, r1, #31
    movs	r3, #1
    sub	r0, r3, r0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =EffectContext
    ldr	r5, =0x000007C6
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    lsr	r0, r1, #31
    movs	r1, #100
    bl	F_0801ABD0
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    lsr	r0, r1, #31
    sub	r0, r3, r0
    mul	r0, r2
    add	r0, r0, r4
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	F_0800BB3C
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
