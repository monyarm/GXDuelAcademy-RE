.file "_F_08005354.S"
.thumb
F_08005354:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    ldr	r1, =0x0000022A
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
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
.L_case:
    movs	r0, #231
    lsl	r0, r0, #8
    bl	QueueDuelCommandNoArgs
    movs	r0, #4
    bl	F_080E25BC
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    bl	F_080E6E10
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r6, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r0, r6, r3
    movs	r5, #0
    str	r5, [r0, #0]
    ldr	r4, =REG_IME
    strh	r5, [r4, #0]
    ldr	r2, =REG_IE
    ldrh	r3, [r2, #0]
    ldr	r1, =0x0000FFFD
    add	r0, r1, #0
    and	r0, r3
    strh	r0, [r2, #0]
    movs	r3, #1
    strh	r3, [r4, #0]
    strh	r5, [r4, #0]
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =IrqHandlerTable
    str	r5, [r0, #4]
    strh	r3, [r4, #0]
    bl	BgResetOffsets
    bl	F_08029430
    ldr	r0, =0x0000022A
    add	r6, r6, r0
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_08009D20
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_08029430
    ldr	r2, =SysState
    ldr	r1, =0x0000022A
    add	r2, r2, r1
    b	.L_skip_5
    .ltorg
.L_case_3:
    bl	F_08009D30
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_08029430
    ldr	r2, =SysState
    ldr	r3, =0x0000022A
    add	r2, r2, r3
    b	.L_skip_5
    .ltorg
.L_case_4:
    bl	F_08009D4C
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_08029430
    ldr	r2, =SysState
    b	.L_skip_6
    .ltorg
.L_case_5:
    bl	F_08009D5C
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_08029430
    bl	StopMusic
    ldr	r2, =SysState
    ldr	r3, =SysState_unk_202_0
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_6:
    ldr	r0, =0x0000022A
    add	r2, r2, r0
.L_skip_5:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
