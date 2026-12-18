.file "_F_08001A60.S"
.thumb
F_08001A60:
    push	{r4, r5, lr}
    sub	sp, #4
    add	r5, r1, #0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip
    ldrh	r0, [r1, #4]
    cmp	r4, r0
    bcs	.L_skip
    movs	r0, #172
    mul	r0, r4
    add	r0, #12
    add	r0, r1, r0
    ldrh	r1, [r0, #0]
    ldrh	r2, [r0, #2]
    ldrh	r3, [r0, #4]
    str	r5, [sp, #0]
    add	r0, r4, #0
    bl	F_08001518
.L_skip:
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
