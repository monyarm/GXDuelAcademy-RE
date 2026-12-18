.file "_F_080A94A0.S"
.thumb
F_080A94A0:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r5, =ScreenWork
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    movs	r1, #9
    bl	FastClearMemory
    movs	r1, #0
    add	r2, r5, #4
.L_loop:
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    strb	r0, [r4, #0]
    add	r4, #1
    add	r1, #1
    cmp	r1, #7
    ble	.L_loop
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
