.file "planOnFreeDay.S"
.thumb
PlanOnFreeDay:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    mov	sl, r0
    add	r7, r1, #0
    mov	r9, r2
    cmp	r7, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
.L_skip:
    movs	r0, #0
    mov	r8, r0
    movs	r3, #0
    cmp	r8, r7
    bcs	.L_skip_3
    mov	r2, sp
.L_loop:
    lsl	r0, r3, #1
    add	r0, sl
    ldrh	r5, [r0, #0]
    ldrb	r6, [r0, #0]
    lsr	r1, r5, #8
    cmp	r1, #0
    bne	.L_skip_4
    ldrh	r4, [r0, #2]
    ldrb	r1, [r0, #2]
    cmp	r6, r1
    bne	.L_skip_4
    ldrh	r1, [r0, #4]
    ldrb	r0, [r0, #4]
    cmp	r6, r0
    bne	.L_skip_4
    strh	r5, [r2, #0]
    strh	r4, [r2, #2]
    strh	r1, [r2, #4]
    add	r2, #6
    movs	r0, #3
    add	r8, r0
    add	r3, #3
    b	.L_skip_5
.L_skip_4:
    add	r3, #1
.L_skip_5:
    cmp	r3, r7
    bcc	.L_loop
.L_skip_3:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_6
    movs	r3, #0
    cmp	r8, r7
    bcs	.L_skip_7
    mov	r2, sl
    mov	r1, sp
.L_loop_2:
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #0]
    add	r2, #2
    add	r1, #2
    add	r3, #1
    cmp	r3, r7
    bcc	.L_loop_2
.L_skip_7:
    mov	r8, r7
.L_skip_6:
    bl	Random
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    mov	r1, r8
    bl	Mod
    add	r4, r0, #0
    lsl	r0, r4, #1
    add	r0, sp
    ldrh	r2, [r0, #0]
    lsr	r1, r2, #8
    ldrb	r0, [r0, #0]
    add	r0, #64
    mov	r3, r9
    strh	r0, [r3, #0]
    movs	r0, #3
    and	r1, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r3, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #2]
    mov	r0, r9
    bl	AddSaveDay
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_8
    add	r0, r7, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    mov	r0, sl
    add	r1, r4, #0
    bl	RemoveFreeTime
.L_skip_2:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
