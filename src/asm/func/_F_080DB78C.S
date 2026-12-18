.file "_F_080DB78C.S"
.thumb
F_080DB78C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r5, r0, #0
    movs	r0, #0
    movs	r1, #0
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    movs	r6, #39
.L_loop:
    bl	F_080E5740
    movs	r1, #40
    bl	F_080F24A4
    add	r3, r0, #0
    cmp	r3, #0
    bge	.L_skip
    add	r0, #31
.L_skip:
    asr	r0, r0, #5
    lsl	r1, r0, #2
    mov	r2, sp
    add	r4, r1, r2
    lsl	r0, r0, #5
    sub	r0, r3, r0
    movs	r1, #1
    lsl	r1, r0
    ldr	r0, [r4, #0]
    add	r2, r0, #0
    and	r2, r1
    cmp	r2, #0
    bne	.L_loop
    orr	r0, r1
    str	r0, [r4, #0]
    strb	r3, [r5, #0]
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    str	r2, [sp, #0]
    str	r2, [sp, #4]
    movs	r6, #0
.L_loop_3:
    add	r7, r5, #1
    add	r6, #1
.L_loop_2:
    bl	F_080E5740
    movs	r1, #40
    bl	F_080F24A4
    add	r3, r0, #0
    cmp	r3, #0
    bge	.L_skip_2
    add	r0, #31
.L_skip_2:
    asr	r0, r0, #5
    lsl	r1, r0, #2
    mov	r2, sp
    add	r4, r1, r2
    lsl	r0, r0, #5
    sub	r0, r3, r0
    movs	r1, #1
    lsl	r1, r0
    ldr	r2, [r4, #0]
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
    orr	r2, r1
    str	r2, [r4, #0]
    strb	r3, [r5, #0]
    add	r5, r7, #0
    cmp	r6, #29
    ble	.L_loop_3
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
