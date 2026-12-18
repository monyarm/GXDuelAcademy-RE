.file "effectGainAtkPerDestroyed.S"
.thumb
EffectGainAtkPerDestroyed:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #64
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008040
.L_skip_2:
    lsr	r1, r5, #24
    add	r0, r2, #0
    bl	F_08022084
    add	r0, r4, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008001
.L_skip_3:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
