.file "cardSelectionScreenMainLoop.S"
.thumb
CardSelectionScreenMainLoop:
    push	{r4, r5, lr}
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080B5AA0
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_text_box_shown
    add	r1, r5, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_080B05BC
.L_skip_2:
    bl	F_080B4C8C
    bl	CardMenuStateMachine
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_080B3884
    bl	F_080B002C
    bl	DuelUiWithCardDisplay
    bl	F_080B9598
    cmp	r4, #0
    beq	.L_skip_3
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r5, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #3
    beq	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_skip_4:
    bl	F_080AB8FC
    b	.L_skip_3
.L_skip_5:
    bl	F_080AB9AC
.L_skip_3:
    add	r0, r4, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
