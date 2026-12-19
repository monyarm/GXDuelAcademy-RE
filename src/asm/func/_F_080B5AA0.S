.file "_F_080B5AA0.S"
.thumb
F_080B5AA0:
    push	{lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    sub	r0, #3
    cmp	r0, #13
    bhi	.L_case_2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    bl	F_080B56F4
    b	.L_return
.L_case_6:
    bl	F_080AD104
    b	.L_return
.L_case_3:
    bl	F_080B58B4
    b	.L_return
.L_case_5:
    bl	F_080AC5E8
    bl	F_080B9598
    b	.L_return
.L_case_4:
    bl	F_080ACA14
    bl	F_080B9598
    b	.L_return
.L_case_7:
    bl	F_080B6250
    bl	F_080B9598
    bl	F_080B002C
    b	.L_return
.L_case_2:
    ldr	r2, =UnkRam_0203B520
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
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
