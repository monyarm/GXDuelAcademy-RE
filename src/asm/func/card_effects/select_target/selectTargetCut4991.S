.file "selectTargetCut4991.S"
.thumb
SelectTargetCut4991:
@ used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r1, r0, #24
    cmp	r1, #4
    bgt	.L_skip_5
    cmp	r1, #1
    bge	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_5:
    cmp	r1, #5
    beq	.L_skip_9
    b	.L_skip_8
.L_skip_7:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #8]
    and	r0, r1
    strb	r0, [r3, #8]
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #13
    movs	r2, #0
    movs	r3, #0
    b	.L_skip_10
.L_skip_6:
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =0xFFFC03FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #0]
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_9:
    ldrb	r3, [r3, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =Duelist
    ldr	r3, =UnkRam_020278A6 - Duelist
    add	r2, r1, r3
    ldrh	r2, [r2, #0]
    add	r3, #2
    add	r1, r1, r3
    ldrh	r3, [r1, #0]
    movs	r1, #14
.L_skip_10:
    bl	SetTargetSelectRequest
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_8:
    ldr	r0, [pc, #20]
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    add	r0, r3, #0
    bl	AddEffectTarget
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
