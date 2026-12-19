.file "_F_0801AB64.S"
.thumb
F_0801AB64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    add	r6, r1, #0
    bl	CleanupCardActions
    movs	r4, #0
    cmp	r4, r6
    bge	.L_skip
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r5, #0
    mul	r2, r0
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip
    mov	r8, r1
    add	r7, r2, #0
    add	r5, r3, #0
.L_loop:
    add	r0, r4, r7
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, r6
    bge	.L_skip
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    bl	ProcessCardActions
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
