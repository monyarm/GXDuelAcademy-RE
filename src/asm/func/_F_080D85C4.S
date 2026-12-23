.file "_F_080D85C4.S"
.thumb
F_080D85C4:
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
    bl	PlaySfx
.L_skip_2:
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_yes_no_choice_MASK
    and	r0, r1
    str	r0, [r4, #112]
    movs	r0, #0
    bl	F_080D7190
.L_skip:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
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
    bl	PlaySfx
.L_skip_4:
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_yes_no_choice_MASK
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
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, =str_dorothy_leaving_without_buying
    cmp	r0, #0
    beq	.L_skip_6
    .ifdef REGION_JP
    add	r1, #24
    .else
    add	r1, #34
    .endif
.L_skip_6:
    add	r0, r1, #0
    movs	r1, #2
    movs	r2, #0
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_yes_no_choice_MASK
    and	r0, r1
    str	r0, [r4, #112]
    add	r1, r4, #0
    add	r1, #222
    movs	r0, #3
    strb	r0, [r1, #0]
    add	r1, #4
    movs	r0, #5
    strb	r0, [r1, #0]
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r4, =ShopState
    ldr	r0, [r4, #112]
    movs	r1, #240
    lsl	r1, r1, #9
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #6
    cmp	r0, r1
    bne	.L_skip_8
    add	r1, r4, #0
    add	r1, #225
    movs	r0, #8
    strb	r0, [r1, #0]
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_8:
    add	r0, r4, #0
    movs	r1, #104
    bl	CallsFastClearMemory
    bl	F_080D981C
    movs	r0, #PACK_COUNT - 1
    movs	r1, #0
    bl	NextOpenPack
    add	r2, r4, #0
    add	r2, #112
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #127
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r4, #0
    add	r0, #224
    strb	r5, [r0, #0]
    add	r1, r4, #0
    add	r1, #222
    movs	r0, #6
    strb	r0, [r1, #0]
    add	r0, r4, #0
    add	r0, #225
    strb	r5, [r0, #0]
    movs	r0, #1
    bl	PlaySfx
.L_skip_7:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
