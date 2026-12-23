.file "replaceMonsterOrSpellInTemplate.S"
.thumb
ReplaceMonsterOrSpellInTemplate:
    push	{r4, r5, r6, lr}
    add	r5, r1, #0
    add	r6, r2, #0
    add	r4, r0, #0
    ldr	r2, =DuelState + 0x43B
    b	.L_skip
    .ltorg
.L_loop:
    movs	r3, #0
    cmp	r0, #35
    bne	.L_case_2
    ldrb	r0, [r4, #1]
    sub	r0, #69
    cmp	r0, #14
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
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
    .word .L_case_2
    .word .L_case
    .word .L_case
.L_case_4:
    ldr	r1, =str_fmt_color_6
    add	r0, r2, #0
    bl	StrCopy
    add	r2, r0, #0
    ldr	r1, =SaveData + SaveData_packs + 0xC0
    bl	StrCopy
    add	r2, r0, #0
    ldr	r1, =str_fmt_color_7
    bl	StrCopy
    add	r2, r0, #0
    add	r4, #2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrb	r0, [r4, #2]
    cmp	r0, #49
    beq	.L_skip_2
    cmp	r0, #50
    beq	.L_skip_3
    b	.L_case_2
.L_skip_2:
    cmp	r5, #0
    beq	.L_case_2
    ldr	r1, =str_fmt_color_5
    add	r0, r2, #0
    bl	StrCopy
    add	r2, r0, #0
    add	r1, r5, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r6, #0
    beq	.L_case_2
    ldr	r1, =str_fmt_color_2
    add	r0, r2, #0
    bl	StrCopy
    add	r2, r0, #0
    add	r1, r6, #0
.L_skip_4:
    bl	StrCopy
    add	r2, r0, #0
    ldr	r1, =str_fmt_color_7
    bl	StrCopy
    add	r2, r0, #0
    add	r4, #3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r1, =str_fmt_color_5
    add	r0, r2, #0
    bl	StrCopy
    add	r2, r0, #0
    add	r1, r5, #0
    bl	StrCopy
    add	r2, r0, #0
    ldr	r1, =str_fmt_color_7
    bl	StrCopy
    add	r2, r0, #0
    add	r4, #2
    movs	r3, #1
.L_case_2:
    cmp	r3, #0
    bne	.L_skip
    ldrb	r0, [r4, #0]
    strb	r0, [r2, #0]
    add	r4, #1
    add	r2, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_loop
.L_skip_5:
    movs	r0, #0
    strb	r0, [r2, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
