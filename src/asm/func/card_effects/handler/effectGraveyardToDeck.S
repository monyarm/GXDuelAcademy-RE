.file "effectGraveyardToDeck.S"
.thumb
EffectGraveyardToDeck:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    add	r7, r5, #0
    add	r7, #9
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r6, #127
.L_loop:
    add	r3, r7, r4
    ldrb	r1, [r3, #0]
    add	r0, r6, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    bne	.L_skip_2
    ldrb	r0, [r3, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
.L_skip_2:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    bl	ProcessCardActions
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008024
.L_skip_3:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
