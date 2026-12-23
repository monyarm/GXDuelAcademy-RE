.file "_F_080C1508.S"
.thumb
F_080C1508:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r5, =CardListScreen + 0x800
    add	r0, r5, #0
    movs	r1, #128
    bl	FastClearMemory
    movs	r6, #32
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x0000200A
    ldr	r4, =str_current_forbidden_limited_card_list
    movs	r0, #10
    movs	r1, #3
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    movs	r1, #3
    movs	r2, #11
    add	r3, r4, #0
    bl	DrawText
.L_loop_3:
    ldr	r0, =VRAM + 0x80C0
    movs	r1, #0
    bl	CopyTextToBg
    add	r4, r5, #0
    movs	r1, #6
    movs	r0, #32
.L_loop:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    cmp	r6, #0
    beq	.L_skip
    add	r0, r6, #0
.L_loop_2:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip:
    ldr	r0, =CardListData
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_return
.L_skip_4:
    ldr	r4, =str_forbidden_cards
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r4, =str_limited_cards
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r4, =str_semi_limited_cards
.L_skip_7:
    movs	r6, #16
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x0000200A
    movs	r0, #10
    movs	r1, #3
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    movs	r1, #3
    movs	r2, #11
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =VRAM + 0xD3C0
.L_skip_5:
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r4, =CardListScreen + 0x880
    add	r0, r4, #0
    movs	r1, #128
    bl	FastClearMemory
    ldr	r1, =0x0000029E
    movs	r0, #16
.L_loop_4:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_4
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    cmp	r6, #0
    beq	.L_return
    add	r0, r6, #0
.L_loop_5:
    strh	r1, [r4, #0]
    add	r1, #1
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_5
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
