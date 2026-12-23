.file "_F_080516E8.S"
.thumb
F_080516E8:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r0, r1, #0
    add	r5, r2, #0
    add	r7, r3, #0
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r7, #0
    beq	.L_skip_2
    add	r1, r4, #0
    add	r0, r6, #0
    bl	CallFunctionBxR7
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r1, #0
    cmp	r1, r5
    bge	.L_skip_4
    add	r2, r6, #0
    add	r2, #9
.L_loop:
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_skip_3
    add	r1, #1
    cmp	r1, r5
    blt	.L_loop
.L_skip_4:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #3
    bl	PlaySfx
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
