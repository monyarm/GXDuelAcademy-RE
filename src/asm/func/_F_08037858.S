.file "_F_08037858.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    add	r7, r0, #0
    movs	r6, #0
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #0
    ldr	r0, =TargetSelect
    mov	r8, r0
.L_loop:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r8
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    mov	r1, sp
    add	r0, r1, r6
    strb	r4, [r0, #0]
    add	r6, #1
.L_skip_2:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    cmp	r6, #3
    ble	.L_skip
    mov	r0, sp
    add	r1, r6, #0
    bl	F_080376F4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562E
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_4
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    bx	lr
