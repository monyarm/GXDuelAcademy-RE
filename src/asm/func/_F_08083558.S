.file "_F_08083558.S"
.thumb
F_08083558:
    push	{r4, r5, r6, lr}
    add	r6, r2, #0
    ldr	r0, [sp, #16]
    lsl	r1, r1, #16
    lsl	r3, r3, #24
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    movs	r0, #192
    lsl	r0, r0, #18
    and	r0, r3
    lsr	r0, r0, #10
    movs	r2, #192
    lsl	r2, r2, #19
    add	r0, r0, r2
    lsr	r1, r1, #11
    add	r5, r0, r1
    ldr	r0, =SysState
    movs	r1, #162
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFE
    and	r0, r1
    ldrh	r1, [r2, #0]
    strh	r0, [r2, #0]
    ldrh	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #1
.L_loop:
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
.L_skip:
    cmp	r4, #27
    bne	.L_skip_2
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    movs	r2, #185
    lsl	r2, r2, #8
    add	r0, r5, #0
    add	r1, r6, #0
    bl	CopyWords64
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
