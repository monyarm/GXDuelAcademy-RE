.file "_F_080D87D8.S"
.thumb
F_080D87D8:
    push	{r4, r5, lr}
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =ShopState
    ldr	r0, [r4, #112]
    movs	r1, #240
    lsl	r1, r1, #9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_unk_70_13_MASK
    and	r0, r1
    str	r0, [r4, #112]
    movs	r0, #0
    bl	F_080D7190
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =ShopState
    ldr	r0, [r4, #112]
    movs	r1, #240
    lsl	r1, r1, #9
    and	r0, r1
    movs	r5, #128
    lsl	r5, r5, #6
    cmp	r0, r5
    beq	.L_skip_4
    movs	r0, #0
    bl	F_080E6D88
.L_skip_4:
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_unk_70_13_MASK
    and	r0, r1
    orr	r0, r5
    str	r0, [r4, #112]
    movs	r0, #1
    bl	F_080D7190
.L_skip_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =ShopState
    ldr	r0, [r2, #112]
    movs	r1, #240
    lsl	r1, r1, #9
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    add	r1, r2, #0
    add	r1, #225
    movs	r0, #8
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r1, r2, #0
    add	r1, #225
    movs	r0, #0
.L_skip_7:
    strb	r0, [r1, #0]
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
