.file "_F_0808FA20.S"
.thumb
F_0808FA20:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    mov	r8, r0
    cmp	r1, #6
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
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
.L_case:
    mov	r0, r9
    cmp	r0, #9
    bhi	.L_skip_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_9
    .word .L_case_8
.L_case_9:
    ldr	r1, =REG_BLDALPHA
    movs	r0, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r1, =REG_BLDALPHA
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
.L_skip_4:
    strh	r0, [r1, #0]
.L_skip_3:
    add	r0, r2, #0
    bl	F_0808F654
    bl	F_080E2350
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x000046AA
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x0000028E
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
    add	r1, #6
    movs	r2, #253
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #6]
    ldr	r1, =DuelState
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    mov	r0, r9
    cmp	r0, #9
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_3:
    .word .L_case_10
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_10
    .word .L_case_12
    .word .L_case_10
    .word .L_case_11
    .word .L_case_10
    .word .L_case_10
.L_case_11:
    movs	r1, #128
    str	r1, [sp, #0]
    movs	r2, #8
    mov	r8, r2
    movs	r3, #129
    lsl	r3, r3, #7
    mov	sl, r3
.L_loop:
    movs	r1, #8
    mov	r2, r8
    sub	r0, r1, r2
    ldr	r7, =DuelFieldState
    ldrh	r5, [r7, #6]
    mul	r0, r5
    ldr	r3, =BaseMemoryAddr
    ldrb	r3, [r3, #0]
    lsl	r4, r3, #27
    lsr	r1, r4, #30
    lsl	r1, r1, #3
    movs	r2, #32
    sub	r1, r2, r1
    bl	F_080F240C
    movs	r3, #8
    sub	r0, r3, r0
    mov	r1, r8
    sub	r6, r0, r1
    lsl	r5, r5, #5
    lsr	r4, r4, #30
    lsl	r4, r4, #3
    movs	r2, #32
    sub	r4, r2, r4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080F240C
    movs	r1, #127
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r3, =sine_table
    add	r1, r1, r3
    mov	r0, r8
    lsl	r2, r0, #4
    movs	r0, #128
    sub	r0, r0, r2
    ldrh	r1, [r1, #0]
    add	r4, r1, #0
    mul	r4, r0
    cmp	r4, #0
    bge	.L_skip_8
    add	r4, #255
.L_skip_8:
    asr	r4, r4, #8
    movs	r1, #64
    add	r0, r1, r6
    ldr	r2, [sp, #0]
    sub	r4, r2, r4
    lsl	r4, r4, #16
    orr	r0, r4
    mov	r3, r8
    lsl	r5, r3, #5
    add	r2, r5, #0
    add	r2, #225
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	F_080E30D8
    add	r0, r6, #0
    sub	r0, #96
    movs	r1, #64
    sub	r0, r1, r0
    orr	r0, r4
    add	r2, r5, #0
    add	r2, #237
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	F_080E30D8
    add	r0, r6, #0
    add	r0, #16
    add	r0, #64
    orr	r0, r4
    add	r2, r5, #0
    add	r2, #227
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, sl
    bl	F_080E30D8
    add	r0, r6, #0
    sub	r0, #64
    movs	r2, #64
    sub	r0, r2, r0
    orr	r0, r4
    add	r2, r5, #0
    add	r2, #233
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, sl
    bl	F_080E30D8
    movs	r0, #64
    add	r0, #48
    orr	r0, r4
    add	r2, r5, #0
    add	r2, #231
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	F_080E30D8
    movs	r3, #1
    neg	r3, r3
    add	r8, r3
    mov	r0, r8
    cmp	r0, #0
    bge	.L_loop
    ldrh	r2, [r7, #6]
    add	r2, #1
    movs	r4, #0
    strh	r2, [r7, #6]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #24
    ldr	r3, =BaseMemoryAddr
    ldrb	r3, [r3, #0]
    and	r1, r3
    movs	r0, #32
    sub	r0, r0, r1
    cmp	r2, r0
    blt	.L_skip_7
    bl	F_080E2350
    ldr	r1, =REG_BLDCNT
    movs	r0, #144
    strh	r0, [r1, #0]
    strh	r4, [r7, #6]
    strh	r4, [r7, #10]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_12:
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #6]
    ldr	r5, =BaseMemoryAddr
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    movs	r4, #4
    sub	r1, r4, r1
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r3, =REG_BLDALPHA
    lsl	r2, r7, #2
    lsl	r1, r7, #26
    lsr	r1, r1, #24
    movs	r0, #16
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r3, #0]
    movs	r0, #1
    bl	F_0808F96C
    ldrh	r1, [r6, #6]
    add	r1, #1
    strh	r1, [r6, #6]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #27
    lsr	r0, r0, #30
    sub	r4, r4, r0
    lsl	r4, r4, #2
    cmp	r1, r4
    blt	.L_skip_7
    movs	r0, #0
    strh	r0, [r6, #6]
    b	.L_skip_9
    .ltorg
.L_case_10:
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #6]
    ldr	r5, =BaseMemoryAddr
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #30
    movs	r4, #4
    sub	r1, r4, r1
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r3, =REG_BLDALPHA
    lsl	r2, r7, #2
    lsl	r1, r7, #26
    lsr	r1, r1, #24
    movs	r0, #16
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r3, #0]
    movs	r0, #1
    bl	F_0808F96C
    ldrh	r1, [r6, #6]
    add	r1, #1
    movs	r2, #0
    strh	r1, [r6, #6]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #27
    lsr	r0, r0, #30
    sub	r4, r4, r0
    lsl	r4, r4, #2
    cmp	r1, r4
    blt	.L_skip_7
    ldr	r1, =REG_BLDCNT
    movs	r0, #144
    strh	r0, [r1, #0]
    strh	r2, [r6, #6]
    strh	r2, [r6, #10]
.L_skip_9:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
.L_skip_7:
    ldr	r0, =DuelState
    ldrb	r0, [r0, #14]
    cmp	r0, #2
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    mov	r0, r9
    bl	F_0808F9F4
    b	.L_skip_2
    .ltorg
.L_case_3:
    mov	r0, r9
    cmp	r0, #9
    bls	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_4:
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_14
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
.L_case_13:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #3
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_14:
    ldr	r3, =DuelFieldState
    ldrh	r2, [r3, #6]
    add	r2, #1
    strh	r2, [r3, #6]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =BaseMemoryAddr
    movs	r1, #24
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #32
    sub	r0, r0, r1
    cmp	r2, r0
    blt	.L_skip_12
    ldr	r1, =REG_BLDALPHA
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r3, #6]
    mov	r1, r8
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    mov	r2, r9
    cmp	r2, #9
    bls	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    lsl	r0, r2, #2
    ldr	r1, =.L_jumptable_5
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_5:
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_16
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
.L_case_15:
    ldr	r4, =BaseMemoryAddr
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #27
    lsr	r0, r0, #30
    add	r0, #3
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r3, =DuelFieldState
    ldrh	r2, [r3, #6]
    add	r2, #1
    strh	r2, [r3, #6]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #24
    ldrb	r4, [r4, #0]
    and	r1, r4
    movs	r0, #32
    sub	r0, r0, r1
    cmp	r2, r0
    blt	.L_skip_12
    movs	r0, #0
    strh	r0, [r3, #6]
    ldr	r1, =REG_BLDCNT
    movs	r2, #253
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_13:
    ldr	r1, =DuelState
.L_skip_14:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
.L_skip_12:
    movs	r0, #0
    bl	F_0808F96C
    b	.L_skip_2
    .ltorg
.L_case_16:
    movs	r3, #0
    str	r3, [sp, #0]
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    cmp	r0, #0
    bne	.L_skip_16
    movs	r0, #7
    bl	F_080E6D88
.L_skip_16:
    movs	r0, #0
    mov	r8, r0
.L_loop_3:
    mov	r7, r8
    sub	r7, #4
    movs	r1, #0
    mov	r9, r1
    mov	r2, r8
    lsl	r2, r2, #4
    str	r2, [sp, #8]
    mov	r3, r8
    lsl	r3, r3, #5
    str	r3, [sp, #12]
    mov	r0, r8
    add	r0, #1
    str	r0, [sp, #4]
    movs	r1, #64
    mov	r8, r1
.L_loop_2:
    movs	r0, #3
    mov	r2, r9
    sub	r4, r0, r2
    movs	r0, #70
    ldr	r3, =DuelFieldState
    ldrh	r3, [r3, #6]
    add	r2, r3, #0
    mul	r2, r0
    ldr	r0, =BaseMemoryAddr
    mov	sl, r0
    ldrb	r1, [r0, #0]
    lsl	r6, r1, #27
    lsr	r1, r6, #30
    lsl	r1, r1, #2
    movs	r3, #20
    sub	r1, r3, r1
    add	r0, r2, #0
    str	r2, [sp, #16]
    bl	F_080F240C
    add	r0, #26
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r3, =sine_table
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    add	r1, r0, #0
    mul	r1, r4
    ldr	r2, [sp, #16]
    cmp	r1, #0
    bge	.L_skip_17
    add	r1, #15
.L_skip_17:
    asr	r1, r1, #4
    add	r1, r8
    lsl	r0, r4, #4
    ldr	r3, =0xFFFFFE00
    add	r0, r0, r3
    sub	r5, r1, r0
    add	r1, r4, #0
    cmp	r1, #0
    bge	.L_skip_18
    neg	r1, r1
.L_skip_18:
    add	r0, r4, #0
    str	r2, [sp, #16]
    bl	F_080F240C
    lsl	r0, r0, #3
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #8]
    add	r4, r0, r1
    lsr	r1, r6, #30
    lsl	r1, r1, #2
    movs	r3, #20
    sub	r1, r3, r1
    ldr	r2, [sp, #16]
    add	r0, r2, #0
    bl	F_080F240C
    add	r0, #26
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r2, =sine_table
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r1, r0, #0
    mul	r1, r7
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    cmp	r0, #0
    bge	.L_skip_19
    add	r0, #255
.L_skip_19:
    asr	r1, r0, #8
    sub	r1, r4, r1
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #2
    movs	r3, #128
    lsl	r3, r3, #2
    add	r0, r0, r3
    add	r4, r1, r0
    add	r1, r7, #0
    cmp	r1, #0
    bge	.L_skip_20
    neg	r1, r1
.L_skip_20:
    add	r0, r7, #0
    bl	F_080F240C
    lsl	r0, r0, #3
    sub	r0, r4, r0
    lsl	r0, r0, #16
    orr	r0, r5
    mov	r1, r9
    lsl	r2, r1, #1
    add	r2, #225
    ldr	r3, [sp, #12]
    add	r2, r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #136
    lsl	r1, r1, #3
    bl	F_080E30D8
    movs	r0, #16
    add	r8, r0
    movs	r1, #1
    add	r9, r1
    mov	r2, r9
    cmp	r2, #6
    ble	.L_loop_2
    ldr	r3, [sp, #4]
    mov	r8, r3
    cmp	r3, #8
    bgt	.L_skip_21
    b	.L_loop_3
.L_skip_21:
    ldr	r0, =DuelFieldState
    ldrh	r3, [r0, #6]
    mov	r1, sl
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r0, r2, #30
    lsl	r0, r0, #2
    movs	r4, #20
    sub	r0, r4, r0
    asr	r0, r0, #1
    ldr	r5, =DuelFieldState
    mov	r6, sl
    cmp	r3, r0
    blt	.L_skip_22
    lsr	r0, r2, #30
    lsl	r0, r0, #2
    sub	r0, r4, r0
    asr	r0, r0, #1
    mul	r0, r3
    cmp	r0, #0
    bge	.L_skip_23
    add	r0, #15
.L_skip_23:
    asr	r1, r0, #4
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    lsr	r0, r2, #30
    lsl	r0, r0, #2
    sub	r0, r4, r0
    asr	r0, r0, #1
    mul	r0, r3
    cmp	r0, #0
    bge	.L_skip_24
    add	r0, #15
.L_skip_24:
    asr	r0, r0, #4
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r0, r1
    ldr	r1, =REG_BLDALPHA
    strh	r0, [r1, #0]
.L_skip_22:
    ldrh	r2, [r5, #6]
    add	r2, #1
    strh	r2, [r5, #6]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #27
    lsr	r1, r1, #30
    lsl	r1, r1, #2
    movs	r0, #20
    sub	r0, r0, r1
    cmp	r2, r0
    blt	.L_skip_2
    ldr	r1, =DuelState
    b	.L_skip_5
    .ltorg
.L_case_5:
    mov	r2, r9
    cmp	r2, #9
    bhi	.L_skip_2
    lsl	r0, r2, #2
    ldr	r1, =.L_jumptable_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_6:
    .word .L_case_17
    .word .L_case_17
    .word .L_case_17
    .word .L_case_17
    .word .L_case_17
    .word .L_case_18
    .word .L_case_17
    .word .L_case_17
    .word .L_case_17
    .word .L_case_17
.L_case_17:
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #6]
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r5, r1, #27
    lsr	r1, r5, #30
    movs	r4, #4
    sub	r1, r4, r1
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r2, =REG_BLDALPHA
    lsl	r1, r7, #2
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r7, #26
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r6, #6]
    add	r0, #1
    strh	r0, [r6, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r5, r5, #30
    sub	r4, r4, r5
    lsl	r4, r4, #2
    cmp	r0, r4
    blt	.L_skip_25
    mov	r3, r8
    ldrb	r0, [r3, #14]
    add	r0, #1
    strb	r0, [r3, #14]
.L_skip_25:
    movs	r0, #1
    bl	F_0808F96C
    b	.L_skip_2
    .ltorg
.L_case_18:
    mov	r1, r8
.L_skip_5:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_2
.L_case_6:
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #6]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    mov	r2, r8
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_080E2350
    movs	r0, #1
    b	.L_skip_26
.L_skip_2:
    movs	r0, #0
.L_skip_26:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r1, =REG_VCOUNT
    ldrh	r0, [r1, #0]
    cmp	r0, #79
    bls	.L_skip_27
    ldrh	r0, [r1, #0]
    cmp	r0, #227
    bne	.L_skip_28
.L_skip_27:
    ldr	r2, =REG_BG0VOFS
    ldr	r1, =DuelFieldState
    movs	r0, #40
    ldrh	r1, [r1, #6]
    sub	r0, r0, r1
    strh	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_28:
    ldr	r0, =REG_BG0VOFS
    ldr	r1, =DuelFieldState
    ldrh	r1, [r1, #6]
    ldr	r2, =0x0000FFD8
    add	r1, r1, r2
    strh	r1, [r0, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
