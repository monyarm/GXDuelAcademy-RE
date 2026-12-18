.file "_F_080DC970.S"
.thumb
F_080DC970:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r1
    mov	sl, r2
    str	r3, [sp, #0]
    movs	r1, #137
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r7, #0
    movs	r6, #1
    mov	r8, r6
    movs	r5, #0
    b	.L_skip
.L_loop:
    sub	r4, r4, r1
    movs	r0, #128
    lsl	r0, r0, #9
    add	r5, r5, r0
    add	r7, #1
.L_skip:
    lsr	r0, r5, #16
    bl	CheckLeapYear
    lsl	r0, r0, #16
    ldr	r1, =0x0000016D
    cmp	r0, #0
    beq	.L_skip_2
    add	r1, #1
.L_skip_2:
    cmp	r4, r1
    bcs	.L_loop
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    sub	r4, r4, r0
    add	r6, #1
    cmp	r6, #12
    ble	.L_skip_3
    movs	r6, #1
.L_skip_3:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    lsr	r0, r5, #16
    bl	GetNumberOfDaysInMonth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r4, r0
    bcs	.L_loop_2
    add	r8, r4
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_4
    str	r7, [r1, #0]
.L_skip_4:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_5
    str	r6, [r0, #0]
.L_skip_5:
    ldr	r1, [sp, #0]
    cmp	r1, #0
    beq	.L_skip_6
    mov	r0, r8
    str	r0, [r1, #0]
.L_skip_6:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
