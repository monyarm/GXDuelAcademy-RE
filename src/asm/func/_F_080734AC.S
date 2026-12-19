.file "_F_080734AC.S"
.thumb
F_080734AC:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    movs	r2, #11
    mul	r0, r2
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r1, r2
    add	r5, r0, r1
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #12
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    bl	F_0801FC5C
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r5, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
