.file "_F_0801F4C0.S"
.thumb
F_0801F4C0:
    push	{lr}
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    sub	r0, #1
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip_2
    b	.L_return
.L_skip_2:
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
    bl	F_0801F484
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_return
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_return
.L_skip_5:
    movs	r0, #12
    bl	F_080E6DAC
    b	.L_return
.L_skip_3:
    movs	r0, #13
    bl	F_080E6DAC
    b	.L_return
.L_skip_6:
    movs	r0, #14
    bl	F_080E6DAC
    b	.L_return
.L_case_2:
    ldr	r1, =0x0000020A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    sub	r0, #60
    cmp	r0, #89
    bls	.L_skip_7
    b	.L_case_8
.L_skip_7:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_6
    .word .L_case_8
    .word .L_case_9
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_9
    .word .L_case_9
    .word .L_case_6
    .word .L_case_10
    .word .L_case_6
    .word .L_case_11
    .word .L_case_7
    .word .L_case_7
    .word .L_case_11
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_11
    .word .L_case_11
    .word .L_case_6
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_6
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_11
    .word .L_case_9
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
    .word .L_case_12
.L_case_10:
    movs	r0, #26
    bl	F_080E6DAC
    b	.L_return
.L_case_7:
    movs	r0, #25
    bl	F_080E6DAC
    b	.L_return
.L_case_13:
    movs	r0, #29
    bl	F_080E6DAC
    b	.L_return
.L_case_11:
    movs	r0, #27
    bl	F_080E6DAC
    b	.L_return
.L_case_9:
    movs	r0, #23
    bl	F_080E6DAC
    b	.L_return
.L_case_6:
    movs	r0, #24
    bl	F_080E6DAC
    b	.L_return
.L_case_12:
    movs	r0, #28
    bl	F_080E6DAC
    b	.L_return
.L_case_8:
    bl	F_0801F484
    cmp	r0, #1
    beq	.L_skip_8
    cmp	r0, #1
    bgt	.L_skip_9
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_return
.L_skip_9:
    cmp	r0, #2
    beq	.L_skip_11
    b	.L_return
.L_skip_10:
    movs	r0, #20
    bl	F_080E6DAC
    b	.L_return
.L_skip_8:
    movs	r0, #21
    bl	F_080E6DAC
    b	.L_return
.L_skip_11:
    movs	r0, #22
    bl	F_080E6DAC
    b	.L_return
.L_case_3:
    movs	r0, #6
    bl	F_080E6DAC
    b	.L_return
.L_case_4:
    ldr	r1, =0x0000020A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #48
    bhi	.L_skip_12
    movs	r0, #4
    bl	F_080E6DAC
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r0, #5
    bl	F_080E6DAC
    b	.L_return
.L_case_5:
    movs	r0, #8
    bl	F_080E6DAC
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
