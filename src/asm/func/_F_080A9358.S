.file "_F_080A9358.S"
.thumb
F_080A9358:
    push	{r4, r5, lr}
    bl	F_080AA26C
    ldr	r4, =ScreenWork
    ldrb	r2, [r4, #1]
    movs	r0, #128
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    bl	F_08004768
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #127
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r5, r0, r1
    movs	r0, #8
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #0]
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #21
    lsr	r1, r1, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	F_080E46C0
    movs	r0, #1
    bl	F_080E6D88
.L_skip_3:
    movs	r0, #2
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #240
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_4
    .ltorg
.L_skip_6:
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_080A8530
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_4
.L_skip_5:
    bl	F_080A8938
.L_skip_4:
    ldr	r0, =ScreenWork
    ldrb	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080A8B7C
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    bl	F_080A9048
    b	.L_skip_8
.L_skip_9:
    bl	F_080A8DC4
.L_skip_8:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
