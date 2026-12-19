.file "_F_080D3BBC.S"
.thumb
F_080D3BBC:
    push	{lr}
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017A4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #10
    bhi	.L_case_6
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case_2:
    bl	F_080D2D44
    b	.L_skip
.L_case:
    bl	F_080D3130
    b	.L_skip_2
.L_case_4:
    bl	F_080D3850
    b	.L_skip_2
.L_case_5:
    bl	F_080D40A8
    b	.L_skip_2
.L_case_7:
    bl	F_080D3AF4
    b	.L_skip_2
.L_case_9:
    bl	F_080D36AC
    b	.L_skip_2
.L_case_3:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18DE_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_2
    bl	F_080D3D58
.L_skip:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18DE_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_2
    bl	F_080D3750
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    bl	F_080D4374
    b	.L_skip_2
.L_case_6:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
