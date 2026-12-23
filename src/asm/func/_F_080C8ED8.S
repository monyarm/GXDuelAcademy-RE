.file "_F_080C8ED8.S"
.thumb
F_080C8ED8:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =TimedDuelScreen
    ldrb	r0, [r5, #10]
    lsl	r2, r0, #28
    lsr	r0, r2, #28
    lsl	r1, r0, #1
    add	r1, r1, r0
    add	r1, #3
    lsl	r6, r1, #3
    add	r7, r6, #0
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
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	F_080C8804
    cmp	r0, #0
    beq	.L_skip_5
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
    ldr	r0, =VRAM + 0x800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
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
    b	.L_return
    .ltorg
.L_skip_5:
    ldrh	r1, [r5, #14]
    cmp	r1, #1
    bhi	.L_skip_6
    ldrb	r5, [r5, #10]
    lsl	r1, r5, #28
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_080C99FC
.L_skip_6:
    movs	r0, #0
    bl	F_080C9A50
    b	.L_return
.L_skip:
    add	r1, r6, #0
    sub	r1, #12
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldrh	r0, [r5, #14]
    add	r0, #1
    strh	r0, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #19
    cmp	r0, r1
    bls	.L_skip_7
    movs	r0, #136
    lsl	r0, r0, #1
    bl	F_080C89AC
    ldrb	r1, [r5, #10]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    bl	F_080C9820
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
    sub	r4, r6, r4
    ldrb	r0, [r5, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r4, #0
    bl	F_080C99FC
    ldrb	r5, [r5, #10]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    movs	r0, #0
    add	r1, r4, #0
    bl	F_080C95B4
    b	.L_return
    .ltorg
.L_skip_7:
    ldrh	r1, [r5, #14]
    lsl	r0, r1, #3
    sub	r0, r7, r0
    lsr	r1, r2, #28
    bl	F_080C99FC
    ldrh	r0, [r5, #14]
    lsl	r1, r0, #3
    sub	r1, r7, r1
    ldrb	r5, [r5, #10]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    movs	r0, #0
    bl	F_080C95B4
    b	.L_return
.L_skip_4:
    bl	F_080C88DC
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #0
    strh	r0, [r5, #14]
    ldr	r0, =0xFFFFFC3F
    ldrh	r1, [r5, #12]
    and	r0, r1
    strh	r0, [r5, #12]
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r5, #12]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r5, #12]
    movs	r0, #1
    bl	F_080C9AB4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
    bl	F_080C9AB4
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
