.file "recordMonsterSummon.S"
.thumb
RecordMonsterSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r0
    ldr	r0, [sp, #36]
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #32
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r7, #1
.L_skip:
    ldr	r4, =MonsterRecord
    strb	r5, [r4, #2]
    ldr	r3, =PlayerDuelData
    movs	r2, #127
    mov	r8, r2
    add	r0, r5, #0
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r3, [r2, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #17
    strh	r0, [r4, #0]
    movs	r6, #1
    mov	r1, r9
    and	r1, r6
    movs	r5, #2
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r3, [r4, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #3]
    ldrh	r2, [r2, #50]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #4]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #4]
    mov	r0, r9
    movs	r1, #0
    bl	F_08011074
    add	r2, r0, #0
    mov	r3, r8
    and	r2, r3
    lsl	r2, r2, #1
    mov	r8, r2
    movs	r3, #1
    add	r1, r3, #0
    ldrb	r2, [r4, #3]
    and	r1, r2
    mov	r2, r8
    orr	r1, r2
    strb	r1, [r4, #3]
    lsr	r0, r0, #7
    and	r0, r3
    and	r0, r6
    ldrb	r3, [r4, #4]
    and	r5, r3
    orr	r5, r0
    strb	r5, [r4, #4]
    ldr	r0, [r4, #4]
    ldr	r1, =~MonsterRecord_unk_4_0_MASK
    orr	r0, r1
    str	r0, [r4, #4]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    movs	r1, #7
    orr	r0, r1
    strb	r0, [r4, #8]
    and	r7, r6
    lsl	r1, r7, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r4, #5]
    and	r0, r2
    orr	r0, r1
    ldr	r1, [sp, #0]
    and	r1, r6
    lsl	r1, r1, #2
    movs	r2, #5
    neg	r2, r2
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #5]
    add	r2, r4, #0
    add	r2, #94
    movs	r0, #61
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #4
    add	r4, #92
    mov	r0, sl
    orr	r0, r1
    strh	r0, [r4, #0]
    bl	ProcessMonsterRecord
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
