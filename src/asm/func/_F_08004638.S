.file "_F_08004638.S"
.thumb
F_08004638:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    add	r7, r2, #0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    strh	r6, [r4, #14]
    strh	r6, [r4, #10]
    lsr	r0, r6, #16
    strh	r0, [r4, #16]
    strh	r0, [r4, #12]
    ldr	r0, [r4, #20]
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r4, #8]
    cmp	r5, r0
    beq	.L_skip_2
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    bl	F_08004548
    strh	r5, [r4, #8]
.L_skip_2:
    add	r0, r6, #0
    bl	F_08003CFC
    add	r0, r7, #0
    bl	F_08004078
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r0, [r4, #8]
    cmp	r5, r0
    beq	.L_skip_4
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    bl	F_08004548
    strh	r5, [r4, #8]
.L_skip_4:
    add	r0, r6, #0
    bl	F_08003F24
    add	r0, r7, #0
    bl	F_08004078
.L_skip_3:
    movs	r0, #0
    bl	F_08004768
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
