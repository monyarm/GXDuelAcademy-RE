.file "effectCut5429.S"
.thumb
EffectCut5429:
@ used only by cut card 5429 (Cobraman Sakuzy); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r2, #1
    sub	r5, r2, r1
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_20
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #12
    beq	.L_skip_21
    cmp	r0, #12
    bgt	.L_skip_22
    cmp	r0, #10
    beq	.L_skip_23
    cmp	r0, #11
    beq	.L_skip_24
    b	.L_skip_20
    .ltorg
.L_skip_22:
    cmp	r0, #127
    beq	.L_skip_25
    cmp	r0, #128
    bne	.L_skip_20
    movs	r4, #5
.L_loop_3:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bgt	.L_skip_26
    add	r0, r5, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    bne	.L_skip_27
.L_skip_26:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_3
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    movs	r0, #224
    lsl	r0, r0, #12
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_28
.L_loop_4:
    movs	r0, #10
    b	.L_return_5
.L_skip_28:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
    movs	r0, #120
    b	.L_return_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_loop_4
.L_loop_5:
    movs	r0, #11
    b	.L_return_5
.L_skip_24:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop_5
.L_loop_6:
    movs	r0, #12
    b	.L_return_5
.L_skip_21:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_loop_6
.L_skip_27:
    movs	r0, #127
    b	.L_return_5
.L_skip_20:
    movs	r0, #0
.L_return_5:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
