.file "_F_08010CDC.S"
.thumb
F_08010CDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r1
    mov	r9, r2
    movs	r6, #0
    movs	r5, #0
    ldr	r7, =PlayerDuelData
    movs	r1, #11
    add	r2, r0, #0
    mul	r2, r1
    mov	r8, r2
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    cmp	r4, r9
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    movs	r3, #14
    bl	F_08010724
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, sl
    bne	.L_skip
    add	r6, #1
.L_skip:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    add	r0, r6, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
