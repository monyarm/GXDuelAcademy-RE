.file "selectTargetCut5315.S"
.thumb
SelectTargetCut5315:
@ used only by cut card 5315 (Double Snare); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r4, r0, r2
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    ldr	r0, =str_select_1_card_on_the_field_as_a_target
    bl	AskQuestion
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
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_2
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #20]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #3
    bl	PlaySfx
.L_skip_2:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    lsl	r6, r7, #3
    lsl	r6, r7, #3
