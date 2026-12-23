.file "_F_080C5B34.S"
.thumb
F_080C5B34:
    push	{r4, r5, lr}
    ldr	r0, =PdaScreen
    ldrb	r0, [r0, #16]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #5
    bls	.L_skip
    b	.L_return
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    bl	F_080C4E78
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_return
.L_skip_2:
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #1
    orr	r1, r2
    strb	r1, [r0, #16]
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r2, =SysState
    ldr	r4, =SysState_unk_222_0
    add	r0, r2, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    movs	r5, #137
    lsl	r5, r5, #2
    add	r3, r2, r5
    ldrh	r4, [r3, #0]
    lsl	r1, r4, #17
    lsr	r1, r1, #24
    sub	r5, #1
    add	r2, r2, r5
    ldrb	r2, [r2, #0]
    lsr	r4, r2, #7
    movs	r2, #127
    ldrb	r5, [r3, #0]
    and	r2, r5
    lsl	r2, r2, #1
    orr	r2, r4
    ldr	r3, [r3, #0]
    lsl	r3, r3, #9
    lsr	r3, r3, #24
    bl	F_080C23E4
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #2
    b	.L_skip_3
    .ltorg
.L_case_3:
    bl	F_080C2624
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r4, [r2, #16]
    and	r0, r4
    movs	r1, #3
    b	.L_skip_3
    .ltorg
.L_case_4:
    bl	ScrollDuelistBio
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r5, [r2, #16]
    and	r0, r5
    movs	r1, #4
    b	.L_skip_3
    .ltorg
.L_case_5:
    bl	F_080C27A8
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #5
.L_skip_3:
    orr	r0, r1
    strb	r0, [r2, #16]
    b	.L_return
    .ltorg
.L_case_6:
    bl	F_080C2804
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =SysState
    ldr	r2, =SysState_unk_222_0
    add	r1, r1, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r2, =PdaScreen
    movs	r3, #0
    strh	r3, [r2, #18]
    movs	r0, #16
    neg	r0, r0
    ldrb	r5, [r2, #16]
    and	r0, r5
    strb	r0, [r2, #16]
    str	r3, [r2, #20]
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    strh	r3, [r2, #4]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
