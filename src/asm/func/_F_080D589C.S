.file "_F_080D589C.S"
.thumb
F_080D589C:
    push	{r4, r5, lr}
    ldr	r4, =0xFFFFF7F8
    add	sp, r4
    ldr	r1, =str_you_need_6_d_7_dp_to_acquire_this_card_w
    ldr	r4, =ScreenWork
    ldr	r2, [r4, #12]
    add	r0, sp, #8
    bl	ReplaceNumberInTemplate
    ldr	r0, =PasswordTextBox
    ldr	r5, =UnkRam_0202B540
    movs	r2, #176
    lsl	r2, r2, #2
    movs	r1, #6
    str	r1, [sp, #0]
    add	r1, r5, #0
    movs	r3, #15
    bl	InitTextBox
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, sp, #8
    bl	ShowTextBoxFitted
    ldr	r0, =UnkRam_0202B4F0
    movs	r2, #160
    lsl	r2, r2, #2
    movs	r1, #22
    str	r1, [sp, #0]
    movs	r1, #4
    str	r1, [sp, #4]
    add	r1, r5, #0
    movs	r3, #14
    bl	InitOptionPicker
    ldr	r2, =password_messages + 4 + 0xC
    movs	r0, #120
    str	r0, [sp, #0]
    movs	r0, #128
    str	r0, [sp, #4]
    movs	r0, #3
    movs	r1, #0
    movs	r3, #0
    bl	SetPickerOptions
    movs	r0, #65
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #16]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #17]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #17]
    ldr	r3, =0x00000808
    add	sp, r3
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
