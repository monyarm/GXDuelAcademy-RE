.file "_F_080C59F8.S"
.thumb
F_080C59F8:
    push	{lr}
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
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #1
    b	.L_skip_2
    .ltorg
.L_case_2:
    bl	F_080C3090
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #12
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r2, #4]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #2
    b	.L_skip_2
    .ltorg
.L_case_3:
    .hword 0xF7FD
    .ifdef REGION_JP
    .hword 0xF830, 0x2800
    .else
    .hword 0xF8A2, 0x2800   @ strh.w	r2, [r2, #2048]	@ 0x800
    .endif
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #3
    b	.L_skip_2
    .ltorg
.L_case_4:
    bl	F_080C3140
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r2, #4]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0xF7FD
    .ifdef REGION_JP
    .hword 0xF806, 0x2800
    .else
    .hword 0xF878, 0x2800   @ ldr??.w	r2, [r8, <undefined>]
    .endif
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r0, #0
    strh	r0, [r2, #18]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #5
.L_skip_2:
    orr	r0, r1
    strb	r0, [r2, #16]
    b	.L_return
    .ltorg
.L_case_6:
    bl	F_080C3800
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =PdaScreen
    movs	r3, #0
    strh	r3, [r2, #18]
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
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
