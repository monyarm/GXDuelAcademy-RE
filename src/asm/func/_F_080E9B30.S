.file "_F_080E9B30.S"
.thumb
F_080E9B30:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =TimedDuelScreen
    ldrb	r0, [r5, #23]
    lsl	r2, r0, #28
    lsr	r1, r2, #28
    lsl	r0, r1, #1
    add	r0, r0, r1
    add	r0, #3
    lsl	r7, r0, #3
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r6, #7
    add	r0, r6, #0
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r4, r0, #1
    orr	r4, r1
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
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r4, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_return
.L_skip_3:
    ldrh	r1, [r5, #30]
    lsl	r0, r1, #19
    lsr	r2, r0, #16
    cmp	r2, #39
    bhi	.L_skip_8
    add	r0, r1, #1
    strh	r0, [r5, #30]
    ldr	r1, =REG_BG2VOFS
    movs	r3, #128
    lsl	r3, r3, #1
    add	r0, r3, #0
    sub	r0, r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, =REG_BG2VOFS
    movs	r0, #216
    strh	r0, [r1, #0]
    movs	r0, #0
    bl	F_080EA6E4
    movs	r0, #60
    strh	r0, [r5, #30]
    ldrb	r3, [r5, #27]
    lsr	r0, r3, #7
    add	r1, r6, #0
    ldrb	r2, [r5, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #27]
    lsr	r1, r1, #17
    and	r1, r6
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r5, #28]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #28]
.L_skip_9:
    movs	r0, #1
    bl	F_080EB064
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080EA678
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =VRAM + 0x800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    movs	r0, #0
    strh	r0, [r5, #30]
    ldrb	r3, [r5, #27]
    lsr	r0, r3, #7
    add	r1, r6, #0
    ldrb	r2, [r5, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    and	r4, r1
    lsl	r2, r4, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #27]
    lsr	r1, r1, #1
    and	r1, r6
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r5, #28]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #28]
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r5, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r1, r0, #0
    movs	r0, #20
    bl	F_080EACBC
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r5, [r5, #23]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r2, r0, #0
    movs	r0, #0
    movs	r1, #20
    bl	F_080EA814
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
    bl	F_080EB064
    b	.L_return
.L_skip_5:
    add	r1, r7, #0
    sub	r1, #20
    lsl	r1, r1, #16
    ldrh	r0, [r5, #30]
    add	r0, #1
    strh	r0, [r5, #30]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #19
    cmp	r0, r1
    bls	.L_skip_11
    movs	r0, #136
    lsl	r0, r0, #1
    bl	F_080EA6E4
    bl	F_080EA7DC
    movs	r0, #0
    strh	r0, [r5, #30]
    ldrb	r3, [r5, #27]
    lsr	r0, r3, #7
    add	r1, r6, #0
    ldrb	r2, [r5, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #27]
    lsr	r1, r1, #17
    and	r1, r6
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r5, #28]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #28]
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r5, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r1, r0, #0
    add	r0, r7, #0
    bl	F_080EACBC
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r5, [r5, #23]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r2, r0, #0
    movs	r0, #0
    add	r1, r7, #0
    bl	F_080EA814
    bl	F_080EA540
    b	.L_return
.L_skip_11:
    ldrh	r0, [r5, #30]
    lsl	r4, r0, #3
    add	r4, #20
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080EACBC
    ldrh	r1, [r5, #30]
    lsl	r4, r1, #3
    add	r4, #20
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r5, [r5, #23]
    lsl	r2, r5, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r2, r0, #0
    movs	r0, #0
    add	r1, r4, #0
    bl	F_080EA814
    b	.L_return
.L_skip_7:
    bl	F_080EA540
    cmp	r0, #0
    beq	.L_skip_12
    movs	r0, #121
    neg	r0, r0
    ldrb	r2, [r5, #27]
    and	r0, r2
    movs	r1, #8
    orr	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r5, #27]
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r5, #28]
    and	r0, r3
    strb	r0, [r5, #28]
    movs	r0, #1
    bl	F_080EAFB0
    b	.L_return
.L_skip_12:
    movs	r0, #0
    bl	F_080EAFB0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
