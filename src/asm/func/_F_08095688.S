.file "_F_08095688.S"
.thumb
F_08095688:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    mov	sl, r1
    add	r0, r2, #0
    movs	r7, #208
    lsl	r7, r7, #2
    bl	GetTextWidth
    add	r1, r0, #0
    add	r5, r1, #0
    cmp	r1, #0
    bge	.L_skip
    add	r0, #31
.L_skip:
    asr	r1, r0, #5
    movs	r0, #31
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_2
    add	r1, #1
.L_skip_2:
    lsl	r0, r1, #5
    mov	r9, r0
    cmp	r1, #0
    ble	.L_skip_3
    add	r4, r1, #0
    mov	r1, sl
    lsl	r1, r1, #16
    mov	r8, r1
.L_loop:
    add	r0, r6, #0
    mov	r1, r8
    orr	r0, r1
    movs	r1, #129
    lsl	r1, r1, #7
    add	r2, r7, #0
    bl	AddOamEntry
    add	r6, #32
    add	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_3:
    cmp	r9, r5
    bge	.L_return
    mov	r0, r9
    sub	r5, r5, r0
    add	r0, r5, #0
    cmp	r5, #0
    bge	.L_skip_4
    add	r0, #15
.L_skip_4:
    asr	r1, r0, #4
    movs	r0, #15
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip_5
    add	r1, #1
.L_skip_5:
    cmp	r1, #0
    ble	.L_return
    add	r4, r1, #0
.L_loop_2:
    mov	r1, sl
    lsl	r0, r1, #16
    orr	r0, r6
    movs	r1, #64
    add	r2, r7, #0
    bl	AddOamEntry
    add	r6, #16
    add	r0, r7, #2
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
