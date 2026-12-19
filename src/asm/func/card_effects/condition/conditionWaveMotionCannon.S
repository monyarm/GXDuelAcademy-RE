.file "conditionWaveMotionCannon.S"
.thumb
ConditionWaveMotionCannon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    mov	r8, r1
    movs	r0, #30
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip
    ldr	r6, =PlayerDuelData
    ldrh	r2, [r4, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r6, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r0, r0, #23
    lsr	r1, r1, #31
    cmp	r0, r1
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip
    add	r0, r4, #0
    mov	r1, r8
    bl	ConditionSendToGraveyard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
