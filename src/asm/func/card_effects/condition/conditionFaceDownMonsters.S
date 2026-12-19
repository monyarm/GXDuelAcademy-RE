.file "conditionFaceDownMonsters.S"
.thumb
ConditionFaceDownMonsters:
@ name: low confidence, shared by Ceasefire; The Spell Absorbing Life
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    movs	r3, #0
    ldr	r6, =PlayerDuelData
    movs	r7, #0
.L_loop_2:
    movs	r4, #0
    add	r5, r7, #0
.L_loop:
    add	r0, r4, r5
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r3, [sp, #0]
    bl	F_080DD1CC
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r7, #11
    add	r3, #1
    cmp	r3, #1
    ble	.L_loop_2
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
