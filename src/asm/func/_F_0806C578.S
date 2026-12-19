.file "_F_0806C578.S"
.thumb
F_0806C578:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =MonsterRecord
    strb	r1, [r4, #2]
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    add	r2, r1, #0
    and	r2, r6
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r2, #128
    and	r2, r1
    asr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r3, r5
    ldrh	r2, [r3, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    strh	r1, [r4, #0]
    movs	r7, #1
    mov	r8, r7
    mov	r1, r8
    and	r0, r1
    movs	r5, #2
    neg	r5, r5
    add	r2, r5, #0
    ldrb	r7, [r4, #3]
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #3]
    ldrh	r0, [r3, #50]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r7, [r4, #4]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r4, #4]
    ldrh	r1, [r3, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    and	r6, r0
    lsl	r6, r6, #1
    movs	r1, #1
    and	r2, r1
    orr	r2, r6
    strb	r2, [r4, #3]
    lsr	r0, r0, #7
    and	r0, r1
    mov	r2, r8
    and	r0, r2
    ldrb	r7, [r4, #4]
    and	r5, r7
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
    add	r3, #51
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #31
    mov	r7, r8
    and	r0, r7
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r4, #5]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #5]
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #31
    and	r0, r7
    lsl	r0, r0, #2
    movs	r2, #5
    neg	r2, r2
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #5]
    add	r2, r4, #0
    add	r2, #94
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #92
    movs	r0, #3
    strh	r0, [r4, #0]
    bl	ProcessMonsterRecord
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
