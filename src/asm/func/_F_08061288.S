.file "_F_08061288.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	F_08061382
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x000028A4
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #15
    bne	.L_skip
    lsr	r0, r1, #29
    cmp	r0, #5
    bne	.L_skip
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_skip
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000018B4
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =0x00001654
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x000014FC
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =0x000016CA
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r0, =0x000018FB
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #54
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x0000191B
.L_skip_4:
    cmp	r1, r0
    beq	.L_skip
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_skip:
    add	r6, #1
    mov	r2, sl
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
F_08061382:
    bl	F_0800B858
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #0
    b	F_0806148A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =0x000012BE
    mov	r0, r8
    movs	r2, #255
    bl	F_08010CAC
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #0
    cmp	r0, #0
    bne	.L_skip_7
    cmp	r1, #0
    bne	.L_skip_8
.L_skip_7:
    ldr	r3, [sp, #128]
    cmp	r3, #0
    bne	.L_skip_8
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    b	.L_skip_9
    .ltorg
.L_loop_2:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r4, r0, #0
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_skip_10
    cmp	r0, #1
    blt	.L_skip_10
    add	r0, r4, #0
    bl	F_0800B7FC
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r6, #1
.L_skip_9:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_8:
    ldr	r4, [sp, #132]
    cmp	r4, #0
    beq	F_08061486
    movs	r6, #0
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    b	.L_skip_11
    .ltorg
.L_loop_3:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r3, r0, #0
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015B4
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #3
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r0, =0x000015FA
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_14
.L_skip_12:
    add	r0, r3, #0
    bl	F_0800B7FC
    b	.L_skip_11
    .ltorg
.L_skip_14:
    add	r6, #1
.L_skip_11:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_loop_3
F_08061486:
    bl	F_0800B858
F_0806148A:
    add	sp, #156
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
