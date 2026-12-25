.file "drawDamageNumber.S"
.thumb
DrawDamageNumber:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    add	r4, r1, #0
    add	r5, r2, #0
    mov	r8, r5
    cmp	r5, #0
    bge	.L_skip
    neg	r5, r5
.L_skip:
    ldr	r1, =SaveData
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #32
    mov	r9, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #224
    lsl	r0, r0, #1
    mov	r9, r0
.L_skip_2:
    sub	r6, #12
    lsl	r4, r4, #16
    lsl	r7, r3, #12
    mov	r0, r9
    add	r0, #22
    orr	r0, r7
    lsl	r0, r0, #16
    mov	sl, r0
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r2, r0, #0
    add	r0, r6, #0
    orr	r0, r4
    lsl	r2, r2, #1
    add	r2, r9
    orr	r2, r7
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    sub	r6, #12
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_loop
    mov	r1, r8
    cmp	r1, #0
    beq	.L_return
    orr	r4, r6
    add	r0, r4, #0
    movs	r1, #64
    mov	r3, sl
    lsr	r2, r3, #16
    bl	AddOamEntry
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
