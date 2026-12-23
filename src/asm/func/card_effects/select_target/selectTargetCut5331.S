.file "selectTargetCut5331.S"
.thumb
SelectTargetCut5331:
@ used only by cut card 5331 (Ready for Intercepting); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =str_select_monster_to_turn_face_down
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
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, [pc, #44]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetCut5331
    cmp	r0, #0
    beq	.L_skip_13
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_13:
    movs	r0, #3
    bl	PlaySfx
.L_skip_12:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
