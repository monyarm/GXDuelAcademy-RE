.file "_F_08033D7C.S"
.thumb
    push	{r4, lr}
    movs	r0, #0
    movs	r1, #1
    movs	r2, #0
    bl	F_08010C10
    add	r4, r0, #0
    movs	r0, #1
    movs	r1, #1
    movs	r2, #0
    bl	F_08010C10
    add	r4, r4, r0
    cmp	r4, #1
    ble	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	F_08030280
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_loop:
    movs	r0, #1
    b	.L_return_2
.L_skip_2:
    movs	r4, #0
    movs	r6, #1
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_loop
.L_skip_4:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
