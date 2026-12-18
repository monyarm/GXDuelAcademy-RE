.file "_F_080A521C.S"
.thumb
F_080A521C:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r4, #0
    movs	r2, #10
    ldrsh	r0, [r3, r2]
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =REG_BG2CNT
    ldrh	r0, [r2, #0]
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #0]
    sub	r2, #12
    ldrh	r0, [r2, #0]
    movs	r5, #128
    lsl	r5, r5, #1
    add	r1, r5, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #15
    ldrb	r1, [r3, #16]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_2
    ldrh	r0, [r2, #0]
    movs	r5, #128
    lsl	r5, r5, #3
    add	r1, r5, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003A45
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r5, #128
    lsl	r5, r5, #5
    add	r0, r5, #0
    strh	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r3, #10]
    add	r0, #1
    strh	r0, [r3, #10]
    lsl	r0, r0, #16
    asr	r0, r0, #16
    cmp	r0, #10
    bne	.L_skip_3
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r3, #10]
    movs	r4, #1
.L_skip_3:
    movs	r5, #10
    ldrsh	r0, [r3, r5]
    lsl	r0, r0, #4
    movs	r1, #10
    bl	BiosDiv
    ldr	r3, =REG_BLDALPHA
    lsl	r2, r0, #24
    lsr	r2, r2, #24
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    add	r0, r4, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
