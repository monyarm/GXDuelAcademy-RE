.file "_F_080AD104.S"
.thumb
F_080AD104:
    push	{r4, r5, r6, lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1901
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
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
.L_case:
    ldr	r6, =SaveData
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r5, #1
    strh	r5, [r3, #0]
    bl	F_080A88AC
    bl	F_080A8810
    ldr	r4, =CardListScreen
    ldr	r3, =CardListScreen_related_shown
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r2, =0x00004AE8
.L_skip_3:
    add	r1, r6, r2
    add	r0, r0, r1
    bl	F_080A8820
    ldr	r3, =CardListScreen_unk_1901
    add	r4, r4, r3
    strb	r5, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    bl	F_080A88FC
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1901
    add	r0, r0, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    b	.L_skip_5
    .ltorg
.L_case_3:
    bl	F_080A9458
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r0, r2
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_skip_5
    .ltorg
.L_case_4:
    bl	F_080A947C
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_080A94DC
    ldr	r4, =CardListScreen
    ldr	r3, =CardListScreen_related_shown
    add	r4, r4, r3
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r1, =SaveData + SaveData_decks
    add	r0, r0, r1
    bl	F_080A94A0
    bl	F_080BA09C
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    bl	F_080ACBE0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r0, r2
    movs	r1, #4
    strb	r1, [r0, #0]
    bl	DrawCardListSprites
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    bl	F_080B056C
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =CardListScreen
    ldr	r3, =CardListScreen_unk_1901
    add	r0, r2, r3
    movs	r1, #0
    strb	r1, [r0, #0]
    add	r3, #1
    add	r0, r2, r3
    strb	r1, [r0, #0]
    ldr	r0, =CardListScreen_unk_1818_0
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #22
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =CardListQueue
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFF807
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
