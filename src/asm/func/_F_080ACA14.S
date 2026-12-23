.file "_F_080ACA14.S"
.thumb
F_080ACA14:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    ldr	r6, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r7, r6, r0
    ldrb	r2, [r7, #0]
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #2
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =CardListTextBox
    ldr	r5, =ScreenWork
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r1, #6
    str	r1, [sp, #0]
    add	r1, r5, #0
    movs	r3, #5
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_this_deck_will_be_erased_ok
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r0, =UnkRam_0203B4D0
    movs	r2, #136
    lsl	r2, r2, #2
    movs	r1, #22
    str	r1, [sp, #0]
    movs	r4, #2
    str	r4, [sp, #4]
    add	r1, r5, #0
    movs	r3, #6
    bl	InitOptionPicker
    movs	r0, #1
    movs	r1, #120
    movs	r2, #128
    bl	PickYesOrNo
    ldr	r2, =CardListScreen_text_box_shown
    add	r1, r6, r2
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    strb	r4, [r7, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r1, =CardListScreen_text_box_shown
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_4
    bl	RunOptionPicker
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	GetPickedOption
.L_skip_5:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r6, [r0, #28]
    neg	r0, r4
    orr	r0, r4
    lsr	r0, r0, #31
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    bl	F_080C4800
    cmp	r4, #1
    bne	.L_skip_7
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r4, r5, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    bl	ClearSavedDeck
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #26
    lsr	r0, r0, #28
    bl	F_080AC9EC
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #26
    lsr	r1, r1, #28
    movs	r0, #1
    bl	F_080AB268
    bl	F_080ABE58
    ldr	r0, =CardListScreen_scroll + 0x4
    add	r5, r5, r0
    movs	r0, #32
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_8
    bl	F_080AE8F4
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    bl	F_080B31B4
.L_skip_7:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r1, =CardListScreen_unk_1818_0
    add	r2, r2, r1
    sub	r0, #63
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #22
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =CardListQueue
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFF807
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_6:
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r6, r0
    beq	.L_skip_3
    cmp	r6, #1
    beq	.L_skip_9
    cmp	r6, #2
    beq	.L_skip_10
    b	.L_skip_3
    .ltorg
.L_skip_9:
    bl	F_080C47B8
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_text_box_shown
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	F_080C4800
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_text_box_shown
    add	r1, r1, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_11:
    strb	r0, [r1, #0]
.L_skip_3:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
