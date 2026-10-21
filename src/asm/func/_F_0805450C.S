.file "_F_0805450C.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =str_select_1_card_on_the_field_as_a_target
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_3
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #44]
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0802AABC
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_5
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    lsl	r4, r0, #0
    lsl	r4, r0, #0
    .ltorg
.L_skip_5:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_6
    ldrb	r1, [r2, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    bgt	.L_skip_6
    cmp	r0, #5
    blt	.L_skip_6
    movs	r0, #1
    b	.L_return_2
.L_skip_6:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08051F10
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r1}
    bx	r1
