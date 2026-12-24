.file "_F_0808F314.S"
.thumb
F_0808F314:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r6, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    lsl	r3, r3, #24
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsr	r0, r0, #16
    mov	sl, r0
    movs	r7, #0
    lsr	r3, r3, #20
    mov	r9, r3
.L_loop_2:
    add	r0, r7, #1
    str	r0, [sp, #8]
    ldr	r5, [sp, #4]
    add	r5, #1
    ldr	r4, [sp, #4]
    movs	r1, #3
    mov	r8, r1
.L_loop:
    movs	r0, #15
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    mov	r1, r9
    orr	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r0, r4, #0
    mov	r3, sl
    add	r1, r3, r7
    ldr	r3, [sp, #0]
    bl	SetObjPixel8bpp
.L_skip:
    movs	r0, #240
    ldrb	r1, [r6, #0]
    and	r0, r1
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r0, #28
    mov	r3, r9
    orr	r0, r3
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r0, r5, #0
    mov	r3, sl
    add	r1, r3, r7
    ldr	r3, [sp, #0]
    bl	SetObjPixel8bpp
.L_skip_2:
    add	r6, #1
    add	r5, #2
    add	r4, #2
    movs	r0, #1
    neg	r0, r0
    add	r8, r0
    mov	r1, r8
    cmp	r1, #0
    bge	.L_loop
    ldr	r7, [sp, #8]
    cmp	r7, #7
    ble	.L_loop_2
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
