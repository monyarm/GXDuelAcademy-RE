.file "effectMakiu.S"
.thumb
EffectMakiu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r2, [r5, #8]
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	CanTargetMakiu
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r5, #9]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r4, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    mov	r9, r1
    bl	CleanupCardActions
    movs	r6, #0
    add	r7, r4, #0
    movs	r0, #1
    mov	r8, r0
    movs	r1, #44
    add	r1, r1, r7
    mov	sl, r1
.L_loop:
    ldrb	r2, [r5, #0]
    lsl	r4, r2, #31
    lsr	r0, r4, #31
    mov	r1, r8
    sub	r0, r1, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    ldr	r2, =0x00005610
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r1, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    mov	r2, sl
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    cmp	r0, r9
    bhi	.L_skip_2
    lsr	r0, r4, #31
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
