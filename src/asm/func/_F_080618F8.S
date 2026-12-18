.file "_F_080618F8.S"
.thumb
F_080618F8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r4, r1, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    movs	r5, #127
    add	r0, r4, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r4, #0
    and	r0, r7
    asr	r0, r0, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    mov	r0, ip
    add	r3, r1, r0
    add	r0, r3, #0
    add	r0, #60
    ldrb	r2, [r0, #0]
    add	r0, #1
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bne	.L_skip
    add	r1, r2, #0
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r2, r7
    asr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    mov	r1, ip
    add	r2, r0, r1
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    mov	r0, r8
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
