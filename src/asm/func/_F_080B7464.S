.file "_F_080B7464.S"
.thumb
F_080B7464:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r7, r1, #0
    str	r2, [sp, #8]
    str	r3, [sp, #12]
    ldr	r1, [sp, #48]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    cmp	r2, r3
    bge	.L_skip
    add	r2, r2, r3
    lsr	r0, r2, #31
    add	r2, r2, r0
    asr	r2, r2, #1
    add	r0, r7, #0
    ldr	r1, [sp, #8]
    bl	F_080B7450
    ldr	r4, [sp, #8]
    add	r5, r4, #1
    ldr	r0, [sp, #12]
    cmp	r5, r0
    bgt	.L_skip_2
    lsl	r0, r4, #1
    add	r0, r0, r7
    mov	r9, r0
    lsl	r0, r5, #1
    add	r6, r0, r7
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r2, [sp, #4]
    add	r1, r2, #0
    mul	r1, r0
    mov	r8, r1
.L_loop:
    ldrh	r1, [r6, #0]
    mov	r3, r9
    ldrh	r2, [r3, #0]
    ldr	r0, =CardListData + 0xE190
    ldr	r3, [r0, #0]
    ldr	r0, [sp, #4]
    bl	CallFunctionBxR3
    cmp	r0, #0
    bne	.L_skip_3
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #2
    ldr	r3, =CardListData
    add	r1, r1, r3
    add	r1, r8
    mov	r2, r9
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #2
    add	r0, r0, r3
    add	r0, r8
    ldr	r1, [r1, #0]
    lsr	r1, r1, #21
    ldr	r0, [r0, #0]
    lsr	r0, r0, #21
    sub	r0, r1, r0
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_4
    neg	r0, r0
.L_skip_3:
    mov	r1, sl
    cmp	r1, #0
    bne	.L_skip_5
.L_skip_4:
    cmp	r0, #0
    bge	.L_skip_6
    add	r4, #1
    add	r0, r7, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080B7450
    b	.L_skip_6
    .ltorg
.L_skip_5:
    cmp	r0, #0
    ble	.L_skip_6
    add	r4, #1
    add	r0, r7, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080B7450
.L_skip_6:
    add	r6, #2
    add	r5, #1
    ldr	r2, [sp, #12]
    cmp	r5, r2
    ble	.L_loop
.L_skip_2:
    add	r0, r7, #0
    ldr	r1, [sp, #8]
    add	r2, r4, #0
    bl	F_080B7450
    sub	r3, r4, #1
    mov	r0, sl
    str	r0, [sp, #0]
    ldr	r0, [sp, #4]
    add	r1, r7, #0
    ldr	r2, [sp, #8]
    bl	F_080B7464
    add	r2, r4, #1
    mov	r1, sl
    str	r1, [sp, #0]
    ldr	r0, [sp, #4]
    add	r1, r7, #0
    ldr	r3, [sp, #12]
    bl	F_080B7464
.L_skip:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
