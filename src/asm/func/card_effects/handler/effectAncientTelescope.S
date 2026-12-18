.file "effectAncientTelescope.S"
.thumb
EffectAncientTelescope:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r4, =PlayerDuelData
    mov	r0, r8
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_2
    add	r7, r4, #0
    movs	r6, #1
    add	r4, r3, #0
.L_loop:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    mul	r0, r4
    add	r0, r5, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r5, #1
    mov	r0, r8
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    mul	r0, r4
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_2
    cmp	r5, #4
    ble	.L_loop
.L_skip_2:
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r5, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
