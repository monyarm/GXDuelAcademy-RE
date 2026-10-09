.file "_F_0800D766.S"
.thumb
.L_loop:
    movs	r0, #0
    b	.L_skip
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
    strh	r0, [r0, #16]
    lsl	r2, r0, #8
    .hword 0xEC0D, 0x0000   @ stc	0, cr0, [sp], {-0}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    beq	.L_loop
    ldr	r4, =0x02028200
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, =0x0946C7D0
    cmp	r0, #0
    beq	.L_skip_2
    add	r1, #14
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #0
.L_loop_2:
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =0x02028200
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loop
    .ltorg
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
.L_loop_3:
    blt	.L_loop
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    ble	.L_loop
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loop
    .ltorg
    ldr	r0, =0x0000EC0E
    bl	F_08026D84
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =0x0000EC0F
    bl	F_08026E2C
    b	F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r0, =0x02028200
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_skip_3
    b	F_0800DAFE
.L_skip_3:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable
.L_loop_4:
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
    ldr	r4, =0x0000EC0D
    add	r0, r4, #0
    bl	F_08026D84
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_loop
.L_skip_7:
    add	r0, r4, #0
    bl	F_08026DC0
    ldr	r2, =0x02028200
    movs	r3, #1
    and	r0, r3
    movs	r1, #2
    neg	r1, r1
    ldrb	r6, [r2, #2]
.L_skip_5:
    and	r1, r6
    orr	r1, r0
    strb	r1, [r2, #2]
    movs	r0, #1
    ldrh	r2, [r2, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x02019F00
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r1, =0x02019F00
    movs	r4, #135
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #4
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_10:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r1, =0x02028200
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	F_0800D760
    .ltorg
.L_case_2:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_loop
.L_skip_11:
    ldr	r4, =0x02028200
    movs	r0, #1
    ldrb	r1, [r4, #2]
    and	r0, r1
    ldr	r1, =0x0946C7DE
    cmp	r0, #0
    beq	.L_skip_12
.L_skip_6:
    sub	r1, #14
.L_skip_12:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_loop
    .ltorg
.L_case_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
.L_skip_4:
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_loop
.L_skip_13:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =0x02028200
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_14
    b	.L_loop
.L_skip_14:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loop
    .ltorg
.L_case_5:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r2, [r6, #1]
    mul	r0, r2
    cmp	r0, #52
    bgt	.L_skip_15
    b	.L_loop
.L_skip_15:
    ldr	r0, =0x0000EC0E
    bl	F_08026E2C
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loop
    .ltorg
.L_case_6:
    ldr	r0, =0x0000EC0F
    bl	F_08026D84
    cmp	r0, #0
    beq	.L_skip_16
    b	F_0800DAFE
.L_skip_16:
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r6, =0x02028200
    ldrb	r2, [r6, #0]
    add	r0, r2, #0
    cmp	r0, #1
    beq	.L_skip_17
    cmp	r0, #1
    bgt	.L_skip_18
    cmp	r0, #0
    beq	.L_skip_19
    b	F_0800DAFE
    .ltorg
.L_skip_18:
    cmp	r0, #2
    beq	.L_skip_20
    cmp	r0, #3
    beq	.L_skip_21
    b	F_0800DAFE
.L_skip_19:
    ldr	r1, =0x03000270
    ldr	r3, =0x0000042C
    add	r1, r1, r3
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_22
    ldr	r0, =0x02020630
    ldr	r4, =0x0000034E
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =0x02020630
    ldr	r1, =0x0000034D
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
.L_skip_23:
    cmp	r0, #0
    blt	.L_skip_24
    b	.L_loop
.L_skip_24:
    add	r0, r2, #1
    strb	r0, [r6, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    add	r0, r2, #1
    b	.L_skip_25
.L_skip_20:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #30
    add	r1, #1
    lsl	r0, r1
    cmp	r0, #63
    bgt	.L_skip_26
    b	.L_loop
.L_skip_26:
    ldrb	r0, [r6, #0]
    add	r0, #1
.L_skip_25:
    strb	r0, [r6, #0]
    b	.L_loop
    .ltorg
.L_skip_21:
    ldr	r1, =0x03000270
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    bne	.L_skip_27
    ldr	r5, =0x0000EC01
    add	r0, r5, #0
    bl	F_08026D84
    cmp	r0, #0
    bne	.L_skip_28
    b	.L_loop
.L_skip_28:
    add	r0, r5, #0
    bl	F_08026D54
    strb	r4, [r6, #0]
    strb	r4, [r6, #1]
    b	F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =0x0000EC01
    bl	F_08026E2C
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r0, =0x02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	F_0800DAFE
    b	.L_loop
F_0800DAFE:
    movs	r0, #1
.L_skip:
    add	sp, #32
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
