.file "_F_0800B398.S"
.thumb
F_0800B398:
    push	{r4, lr}
    ldr	r1, =DuelState
    ldrh	r4, [r1, #8]
    ldr	r0, [r1, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r2, r1, #0
    cmp	r0, #37
    beq	.L_skip
    cmp	r0, #37
    bgt	.L_skip_2
    cmp	r0, #36
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #38
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r2, #14]
    cmp	r0, #5
    bls	.L_skip_7
    b	.L_return
.L_skip_7:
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
    movs	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_return
.L_skip_8:
    ldr	r1, =DuelFieldState
    ldr	r2, =0x00008040
    add	r0, r2, #0
    ldrh	r3, [r1, #4]
    orr	r0, r3
    strh	r0, [r1, #4]
    movs	r0, #0
    bl	F_08084328
    b	.L_skip_9
    .ltorg
.L_case_2:
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_return
.L_case_3:
    bl	F_080843F0
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_return
.L_skip_10:
    b	.L_skip_9
.L_case_4:
    bl	F_08084430
    b	.L_skip_11
.L_case_5:
    bl	F_08009E7C
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_return
.L_skip_12:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x00007FBF
    ldrh	r3, [r1, #4]
    and	r0, r3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r0, [r2, #14]
    cmp	r0, #8
    bls	.L_skip_14
    b	.L_return
.L_skip_14:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_6
.L_case_7:
    bl	F_08084440
    ldr	r1, =DuelFieldState
    movs	r0, #64
    ldrh	r3, [r1, #4]
    orr	r0, r3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    add	r0, r4, #0
    bl	F_08084460
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_return
.L_skip_15:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    cmp	r4, #5
    beq	.L_skip_16
    b	.L_return
.L_skip_16:
    b	.L_skip_17
    .ltorg
.L_case_9:
    ldr	r0, =DuelFieldState
    ldr	r1, =0x0000FFBF
    ldrh	r3, [r0, #4]
    and	r1, r3
    strh	r1, [r0, #4]
    b	.L_skip_4
    .ltorg
.L_case_10:
    ldr	r1, =DuelFieldState
    movs	r2, #128
    lsl	r2, r2, #8
    add	r0, r2, #0
    ldrh	r3, [r1, #4]
    orr	r0, r3
    strh	r0, [r1, #4]
    movs	r0, #1
    bl	F_08084328
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    bl	F_080843B8
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_return
.L_skip_18:
    b	.L_skip_9
.L_case_12:
    bl	F_080843F0
    cmp	r0, #0
    bne	.L_skip_19
    b	.L_return
.L_skip_19:
    b	.L_skip_9
.L_case_13:
    bl	F_08084430
    b	.L_skip_11
.L_case_14:
    bl	F_08009E7C
    cmp	r0, #0
    bne	.L_skip_20
    b	.L_return
.L_skip_20:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x00007FBF
    ldrh	r3, [r1, #4]
    and	r0, r3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    bl	F_08009E90
    cmp	r0, #0
    bne	.L_skip_21
    b	.L_return
.L_skip_21:
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
    b	.L_return
    .ltorg
.L_skip_6:
    ldrb	r0, [r2, #14]
    cmp	r0, #8
    bhi	.L_return
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_3:
    .word .L_case_15
    .word .L_case_16
    .word .L_case_9
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
.L_case_15:
    bl	F_0808231C
    ldr	r1, =DuelFieldState
    movs	r0, #64
    ldrh	r3, [r1, #4]
    orr	r0, r3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_16:
    add	r0, r4, #0
    bl	F_0808233C
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    cmp	r4, #20
    bne	.L_return
    b	.L_skip_17
    .ltorg
.L_case_17:
    ldr	r1, =DuelFieldState
    movs	r2, #128
    lsl	r2, r2, #8
    add	r0, r2, #0
    ldrh	r3, [r1, #4]
    orr	r0, r3
    strh	r0, [r1, #4]
    movs	r0, #2
    bl	F_08084328
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_18:
    bl	F_080843B8
    cmp	r0, #0
    beq	.L_return
    b	.L_skip_9
.L_case_19:
    bl	F_080843F0
    cmp	r0, #0
    beq	.L_return
    b	.L_skip_9
.L_case_20:
    bl	F_08084430
    cmp	r0, #0
    beq	.L_return
    b	.L_skip_9
.L_case_21:
    bl	F_08009E7C
.L_skip_11:
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelFieldState
    ldr	r0, =0x00007FBF
    ldrh	r2, [r1, #4]
    and	r0, r2
.L_skip_13:
    strh	r0, [r1, #4]
.L_skip_9:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
.L_skip_17:
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_22:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #1]
    and	r0, r3
    strb	r0, [r1, #1]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    strb	r0, [r2, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
