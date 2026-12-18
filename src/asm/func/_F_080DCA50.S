.file "_F_080DCA50.S"
.thumb
F_080DCA50:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #12
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    add	r0, r4, #0
    movs	r1, #7
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r2, sp, #4
    add	r3, sp, #8
    add	r0, r4, #0
    mov	r1, sp
    bl	F_080DC970
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r1, =str_6_d_7
    add	r0, r5, #0
    bl	F_080E1E08
    ldr	r1, =calendar_month_table
    ldr	r0, [sp, #4]
    sub	r0, #1
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    movs	r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, [sp, #8]
    cmp	r0, #9
    bgt	.L_skip_2
    movs	r0, #32
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r1, #10
    bl	F_080F240C
    add	r0, #48
.L_skip_3:
    strb	r0, [r5, #4]
    ldr	r0, [sp, #8]
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r5, #5]
    cmp	r6, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r0, #10
    ldr	r2, =calendar_weekday_table
    lsl	r1, r7, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #2
    bl	LoadDataInWordChuncks
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    strb	r6, [r5, #8]
    b	.L_skip_5
.L_skip:
    ldr	r1, =str_6_d_7
    ldr	r2, [sp, #8]
    add	r0, r5, #0
    bl	ReplaceIntegerInTemplate
    ldr	r0, [sp, #8]
    sub	r0, #1
    cmp	r0, #30
    bhi	.L_case_4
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
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case
.L_case:
    ldr	r1, =str_st
    b	.L_skip_6
    .ltorg
.L_case_2:
    ldr	r1, =str_nd
    b	.L_skip_6
    .ltorg
.L_case_3:
    ldr	r1, =str_rd
.L_skip_6:
    add	r0, r5, #0
    bl	F_080E1E20
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =str_th
    add	r0, r5, #0
    bl	F_080E1E20
.L_skip_7:
    ldr	r0, =calendar_month_table
    ldr	r1, [sp, #4]
    sub	r1, #1
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    add	r0, r5, #0
    bl	F_080E1E20
    cmp	r6, #0
    beq	.L_skip_5
    ldr	r1, =str_item_10
    add	r0, r5, #0
    bl	F_080E1E20
    ldr	r1, =calendar_weekday_table
    lsl	r0, r7, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_080E1E20
.L_skip_5:
    add	sp, #12
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
