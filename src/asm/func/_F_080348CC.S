.file "_F_080348CC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    movs	r0, #0
    mov	r9, r0
.L_loop_4:
    movs	r0, #0
    mov	r8, r0
.L_loop_3:
    mov	r0, r9
    mov	r1, r8
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r9
    mov	r1, r8
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip
    movs	r6, #0
.L_loop_2:
    movs	r5, #5
    lsl	r0, r6, #24
    lsr	r7, r0, #24
.L_loop:
    lsl	r1, r5, #24
    lsr	r1, r1, #16
    orr	r1, r7
    mov	r0, sl
    bl	F_0802A8A4
    neg	r1, r0
    orr	r1, r0
    lsr	r4, r1, #31
    add	r0, r6, #0
    add	r1, r5, #0
    mov	r2, r9
    mov	r3, r8
    bl	F_08015A58
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r4, #0
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_3
    movs	r0, #1
    b	.L_return
.L_skip_3:
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #1
    add	r8, r0
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loop_3
    movs	r0, #1
    add	r9, r0
    mov	r0, r9
    cmp	r0, #1
    ble	.L_loop_4
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    cmp	r1, #0
    bne	.L_skip_4
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_0802D1C0
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    bl	F_08011680
    cmp	r0, #0
    beq	.L_skip_4
    movs	r5, #0
.L_loop_6:
    movs	r4, #0
    add	r6, r5, #1
.L_loop_5:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E888
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_5
    add	r5, r6, #0
    cmp	r5, #1
    ble	.L_loop_6
.L_skip_4:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    movs	r0, #1
    bx	lr
