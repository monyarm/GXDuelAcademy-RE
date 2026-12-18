.file "_F_080E1E44.S"
.thumb
F_080E1E44:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #24
    add	r4, r1, #0
    add	r7, r0, #0
    ldr	r1, =0x00004F82
    add	r0, sp, #20
.L_loop:
    strh	r1, [r0, #0]
    sub	r0, #2
    cmp	r0, sp
    bge	.L_loop
    mov	r1, sp
    movs	r0, #0
    strh	r0, [r1, #22]
    movs	r6, #10
    add	r5, sp, #20
    b	.L_skip
    .ltorg
.L_loop_2:
    cmp	r6, #0
    ble	.L_skip_2
.L_skip:
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #79
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    movs	r1, #130
    orr	r0, r1
    strh	r0, [r5, #0]
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F240C
    add	r4, r0, #0
    sub	r5, #2
    sub	r6, #1
    cmp	r4, #0
    bgt	.L_loop_2
.L_skip_2:
    lsl	r0, r6, #1
    add	r0, #2
    mov	r2, sp
    add	r1, r2, r0
    add	r0, r7, #0
    bl	F_080E1E20
    add	sp, #24
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
