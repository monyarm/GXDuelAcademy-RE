.file "effectCut5044.S"
.thumb
EffectCut5044:
@ used only by cut card 5044 (Rigorous Reaver); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r3, r0, #0
    ldrb	r2, [r3, #1]
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip
    cmp	r0, #4
    beq	.L_skip_2
.L_loop:
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #8
    ldrb	r1, [r3, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    bne	.L_loop
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r3, #0]
    lsl	r3, r3, #31
    lsr	r1, r3, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_4
    lsr	r0, r3, #31
    movs	r1, #1
    movs	r2, #0
    movs	r3, #0
    bl	F_08026A3C
.L_skip_4:
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r3, #0]
    lsl	r3, r3, #31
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
    beq	.L_skip_5
    lsr	r0, r3, #31
    sub	r0, r4, r0
    movs	r1, #1
    movs	r2, #0
    movs	r3, #1
    bl	F_08026A3C
.L_skip_5:
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r3, #0
    bl	EffectSlateWarrior
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
