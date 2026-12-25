.file "askCopyDeck.S"
.thumb
AskCopyDeck:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    movs	r5, #0
    movs	r6, #0
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_box_step
    add	r7, r4, r0
    ldrb	r3, [r7, #0]
    cmp	r3, #1
    beq	.L_skip
    cmp	r3, #1
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r3, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r3, #4
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    movs	r2, #0
    add	r7, r4, #0
    ldr	r1, =0x000018B8
    add	r1, r1, r7
    mov	r8, r1
.L_loop:
    ldr	r1, =0x00001822
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    add	r5, r2, #1
    cmp	r2, r0
    beq	.L_skip_9
    cmp	r2, #7
    beq	.L_skip_9
    lsl	r4, r6, #3
    add	r4, r4, r6
    lsl	r4, r4, #1
    add	r1, #6
    add	r0, r7, r1
    add	r4, r4, r0
    lsl	r1, r2, #3
    add	r1, r1, r2
    lsl	r1, r1, #2
    ldr	r0, =SaveData + SaveData_decks
    add	r1, r1, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r3, #8
    bl	FormatNumberedText
    lsl	r0, r6, #2
    add	r0, r8
    str	r4, [r0, #0]
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_9:
    add	r2, r5, #0
    cmp	r2, #7
    ble	.L_loop
    ldr	r0, =CardListTextBox
    ldr	r5, =ScreenWork
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r4, #6
    str	r4, [sp, #0]
    add	r1, r5, #0
    movs	r3, #5
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_where_will_you_copy_the_deck
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r0, =UnkRam_0203B4D0
    movs	r2, #136
    lsl	r2, r2, #2
    movs	r1, #22
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    add	r1, r5, #0
    movs	r3, #6
    bl	InitOptionPicker
    ldr	r4, =CardListScreen + 0x18B8
    movs	r0, #120
    str	r0, [sp, #0]
    movs	r0, #128
    str	r0, [sp, #4]
    add	r0, r6, #0
    movs	r1, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	SetPickerOptions
    add	r1, r4, #0
    add	r1, #54
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r4, #73
    movs	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x000018EE
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    bl	RunOptionPicker
    b	.L_skip_11
    .ltorg
.L_skip_10:
    bl	GetPickedOption
.L_skip_11:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldrh	r6, [r0, #28]
    neg	r0, r4
    orr	r0, r4
    lsr	r5, r0, #31
    add	r0, r5, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    ldr	r2, =CardListScreen
    mov	r8, r2
    sub	r0, r4, #1
    ldr	r4, =CardListScreen_related_shown
    add	r4, r8
    movs	r7, #15
    and	r0, r7
    lsl	r0, r0, #7
    ldr	r5, =0xFFFFF87F
    add	r2, r5, #0
    ldrh	r1, [r4, #0]
    and	r2, r1
    orr	r2, r0
    strh	r2, [r4, #0]
    lsl	r3, r2, #21
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    lsr	r1, r3, #28
    lsr	r0, r0, #28
    cmp	r1, r0
    bcc	.L_skip_14
    add	r0, r1, #0
    add	r0, #1
    and	r0, r7
    lsl	r0, r0, #7
    and	r2, r5
    orr	r2, r0
    strh	r2, [r4, #0]
.L_skip_14:
    ldrh	r4, [r4, #0]
    lsl	r5, r4, #21
    lsr	r0, r5, #28
    cmp	r0, #6
    bls	.L_skip_15
    bl	DisablePdaWindow
    ldr	r1, =CardListScreen_box_step
    add	r1, r8
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r2, =CardListScreen_rows_blended
    add	r2, r8
    sub	r0, #63
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r4, =SaveData
    lsr	r1, r5, #28
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r3, =0x00004B08
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #25
    lsr	r2, r2, #25
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r4
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #28
    add	r2, r2, r0
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r4
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmn	r0, r2
    beq	.L_skip_17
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
    ldr	r2, =str_the_deck_will_be_overwritten_ok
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
    ldr	r0, =CardListScreen_box_step
    add	r0, r8
    strb	r4, [r0, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    bl	DisablePdaWindow
    ldr	r1, =CardListScreen_box_step
    add	r1, r8
    movs	r0, #4
    strb	r0, [r1, #0]
.L_skip_13:
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r6, r0
    bne	.L_skip_18
    b	.L_skip_4
.L_skip_18:
    cmp	r6, #1
    beq	.L_skip_19
    cmp	r6, #2
    beq	.L_skip_20
    b	.L_skip_4
.L_skip_20:
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =0x000018EE
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_22
    bl	RunOptionPicker
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    bl	GetPickedOption
.L_skip_23:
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
    lsr	r5, r0, #31
    add	r0, r5, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_24
    bl	DisablePdaWindow
    cmp	r4, #1
    bne	.L_skip_25
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_box_step
    add	r0, r0, r1
    movs	r1, #4
    strb	r1, [r0, #0]
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_box_step
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r1, =CardListScreen_rows_blended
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
.L_skip_24:
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r6, r0
    beq	.L_skip_4
    cmp	r6, #1
    beq	.L_skip_19
    cmp	r6, #2
    beq	.L_skip_21
    b	.L_skip_4
    .ltorg
.L_skip_19:
    bl	EnablePdaWindow
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_text_box_shown
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_4
    .ltorg
.L_skip_21:
    bl	DisablePdaWindow
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_text_box_shown
    add	r1, r1, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x00001822
    add	r1, r4, r0
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #21
    lsr	r0, r0, #28
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    bl	CopySavedDeck
    strb	r5, [r7, #0]
    ldr	r0, =0x00001818
    add	r2, r4, r0
    movs	r0, #63
    neg	r0, r0
.L_skip_16:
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
.L_skip_4:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
