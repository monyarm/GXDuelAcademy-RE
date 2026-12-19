.file "recordMonsterSet.S"
.thumb
RecordMonsterSet:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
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
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #1
.L_skip:
    ldr	r2, =MonsterRecord
    strb	r5, [r2, #2]
    ldrh	r3, [r4, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #17
    strh	r0, [r2, #0]
    movs	r3, #1
    and	r6, r3
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #3]
    and	r0, r1
    orr	r0, r6
    strb	r0, [r2, #3]
    ldrh	r4, [r4, #50]
    lsl	r1, r4, #20
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r4, [r2, #4]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r2, #4]
    ldr	r0, [r2, #4]
    ldr	r1, =~MonsterRecord_unk_4_0_MASK
    orr	r0, r1
    str	r0, [r2, #4]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #7
    orr	r0, r1
    strb	r0, [r2, #8]
    and	r7, r3
    lsl	r1, r7, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r2, #5]
    and	r0, r3
    orr	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #5]
    add	r3, r2, #0
    add	r3, #94
    movs	r0, #61
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #4
    add	r2, #92
    mov	r1, r8
    orr	r1, r0
    strh	r1, [r2, #0]
    bl	ProcessMonsterRecord
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
