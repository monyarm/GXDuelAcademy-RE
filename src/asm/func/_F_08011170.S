.file "_F_08011170.S"
.thumb
F_08011170:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r7, r1, #16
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
    add	r1, r7, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r5, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r0, #255
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
