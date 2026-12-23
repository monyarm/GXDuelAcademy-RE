.file "_F_080C8D98.S"
.thumb
F_080C8D98:
    push	{r4, r5, r6, lr}
    ldr	r5, =TimedDuelScreen
    ldrb	r0, [r5, #10]
    lsl	r2, r0, #28
    lsr	r0, r2, #28
    lsl	r1, r0, #1
    add	r1, r1, r0
    add	r1, #3
    lsl	r6, r1, #3
    ldrh	r1, [r5, #12]
    lsl	r0, r1, #22
    lsr	r4, r0, #28
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	F_080C8940
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =VRAM + 0x800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    strh	r4, [r5, #14]
    ldrh	r2, [r5, #12]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =~TimedDuelSelect_list_substep_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #12]
    ldrb	r0, [r5, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    movs	r0, #12
    bl	F_080C99FC
    ldrb	r5, [r5, #10]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    movs	r0, #0
    movs	r1, #12
    bl	F_080C95B4
    b	.L_return
    .ltorg
.L_skip_5:
    movs	r0, #0
    bl	F_080C9AB4
    b	.L_return
.L_skip:
    add	r1, r6, #0
    sub	r1, #12
    lsl	r1, r1, #16
    ldrh	r0, [r5, #14]
    add	r0, #1
    strh	r0, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #19
    cmp	r0, r1
    bls	.L_skip_6
    movs	r0, #136
    lsl	r0, r0, #1
    bl	F_080C89AC
    bl	F_080C9590
    movs	r0, #0
    strh	r0, [r5, #14]
    ldrh	r2, [r5, #12]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFFC3F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #12]
    ldrb	r0, [r5, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_080C99FC
    ldrb	r5, [r5, #10]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    movs	r0, #0
    add	r1, r6, #0
    bl	F_080C95B4
    bl	F_080C87A0
    b	.L_return
    .ltorg
.L_skip_6:
    ldrh	r1, [r5, #14]
    lsl	r0, r1, #3
    add	r0, #12
    lsr	r1, r2, #28
    bl	F_080C99FC
    ldrh	r0, [r5, #14]
    lsl	r1, r0, #3
    add	r1, #12
    ldrb	r5, [r5, #10]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    movs	r0, #0
    bl	F_080C95B4
    b	.L_return
.L_skip_4:
    bl	F_080C87A0
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r5, #12]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r5, #12]
    ldr	r0, =0xFFFFFC3F
    ldrh	r1, [r5, #12]
    and	r0, r1
    strh	r0, [r5, #12]
    movs	r0, #1
    bl	F_080C9A50
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
    bl	F_080C9A50
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
