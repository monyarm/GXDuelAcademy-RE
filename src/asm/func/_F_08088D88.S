.file "_F_08088D88.S"
.thumb
F_08088D88:
    push	{r4, r5, lr}
    sub	sp, #132
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    add	r2, r1, #0
    cmp	r0, #9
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
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_2
    .word .L_case
    .word .L_case_5
    .word .L_case_5
.L_case_4:
    bl	F_08088D08
    b	.L_case
.L_case_3:
    ldr	r0, [r2, #0]
    ldr	r1, =CardListParams_required_count_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    bne	.L_skip
    b	.L_case
.L_skip:
    ldr	r5, =str_up_to_6_d_7_cards
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r5, =str_6_d_7_remaining
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, [r2, #0]
    ldr	r1, =CardListParams_required_count_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    beq	.L_case
    ldr	r5, =str_6_d_7_cards_remaining
.L_skip_2:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    bl	InitTextCanvas
    add	r4, sp, #4
    ldr	r1, =CardListParams
    ldr	r0, [r1, #0]
    lsl	r2, r0, #11
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_4
    sub	r2, r1, r0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r2, #0
.L_skip_5:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #0
    bl	F_080E2048
    ldr	r2, =0x0000200B
    movs	r0, #4
    movs	r1, #2
    add	r3, sp, #4
    bl	DrawText
    add	r4, sp, #4
    ldr	r1, =CardListParams
    ldr	r0, [r1, #0]
    lsl	r2, r0, #11
.L_loop_2:
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_6
    sub	r2, r1, r0
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r2, #0
.L_skip_7:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	F_080E2048
    movs	r0, #4
    movs	r1, #2
    movs	r2, #10
    add	r3, sp, #4
    bl	DrawText
    ldr	r0, =VRAM + 0xD3C0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =CardListScreen + 0x800
    add	r1, #46
    ldr	r3, =0x0000029E
    movs	r2, #6
.L_loop:
    strh	r3, [r1, #0]
    add	r3, #1
    add	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r1, #50
    add	r3, #22
    ldr	r0, =SysState
    movs	r2, #6
.L_skip_3:
    strh	r3, [r1, #0]
    add	r3, #1
    add	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_skip_3
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_case:
    add	sp, #132
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
