.file "_F_0806BF38.S"
.thumb
F_0806BF38:
    push	{r4, r5, lr}
    ldr	r2, =MonsterRecord
    add	r0, r2, #0
    add	r0, #94
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r2, [r2, #3]
    lsl	r0, r2, #31
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_6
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
    .word .L_case_7
    .word .L_case_8
.L_case:
    .ifdef REGION_JP
    .hword 0xF002, 0xFFC4
    .else
    .hword 0xF002, 0xFFCE   @ bllt	0x806ef38
    .endif
    b	.L_skip_4
.L_case_2:
    bl	F_0806F308
    b	.L_skip_4
.L_case_4:
    bl	F_08071180
    b	.L_skip_4
.L_case_3:
    bl	F_0806F418
    b	.L_skip_4
.L_case_5:
    bl	F_0806F530
    b	.L_skip_4
.L_case_7:
    bl	F_0806F6AC
    b	.L_skip_4
.L_case_8:
    bl	F_08071518
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =UnkRam_02020630
    movs	r1, #212
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
.L_skip_4:
    cmp	r0, #0
    bne	.L_case_6
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r5, =MonsterRecord
    add	r4, r5, #0
    add	r4, #94
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #8
    movs	r1, #255
    movs	r2, #0
    bl	QueueActionParams
    bl	F_0801F4C0
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    ldrb	r5, [r5, #3]
    lsl	r0, r5, #31
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x0000F05B
    bl	QueueDuelCommandNoArgs
.L_skip:
    ldr	r0, =MonsterRecord
    add	r0, #94
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
