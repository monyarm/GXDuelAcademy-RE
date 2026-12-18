.file "_F_080046C4.S"
.thumb
F_080046C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    add	r7, r1, #0
    mov	r8, r2
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    strh	r6, [r4, #10]
    lsr	r0, r6, #16
    strh	r0, [r4, #12]
    ldrh	r1, [r4, #10]
    ldrh	r2, [r4, #12]
    mov	r0, r8
    bl	F_08004244
    add	r5, r0, #0
    add	r6, r5, #0
    strh	r5, [r4, #14]
    lsr	r0, r5, #16
    strh	r0, [r4, #16]
    ldr	r0, [r4, #20]
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r4, #8]
    cmp	r7, r0
    beq	.L_skip_2
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    bl	F_08004548
    strh	r7, [r4, #8]
.L_skip_2:
    add	r0, r5, #0
    bl	F_08003CFC
    mov	r0, r8
    bl	F_08004078
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r0, [r4, #8]
    cmp	r7, r0
    beq	.L_skip_4
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    bl	F_08004548
    strh	r7, [r4, #8]
.L_skip_4:
    add	r0, r6, #0
    bl	F_08003F24
    mov	r0, r8
    bl	F_08004078
.L_skip_3:
    movs	r0, #0
    bl	F_08004768
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
