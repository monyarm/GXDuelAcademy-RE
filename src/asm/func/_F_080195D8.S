.file "_F_080195D8.S"
.thumb
F_080195D8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r4, r3
    add	r2, r4, r1
    ldrh	r6, [r2, #28]
    lsl	r0, r6, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip
    add	r6, r1, #0
    mov	sl, r3
    mov	r8, r4
    add	r7, r2, #0
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldr	r2, =0x000028A4
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r2, sl
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    mov	r1, r9
    bl	F_080DD6D0
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    ldrh	r1, [r7, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    bl	ProcessCardActions
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
