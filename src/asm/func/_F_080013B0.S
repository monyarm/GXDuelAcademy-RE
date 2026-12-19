.file "_F_080013B0.S"
.thumb
F_080013B0:
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    ldr	r0, =SysState
    movs	r2, #230
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    strh	r1, [r0, #10]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =SysState
    movs	r3, #230
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_return_2
    ldrh	r0, [r3, #4]
    cmp	r4, r0
    bcs	.L_return_2
    movs	r0, #172
    mul	r0, r4
    add	r0, #12
    add	r4, r3, r0
    add	r3, r4, #0
    add	r3, #170
    movs	r0, #1
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_return_2
    cmp	r2, #0
    beq	.L_skip
    ldrh	r3, [r4, #12]
    cmp	r1, r3
    beq	.L_return_2
.L_skip:
    add	r0, r4, #0
    add	r0, #36
    add	r1, r5, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    strh	r5, [r4, #12]
    cmp	r5, #2
    bne	.L_skip_2
    movs	r0, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_08001D7C
.L_skip_3:
    strh	r0, [r4, #10]
.L_return_2:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
