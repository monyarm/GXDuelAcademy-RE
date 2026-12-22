.file "_F_08004768.S"
.thumb
F_08004768:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, .L_pool
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldrh	r0, [r4, #28]
    cmp	r0, #4
    bhi	.L_skip_2
    lsl	r0, r0, #2
    ldr	r1, .L_pool_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word SysState
.L_pool_2:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r0, #120
    strh	r0, [r4, #32]
    ldrh	r2, [r4, #16]
    lsl	r0, r2, #2
    add	r0, #160
    strh	r0, [r4, #34]
    movs	r0, #15
    strh	r0, [r4, #30]
    add	r1, r4, #0
    add	r1, #36
    sub	r0, #17
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
.L_case_2:
    ldrh	r0, [r4, #30]
    sub	r0, #1
    strh	r0, [r4, #30]
    movs	r0, #120
    strh	r0, [r4, #32]
    ldrh	r1, [r4, #16]
    lsl	r0, r1, #2
    add	r0, #80
    ldrh	r2, [r4, #30]
    mul	r0, r2
    movs	r1, #15
    bl	Div
    add	r0, #80
    strh	r0, [r4, #34]
    b	.L_skip_4
.L_case_3:
    ldr	r0, [r4, #20]
    movs	r1, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r2, r0
    sub	r0, #70
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_5:
    add	r1, r4, #0
    add	r1, #36
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_6:
    movs	r0, #15
    strh	r0, [r4, #30]
    add	r1, r4, #0
    add	r1, #36
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
.L_case_4:
    ldrh	r0, [r4, #30]
    sub	r0, #1
    strh	r0, [r4, #30]
    movs	r0, #120
    strh	r0, [r4, #32]
    ldrh	r1, [r4, #16]
    lsl	r0, r1, #2
    add	r0, #80
    ldrh	r2, [r4, #30]
    mul	r0, r2
    movs	r1, #15
    bl	Div
    ldrh	r2, [r4, #16]
    lsl	r1, r2, #2
    sub	r0, #160
    sub	r1, r1, r0
    strh	r1, [r4, #34]
.L_skip_4:
    ldrh	r0, [r4, #30]
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_3:
    ldrh	r0, [r4, #28]
    add	r0, #1
    strh	r0, [r4, #28]
    b	.L_skip_2
.L_case_5:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    cmp	r5, #1
    bne	.L_skip_7
    add	r1, r4, #0
    add	r1, #36
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_7:
    ldr	r0, [r4, #20]
    movs	r1, #1
.L_pool_3:
    .word 0x28004008
    beq	.L_skip_8
    movs	r1, #32
    ldrsh	r0, [r4, r1]
    movs	r2, #34
    ldrsh	r1, [r4, r2]
    bl	F_080044A0
    b	.L_skip_9
.L_skip_8:
    movs	r1, #32
    ldrsh	r0, [r4, r1]
    movs	r2, #34
    ldrsh	r1, [r4, r2]
    bl	F_08004334
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
F_080048A8:
    push	{r4, r5, lr}
    ldr	r1, .L_pool_4
    ldr	r2, .L_pool_5
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r3, r1, #0
    cmp	r0, #0
    .hword 0xD141   @ bne.n	0x8004940
    ldr	r0, .L_pool_6
    ldr	r4, .L_pool_7
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    beq	.L_skip_11
    cmp	r0, #80
    bgt	.L_skip_12
    cmp	r0, #65
    beq	.L_skip_11
    .hword 0xE036   @ b.n	0x8004940
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_4:
    .word Duelist
.L_pool_5:
    .word 0x00005634
.L_pool_6:
    .word SysState
.L_pool_7:
    .word 0x0000020A
.L_skip_12:
    cmp	r0, #129
    beq	.L_skip_13
    .hword 0xE02A   @ b.n	0x8004940
.L_skip_11:
    ldr	r2, .L_pool_8
    movs	r0, #63
    ldrb	r5, [r2, #31]
    and	r0, r5
    strb	r0, [r2, #31]
    add	r1, r2, #0
    add	r1, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r1, #9
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_pool_9
    add	r3, r3, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_10
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_8:
    .word DuelState
.L_pool_9:
    .word 0x00005634
.L_pool_10:
    .word 0xFF807FFF
.L_skip_13:
    .hword 0xF003
    .ifdef REGION_JP
    .hword 0xF80C, 0x4B08
    .else
    .hword 0xF85A, 0x4B08   @ ldr.w	r4, [sl], #8
    .endif
    ldr	r4, .L_pool_12
    ldrb	r1, [r4, #0]
    lsr	r2, r1, #7
    movs	r0, #2
    neg	r0, r0
.L_pool_11:
    .word 0x4028785D
    orr	r0, r2
    strb	r0, [r3, #1]
    movs	r0, #128
    orr	r1, r0
    strb	r1, [r4, #0]
    movs	r0, #1
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    add	r2, pc, #192
    lsl	r0, r0, #8
.L_pool_12:
    .word SaveData
