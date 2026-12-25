.file "runPdaSavePage.S"
.thumb
RunPdaSavePage:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r1, =PdaScreen
    ldrb	r2, [r1, #16]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r3, r1, #0
    cmp	r0, #8
    bls	.L_skip
    b	.L_case_8
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_6
.L_case:
    bl	DrawPdaMenu
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_case_8
.L_skip_2:
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #1
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r0, =ScreenWork + 0x30
    ldr	r4, =PdaTextBox
    movs	r1, #6
    str	r1, [sp, #0]
    add	r1, r4, #0
    movs	r2, #128
    movs	r3, #1
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_save_game_data_ok
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r0, =UnkRam_0202B120
    movs	r1, #22
    str	r1, [sp, #0]
    movs	r1, #2
    str	r1, [sp, #4]
    add	r1, r4, #0
    movs	r2, #64
    movs	r3, #2
    bl	InitOptionPicker
    movs	r0, #1
    movs	r1, #120
    movs	r2, #128
    bl	PickYesOrNo
    ldr	r2, =PdaScreen
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
.L_loop:
    strb	r0, [r2, #16]
    b	.L_case_8
    .ltorg
.L_case_3:
    movs	r0, #0
    bl	RunTextBox
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r0, #1
    bhi	.L_skip_4
    b	.L_case_8
.L_skip_4:
    bl	ShowPickerWindow
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #3
.L_skip_3:
    orr	r1, r2
    strb	r1, [r0, #16]
    b	.L_case_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	RunOptionPicker
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    bl	RunTextBox
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #4
    orr	r1, r2
    strb	r1, [r0, #16]
    bl	HidePickerWindow
    b	.L_case_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
    bl	RunTextBox
    b	.L_case_8
.L_case_5:
    bl	GetPickedOption
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #1
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_case_8
    ldr	r4, =PdaScreen
    movs	r6, #16
    neg	r6, r6
    add	r0, r6, #0
    ldrb	r1, [r4, #16]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #16]
    cmp	r5, #1
    bne	.L_case_8
    ldr	r0, =ScreenWork + 0x30
    ldr	r1, =PdaTextBox
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #128
    movs	r3, #1
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_saving_data_now
    movs	r1, #0
    bl	ShowTextBoxFitted
    add	r0, r6, #0
    ldrb	r2, [r4, #16]
    and	r0, r2
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r4, #16]
    movs	r0, #0
    strh	r0, [r4, #18]
    b	.L_case_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    movs	r1, #1
    ldrh	r0, [r3, #18]
    cmp	r0, #59
    bhi	.L_skip_6
    add	r0, #1
    strh	r0, [r3, #18]
    cmp	r0, #60
    bne	.L_skip_7
    bl	F_080C6514
.L_skip_7:
    movs	r1, #0
.L_skip_6:
    add	r0, r1, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_case_8
    ldr	r2, =PdaScreen
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r2, #16]
    movs	r0, #0
    strh	r0, [r2, #18]
    b	.L_case_8
    .ltorg
.L_case_6:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #16]
    and	r0, r2
    strb	r0, [r3, #16]
    movs	r2, #0
    str	r2, [r3, #20]
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r3, #1]
    and	r0, r1
    strb	r0, [r3, #1]
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFE07FFF
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r3, #0]
    strh	r2, [r3, #4]
.L_case_8:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
