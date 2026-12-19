.file "_F_080B7568.S"
.thumb
F_080B7568:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #4]
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    ldr	r4, =CardListData
    add	r5, r0, r4
    add	r0, r2, #0
    movs	r1, #0
    bl	F_080B72D4
    ldr	r2, =CardListData_unk_E190
    add	r4, r4, r2
    str	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r4, #0
    lsl	r1, r7, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r0, r5, r3
    add	r2, r0, r1
    mov	r9, r1
    lsl	r6, r7, #2
    mov	ip, r6
    ldrh	r0, [r2, #0]
    cmp	r4, r0
    bge	.L_skip_2
    add	r0, r6, r7
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #5
    add	r3, #40
    add	r0, r5, r3
    add	r3, r1, r0
    movs	r6, #31
    mov	r8, r6
    str	r2, [sp, #8]
.L_loop:
    ldrh	r1, [r3, #0]
    lsl	r0, r1, #2
    add	r0, r5, r0
    lsl	r2, r4, #5
    mov	r1, r8
    ldrh	r6, [r0, #2]
    and	r1, r6
    orr	r1, r2
    strh	r1, [r0, #2]
    add	r3, #2
    add	r4, #1
    ldr	r0, [sp, #8]
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    mov	r1, ip
    add	r0, r1, r7
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #5
    ldr	r2, =0x000012E8
    add	r1, r1, r2
    add	r1, r5, r1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r0, r5, r3
    add	r0, r9
    ldrh	r3, [r0, #0]
    sub	r3, #1
    ldr	r6, [sp, #4]
    str	r6, [sp, #0]
    mov	r0, sl
    movs	r2, #0
    bl	F_080B7464
.L_skip:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
