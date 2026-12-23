.file "_F_0806CA2C.S"
.thumb
F_0806CA2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    add	r6, r1, #0
    str	r2, [sp, #0]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    bl	GetFreeTokenSlot
    mov	sl, r0
    cmp	r0, #255
    beq	.L_skip
    add	r0, r7, #0
    bl	CanPlayerSpecialSummon
    cmp	r0, #0
    beq	.L_skip
    add	r0, r6, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =MonsterRecord
    movs	r0, #1
    mov	r9, r0
    mov	r1, r9
    and	r7, r1
    movs	r5, #2
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r2, [r4, #3]
    and	r0, r2
    orr	r0, r7
    strb	r0, [r4, #3]
    movs	r0, #255
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #4]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #4]
    add	r0, r6, #0
    movs	r1, #0
    bl	FindFreeMonsterZone
    movs	r2, #127
    and	r2, r0
    lsl	r2, r2, #1
    movs	r3, #1
    add	r1, r3, #0
    ldrb	r6, [r4, #3]
    and	r1, r6
    orr	r1, r2
    strb	r1, [r4, #3]
    lsr	r0, r0, #7
    and	r0, r3
    mov	r1, r9
    and	r0, r1
    ldrb	r2, [r4, #4]
    and	r5, r2
    orr	r5, r0
    strb	r5, [r4, #4]
    ldr	r0, [r4, #4]
    ldr	r1, =0xFFFFF800
    orr	r0, r1
    str	r0, [r4, #4]
    movs	r0, #16
    neg	r0, r0
    ldrb	r6, [r4, #8]
    and	r0, r6
    movs	r1, #7
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #2
    ldrb	r1, [r4, #5]
    orr	r0, r1
    mov	r2, r8
    mov	r6, r9
    and	r2, r6
    lsl	r2, r2, #2
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #5]
    mov	r0, sp
    ldrh	r0, [r0, #0]
    strh	r0, [r4, #0]
    mov	r1, sl
    strb	r1, [r4, #2]
    add	r2, r4, #0
    add	r2, #94
    movs	r0, #61
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    movs	r1, #28
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #92
    movs	r0, #4
    strh	r0, [r4, #0]
    bl	ProcessMonsterRecord
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
