.file "conditionReturnZombie.S"
.thumb
ConditionReturnZombie:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    ldrb	r0, [r2, #0]
    lsl	r5, r0, #31
    ldr	r6, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r6, r1
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #30
    lsr	r1, r5, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_2
    movs	r0, #28
    and	r0, r3
    cmp	r0, #4
    bne	.L_skip_2
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_2
    ldrh	r2, [r2, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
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
    cmp	r3, #13
    bne	.L_skip_2
    lsr	r0, r5, #31
    add	r1, r0, #0
    mul	r1, r2
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    lsr	r0, r5, #31
    lsr	r1, r4, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
