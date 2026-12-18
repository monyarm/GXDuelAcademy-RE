.file "_F_08098804.S"
.thumb
F_08098804:
    push	{r4, r5, lr}
    ldr	r0, =DuelFieldState
    ldrh	r4, [r0, #10]
    add	r5, r0, #0
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r5, #30]
    movs	r1, #0
    b	.L_skip_6
.L_skip:
    movs	r0, #240
    movs	r1, #0
    bl	F_08098784
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_7
    movs	r0, #0
    strh	r0, [r5, #30]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrh	r0, [r5, #30]
    movs	r1, #1
.L_skip_6:
    bl	F_08098784
    ldrh	r0, [r5, #30]
    add	r0, #8
    strh	r0, [r5, #30]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #239
    bls	.L_skip_7
.L_skip_8:
    ldrh	r0, [r5, #10]
    add	r0, #1
    strh	r0, [r5, #10]
.L_skip_7:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    ldr	r0, =0x0000FBFD
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
