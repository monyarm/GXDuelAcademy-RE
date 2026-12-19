.file "conditionEmbodimentOfApophis.S"
.thumb
ConditionEmbodimentOfApophis:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #29
    add	r6, r0, #0
    cmp	r1, #2
    beq	.L_skip_7
    cmp	r1, #4
    bne	.L_skip_8
.L_skip_7:
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    bne	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
