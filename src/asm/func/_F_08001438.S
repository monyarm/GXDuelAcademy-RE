.file "_F_08001438.S"
.thumb
F_08001438:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_return
    ldrh	r0, [r3, #4]
    cmp	r4, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r4
    add	r0, #12
    add	r4, r3, r0
    add	r1, r4, #0
    add	r1, #170
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    cmp	r2, #0
    beq	.L_skip
    ldrh	r1, [r4, #14]
    cmp	r5, r1
    beq	.L_return
.L_skip:
    cmp	r5, #6
    bne	.L_skip_2
    movs	r0, #2
    ldrh	r3, [r3, #6]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    add	r0, r4, #0
    add	r0, #56
    add	r1, r5, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    add	r0, #56
    movs	r1, #6
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_4:
    strh	r5, [r4, #14]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
