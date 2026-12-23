.file "_F_08023A48.S"
.thumb
F_08023A48:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #280
    ldr	r0, =EffectContext
    ldr	r1, =0x000007CA
    add	r4, r0, r1
    ldrb	r3, [r4, #0]
    sub	r3, #1
    add	r6, r0, #0
    cmp	r3, #7
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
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
    ldr	r2, =0x00000544
    add	r5, r6, r2
    ldrb	r4, [r5, #0]
    movs	r3, #254
    and	r3, r4
    cmp	r3, #0
    bne	.L_skip_3
    ldr	r1, =0x000007CA
    add	r0, r6, r1
    strb	r3, [r0, #0]
    movs	r0, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    lsl	r1, r4, #24
    lsr	r2, r1, #25
    ldr	r3, =0x00000545
    add	r0, r6, r3
    movs	r3, #0
    strb	r2, [r0, #0]
    add	r1, r2, #0
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    and	r0, r4
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r2, =0x000007CB
    add	r0, r6, r2
    strb	r3, [r0, #0]
    ldr	r3, =0x000007CA
    add	r1, r6, r3
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_case_2:
    ldr	r0, =0x00000544
    add	r5, r6, r0
    ldrb	r1, [r5, #0]
    lsl	r2, r1, #24
    lsr	r0, r2, #25
    cmp	r0, #1
    bhi	.L_skip_5
    ldr	r2, =0x000007CA
    add	r1, r6, r2
    ldrb	r0, [r1, #0]
    add	r0, #4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r0, =0x0000F061
    lsr	r1, r2, #25
    bl	QueueDuelCommandOneArg
    movs	r4, #0
    ldrb	r5, [r5, #0]
    lsr	r0, r5, #1
    cmp	r4, r0
    bge	.L_skip_9
    add	r5, sp, #24
    ldr	r0, =0x00000544
    add	r7, r6, r0
    movs	r1, #193
    lsl	r1, r1, #2
    add	r6, r6, r1
.L_loop:
    strh	r4, [r5, #0]
    mov	r0, sp
    add	r0, #26
    add	r1, r6, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F062
    add	r1, r5, #0
    movs	r2, #26
    bl	QueueDuelCommand
    add	r6, #24
    add	r4, #1
    ldrb	r2, [r7, #0]
    lsr	r0, r2, #1
    cmp	r4, r0
    blt	.L_loop
.L_skip_9:
    ldr	r0, =0x0000F063
    ldr	r1, =EffectContext
    ldr	r3, =0x00000544
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsr	r1, r1, #1
    bl	QueueDuelCommandOneArg
    ldr	r1, =DuelEngine
    ldr	r0, =0x00000352
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_case_3:
    ldr	r4, =EffectContext + EffectContext_chain + 0x30
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080083F8
    ldr	r0, =0x000004C6
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_loop_2:
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_case_4:
    bl	F_080084A4
    cmp	r0, #0
    bne	.L_loop_2
    ldr	r0, =EffectContext
    ldr	r1, =0x000007CA
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =DuelEngine
    ldr	r3, =0x00000352
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_loop_2
.L_skip_10:
    ldr	r0, =0x000007CA
    add	r1, r6, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_case_6:
    ldr	r1, =0x00000544
    add	r5, r6, r1
    ldrb	r2, [r5, #0]
    lsr	r0, r2, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    movs	r3, #187
    lsl	r3, r3, #2
    add	r4, r6, r3
    add	r1, r1, r4
    mov	r0, sp
    movs	r2, #24
    bl	LoadDataInWordChuncks
    mov	r3, sp
    mov	r0, sp
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    mov	r1, sp
    movs	r2, #255
    lsl	r2, r2, #1
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    ldrb	r5, [r5, #0]
    lsr	r0, r5, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r4
    mov	r0, sp
    bl	SetPendingCardEffectArgs
    ldr	r0, =0x000007BC
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x000007CA
    add	r1, r6, r2
    ldrb	r0, [r1, #0]
    add	r0, #1
.L_skip_6:
    strb	r0, [r1, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    .hword 0x2001
    bl	F_08059B64
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_8:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007CA
    add	r0, r0, r3
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    b	.L_loop_2
    .ltorg
.L_case_8:
    ldr	r1, =0x00000544
    add	r0, r6, r1
    ldr	r2, =0x00000545
    add	r1, r6, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bls	.L_skip_11
    ldr	r3, =0x000007CA
    add	r1, r6, r3
    movs	r0, #1
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =0x000007CA
    add	r0, r6, r1
    movs	r4, #0
    strb	r4, [r0, #0]
    bl	F_0802F9C4
    ldr	r3, =0x000007CC
    add	r2, r6, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x000007CD
    add	r0, r6, r2
    strb	r4, [r0, #0]
    b	.L_loop_2
    .ltorg
.L_skip_2:
    ldr	r3, =0x00000544
    add	r1, r6, r3
    movs	r2, #254
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =0x000007CC
    add	r1, r6, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    movs	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_4
    .ltorg
.L_skip_13:
    ldr	r2, =0x000007CA
    add	r1, r6, r2
    movs	r0, #0
.L_skip_12:
    strb	r0, [r1, #0]
.L_skip_4:
    add	sp, #280
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
