.file "_F_080B47AC.S"
.thumb
F_080B47AC:
    push	{lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    sub	r0, #1
    cmp	r0, #10
    bhi	.L_skip_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_3
    .word .L_skip_3
    .word .L_case_4
    .word .L_case_5
    .word .L_skip_3
    .word .L_skip_3
    .word .L_skip_3
    .word .L_case_2
    .word .L_skip_3
    .word .L_case_6
.L_case:
    movs	r0, #35
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_loop:
    movs	r0, #1
    b	.L_skip_4
.L_case_2:
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop
    .ltorg
.L_skip:
    movs	r0, #2
    bl	PlaySfx
    b	.L_loop
.L_case_3:
    movs	r0, #22
    movs	r1, #0
    b	.L_skip_2
.L_case_4:
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #19
    movs	r1, #0
    b	.L_skip_2
.L_case_5:
    movs	r0, #32
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #19
    movs	r1, #0
    b	.L_skip_2
.L_case_6:
    ldr	r0, =CardListData
    ldr	r1, =0x0000E18A
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #28
    movs	r0, #34
.L_skip_2:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #2
    bl	PlaySfx
    b	.L_loop
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_skip_4:
    pop	{r1}
    bx	r1
    .hword 0x0000
