.file "_F_0805C564.S"
.thumb
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r5, =0x000028A4
    add	r1, r3, r5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	sl, r0
    movs	r0, #127
    mov	r7, sl
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    mov	r9, r1
    cmp	r0, #20
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    ble	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    movs	r7, #0
    ldr	r1, =0xFFFFECCD
    add	r0, r4, r1
    cmp	r0, #15
    bhi	.L_case_2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_5
    .word .L_case_6
    .word .L_case_2
    .word .L_case_2
    .word .L_case_7
.L_case:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #5
    bne	.L_skip_5
    b	.L_skip_6
.L_case_3:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #4
    bne	.L_skip_5
    b	.L_skip_6
.L_case_4:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #1
    bne	.L_skip_5
    b	.L_skip_6
.L_case_5:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #3
    bne	.L_skip_5
    b	.L_skip_6
.L_case_6:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #6
    bne	.L_skip_5
    b	.L_skip_6
.L_case_7:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #2
    bne	.L_skip_5
.L_skip_6:
    movs	r1, #1
.L_skip_5:
    add	r7, r1, #0
.L_case_2:
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_skip_7
    movs	r7, #0
.L_skip_7:
    ldr	r1, =card_number_to_id
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001694
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x00001526
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #10
    cmp	r1, r0
    blt	.L_skip_11
    b	.L_skip_8
    .ltorg
.L_skip_10:
    ldr	r0, =0x00001654
    b	.L_skip_12
    .ltorg
.L_skip_9:
    ldr	r0, =0x000018C5
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_13
    ldr	r0, =0x000016CA
    cmp	r1, r0
    beq	.L_skip_8
    ldr	r0, =0x000018B4
.L_skip_12:
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_11
    .ltorg
.L_skip_13:
    ldr	r0, =0x000018FB
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #32
    cmp	r1, r0
    bne	.L_skip_11
.L_skip_8:
    movs	r7, #0
.L_skip_11:
    cmp	r7, #0
    beq	.L_skip_3
    mov	r0, sl
    bl	RemoveCardFromEffectRegister
.L_skip_3:
    add	r6, #1
    ldr	r3, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_14
    b	.L_skip
.L_skip_14:
    bl	F_08061382
    .ltorg
