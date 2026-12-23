.file "effectCut5518.S"
.thumb
EffectCut5518:
@ used only by cut card 5518 (A Man with Wdjat); names from the Konami card id (YGOPRODeck)
    push	{lr}
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #11
    beq	.L_skip_3
    cmp	r0, #11
    bgt	.L_skip_4
    cmp	r0, #10
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #12
    beq	.L_skip_6
    cmp	r0, #128
    bne	.L_skip_2
    movs	r0, #210
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #3
    bl	PlaySfx
.L_skip_7:
    movs	r0, #128
    b	.L_return_2
.L_skip_5:
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_skip_8
.L_loop:
    movs	r0, #11
    b	.L_return_2
.L_skip_8:
    movs	r0, #10
    b	.L_return_2
.L_skip_3:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
.L_loop_2:
    movs	r0, #12
    b	.L_return_2
.L_skip_6:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_loop_2
    movs	r0, #127
    b	.L_return_2
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
