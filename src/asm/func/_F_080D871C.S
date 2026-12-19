.file "_F_080D871C.S"
.thumb
F_080D871C:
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
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #2
    b	.L_return
.L_skip_6:
    movs	r0, #1
    bl	F_080E6D88
    ldr	r0, =ShopState
    ldr	r0, [r0, #112]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
