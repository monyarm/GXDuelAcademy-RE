.file "_F_080DBC70.S"
.thumb
F_080DBC70:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldr	r1, [r4, #0]
    ldr	r5, =0x0000038E
    add	r0, r1, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r1, #0
    bl	F_080DBBC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, [r4, #0]
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    sub	r1, #1
    movs	r2, #0
    strh	r1, [r0, #0]
    ldr	r0, [r4, #0]
    ldr	r3, =0x00000838
    add	r0, r0, r3
    str	r2, [r0, #0]
    ldr	r0, [r4, #0]
    add	r1, r0, r3
    add	r0, r0, r5
    ldr	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_return
    add	r5, r4, #0
    add	r4, r3, #0
.L_loop:
    ldr	r1, [r5, #0]
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r2, r0, #3
    sub	r2, r2, r0
    lsl	r2, r2, #1
    add	r0, r1, r2
    add	r2, #14
    add	r1, r1, r2
    movs	r2, #14
    bl	LoadDataInWordChuncks
    ldr	r1, [r5, #0]
    add	r1, r1, r4
    ldr	r0, [r1, #0]
    add	r0, #1
    str	r0, [r1, #0]
    ldr	r1, [r5, #0]
    add	r0, r1, r4
    ldr	r2, =0x0000038E
    add	r1, r1, r2
    ldr	r0, [r0, #0]
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    blt	.L_loop
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =table_17F3B08
    bl	F_080DBBC0
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
