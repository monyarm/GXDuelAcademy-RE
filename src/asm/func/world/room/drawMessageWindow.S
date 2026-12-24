.file "drawMessageWindow.S"
.thumb
DrawMessageWindow:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #29
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip
    mov	r8, r0
    b	.L_skip_3
.L_skip:
    movs	r0, #0
    mov	r8, r0
    b	.L_skip_3
.L_skip_2:
    movs	r1, #30
    mov	r8, r1
.L_skip_3:
    lsr	r0, r2, #16
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r0, #8
    bgt	.L_skip_5
    cmp	r0, #0
    beq	.L_skip_4
    mov	sl, r0
    b	.L_skip_6
.L_skip_4:
    movs	r2, #0
    mov	sl, r2
    b	.L_skip_6
.L_skip_5:
    movs	r4, #9
    mov	sl, r4
.L_skip_6:
    movs	r0, #2
    neg	r0, r0
    mov	r1, r8
    and	r1, r0
    mov	r8, r1
    movs	r3, #1
    mov	r2, sl
    orr	r2, r3
    mov	sl, r2
    movs	r1, #30
    movs	r0, #9
    sub	r0, r0, r2
    lsr	r0, r0, #1
    add	r0, #11
    lsl	r0, r0, #6
    mov	r4, r8
    sub	r2, r1, r4
    ldr	r4, =VRAM + 0xF000
    add	r1, r2, r4
    add	r4, r0, r1
    cmp	r5, #1
    bne	.L_skip_7
    movs	r7, #0
    cmp	r7, sl
    bcc	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    add	r0, r4, #0
    mov	r2, r8
    lsl	r1, r2, #1
    bl	CallsFastClearMemory
    add	r4, #64
    add	r7, #1
    cmp	r7, sl
    bcc	.L_skip_8
    b	.L_skip_9
    .ltorg
.L_skip_7:
    ldr	r5, =VRAM + 0xF5C0
    movs	r7, #0
    mov	r0, sl
    lsr	r0, r0, #1
    str	r0, [sp, #8]
    cmp	r7, r0
    bcs	.L_skip_10
    mov	r1, r8
    lsl	r0, r1, #1
    lsr	r0, r0, #1
    str	r0, [sp, #0]
    lsr	r1, r1, #1
    mov	r9, r1
    mov	r6, r8
    and	r6, r3
    str	r2, [sp, #4]
.L_loop:
    add	r0, r4, #0
    add	r1, r5, #0
    ldr	r2, [sp, #0]
    bl	CopyData
    add	r5, #30
    mov	r2, r9
    lsl	r0, r2, #1
    add	r4, r4, r0
    cmp	r6, #0
    beq	.L_skip_11
    ldrh	r0, [r5, #0]
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
.L_skip_11:
    ldr	r0, [sp, #4]
    add	r5, r5, r0
    add	r0, r4, #0
    add	r1, r5, #0
    ldr	r2, [sp, #0]
    bl	CopyData
    sub	r0, r6, #2
    mov	r1, r9
    sub	r0, r1, r0
    lsl	r0, r0, #1
    add	r5, r5, r0
    movs	r0, #32
    sub	r0, r0, r6
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r4, r0
    add	r7, #1
    ldr	r2, [sp, #8]
    cmp	r7, r2
    bcc	.L_loop
.L_skip_10:
    movs	r0, #9
    mov	r1, sl
    sub	r0, r0, r1
    lsr	r0, r0, #1
    lsl	r0, r0, #6
    add	r5, r5, r0
    mov	r0, sl
    movs	r2, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_12
    mov	r1, r8
    lsl	r0, r1, #1
    lsr	r0, r0, #1
    mov	r9, r0
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    bl	CopyData
    add	r5, #30
    mov	r2, r8
    lsr	r7, r2, #1
    lsl	r0, r7, #1
    add	r4, r4, r0
    mov	r6, r8
    movs	r0, #1
    and	r6, r0
    cmp	r6, #0
    beq	.L_skip_13
    ldrh	r0, [r5, #0]
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
.L_skip_13:
    movs	r0, #30
    mov	r1, r8
    sub	r0, r0, r1
    lsr	r0, r0, #1
    lsl	r0, r0, #1
    add	r5, r5, r0
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    bl	CopyData
    sub	r0, r6, #2
    sub	r0, r7, r0
    lsl	r0, r0, #1
    add	r5, r5, r0
    movs	r0, #32
    sub	r0, r0, r6
    sub	r0, r0, r7
    lsl	r0, r0, #1
    add	r4, r4, r0
.L_skip_12:
    movs	r0, #9
    mov	r2, sl
    sub	r0, r0, r2
    lsr	r0, r0, #1
    lsl	r0, r0, #6
    add	r5, r5, r0
    movs	r7, #0
    ldr	r0, [sp, #8]
    cmp	r7, r0
    bcs	.L_skip_9
    mov	r1, r8
    lsl	r0, r1, #1
    lsr	r0, r0, #1
    mov	r9, r0
    lsr	r6, r1, #1
    movs	r3, #1
    and	r3, r1
    movs	r0, #30
    sub	r0, r0, r1
    lsr	r0, r0, #1
    lsl	r0, r0, #1
    mov	r8, r0
.L_loop_2:
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    str	r3, [sp, #12]
    bl	CopyData
    add	r5, #30
    lsl	r0, r6, #1
    add	r4, r4, r0
    ldr	r3, [sp, #12]
    cmp	r3, #0
    beq	.L_skip_14
    ldrh	r0, [r5, #0]
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
.L_skip_14:
    add	r5, r8
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    str	r3, [sp, #12]
    bl	CopyData
    ldr	r3, [sp, #12]
    sub	r0, r3, #2
    sub	r0, r6, r0
    lsl	r0, r0, #1
    add	r5, r5, r0
    movs	r0, #32
    sub	r0, r0, r3
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    add	r7, #1
    ldr	r2, [sp, #8]
    cmp	r7, r2
    bcc	.L_loop_2
.L_skip_9:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
