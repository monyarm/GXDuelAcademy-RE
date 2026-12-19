.file "_F_080D8F48.S"
.thumb
F_080D8F48:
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
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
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
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r4, =ShopState
    ldr	r0, [r4, #112]
    movs	r1, #240
    lsl	r1, r1, #9
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    add	r5, r4, #0
    add	r5, #117
    movs	r0, #128
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r3, r4, #0
    add	r3, #112
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #25
    add	r2, r4, #6
    lsr	r1, r0, #26
    lsl	r1, r1, #1
    add	r1, r1, r2
    lsr	r0, r0, #26
    lsl	r0, r0, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r4, #4]
    add	r0, #1
    strh	r0, [r4, #4]
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r4, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    str	r1, [r4, #0]
    movs	r0, #127
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
.L_skip_7:
    movs	r0, #1
    bl	F_080E6D88
    add	r1, r4, #0
    add	r1, #225
    movs	r0, #6
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
    bl	F_080E6D88
    add	r1, r4, #0
    add	r1, #117
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r2, r4, #0
    add	r2, #222
    movs	r1, #0
    movs	r0, #6
    strb	r0, [r2, #0]
    add	r0, r4, #0
    add	r0, #225
    b	.L_skip_8
.L_skip_5:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #2
    bl	F_080E6D88
    ldr	r0, =ShopState
    add	r2, r0, #0
    add	r2, #117
    movs	r1, #127
    ldrb	r3, [r2, #0]
    and	r1, r3
    strb	r1, [r2, #0]
    add	r0, #222
    movs	r1, #6
.L_skip_8:
    strb	r1, [r0, #0]
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
