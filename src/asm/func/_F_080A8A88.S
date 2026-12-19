.file "_F_080A8A88.S"
.thumb
F_080A8A88:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    movs	r3, #0
    ldr	r0, =ScreenWork
    ldrh	r1, [r0, #0]
    lsl	r2, r1, #21
    lsr	r1, r2, #28
    add	r4, r0, #0
    cmp	r1, #5
    bls	.L_skip
    movs	r3, #1
.L_skip:
    lsr	r0, r2, #28
    movs	r1, #1
    lsl	r1, r0
    movs	r2, #9
    neg	r2, r2
    add	r0, r2, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #0
    cmp	r3, r5
    bne	.L_skip_2
    cmp	r2, r6
    beq	.L_skip_3
    movs	r0, #1
.L_skip_3:
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_2:
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #26
    lsr	r1, r0, #26
    cmp	r5, #0
    beq	.L_skip_5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #1
    b	.L_skip_6
    .ltorg
.L_skip_5:
    cmp	r6, #0
    beq	.L_skip_6
    lsl	r0, r1, #17
    lsr	r1, r0, #16
.L_skip_6:
    cmp	r3, #0
    beq	.L_skip_7
    add	r0, r1, #0
    movs	r1, #10
    bl	__udivsi3
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r4, #20]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #20]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #2
    b	.L_skip_8
.L_skip_7:
    cmp	r2, #0
    beq	.L_skip_9
    lsr	r1, r1, #1
    movs	r0, #63
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #20]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #20]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #1
.L_skip_8:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_10
.L_skip_9:
    movs	r0, #63
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #20]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #20]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_10:
    movs	r0, #1
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
