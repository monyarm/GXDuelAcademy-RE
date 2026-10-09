.file "_F_080246B0.S"
.thumb
    movs	r5, #251
    lsl	r5, r5, #3
    add	r5, r5, r6
    mov	sl, r5
    ldrb	r0, [r5, #0]
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, .L_pool
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #60
    movs	r2, #33
    bl	DrawDialogueNumber
.L_skip:
    mov	r3, sl
    ldrb	r0, [r3, #0]
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    mov	r5, sl
    ldrb	r1, [r5, #0]
    movs	r0, #59
    movs	r2, #32
    bl	DrawDialogueNumber
.L_skip_2:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #241
    lsl	r0, r0, #3
    add	r2, r6, r0
F_08024716:
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r5, .L_pool_2
    add	r2, r6, r5
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r0, .L_pool
    add	r2, r6, r0
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldrb	r5, [r4, #0]
    and	r1, r5
    strb	r1, [r4, #0]
    ldr	r0, .L_pool_3
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_4
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, .L_pool_5
    ldr	r0, .L_pool_6
    ldrh	r1, [r2, #0]
    and	r0, r1
F_0802474E:
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, .L_pool_7
    ldr	r4, .L_pool_8
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, .L_pool_9
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r5, .L_pool_10
    add	r2, r2, r5
    ldr	r0, .L_pool_11
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    bl	F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word 0x00000544
.L_pool_2:
    .word 0x00000545
.L_pool_3:
    .word 0x000007BC
.L_pool_4:
    .word 0xFFFC03FF
.L_pool_5:
    .word 0x02019EE0
.L_pool_6:
    .word 0xFFFFFE01
.L_pool_7:
    .word PlayerDuelData
.L_pool_8:
    .word 0x00005634
.L_pool_9:
    .word 0xFF807FFF
.L_pool_10:
    .word 0x00005636
.L_pool_11:
    .word 0xFFFF807F
.L_skip_3:
    .hword 0x4A3E
    add	r2, r2, r6
    mov	ip, r2
    ldrb	r3, [r2, #0]
    lsl	r5, r3, #24
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, .L_pool_12
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r0, .L_pool_13
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    ble	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    cmp	r0, #1
    bge	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    ldr	r1, .L_pool_14
    mov	r8, r1
    mov	r3, sl
    ldrb	r2, [r3, #0]
    movs	r4, #127
    mov	r9, r4
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r4, .L_pool_15
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, .L_pool_16
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r0, #22
    beq	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    movs	r7, #0
    mov	sl, r8
.L_loop_2:
    movs	r2, #0
    mov	r8, r2
    add	r3, r7, #1
    mov	r9, r3
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r8
    ldr	r1, .L_pool_17
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_12
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_12
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r6, #128
    lsr	r2, r4, #7
    ldr	r1, .L_pool_15
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, sl
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_12
    ldr	r1, .L_pool_18
    ldrh	r2, [r5, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_19
    cmp	r1, r0
    beq	.L_skip_13
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #10
    cmp	r1, r0
    blt	.L_skip_12
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_13
    add	r0, #4
    b	.L_skip_15
    lsl	r4, r0, #21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_12:
    .word 0x00000306
.L_pool_13:
    .word 0x00000305
.L_pool_14:
    .word PlayerDuelData
.L_pool_15:
    .word 0x00002B08
.L_pool_16:
    .word card_stats
.L_pool_17:
    .word 0x00005610
.L_pool_18:
    .word card_number_to_id
.L_pool_19:
    .word 0x0000161A
.L_skip_14:
    ldr	r0, .L_pool_20
    cmp	r1, r0
    beq	.L_skip_16
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #73
.L_skip_15:
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_20:
    .word 0x000016DE
.L_skip_17:
    ldr	r0, .L_pool_21
    cmp	r1, r0
    bne	.L_skip_12
.L_skip_13:
    add	r0, r4, #0
    bl	F_08019670
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_21:
    .word 0x0000186A
.L_skip_16:
    add	r0, r4, #0
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_12
    add	r0, r4, #0
    bl	F_08019670
    cmp	r0, #4
    bne	.L_skip_12
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_0801AA84
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsr	r0, r6, #7
    add	r2, r4, #0
    add	r1, r2, #0
    bl	F_080184C0
    ldr	r0, .L_pool_22
    ldr	r3, .L_pool_23
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_24
    bl	F_0801ABF0
.L_skip_12:
    movs	r4, #1
    add	r8, r4
    mov	r5, r8
    cmp	r5, #9
    bgt	.L_skip_18
    b	.L_loop
.L_skip_18:
    mov	r7, r9
    cmp	r7, #1
    bgt	.L_skip_19
    b	.L_loop_2
.L_skip_19:
    ldr	r3, .L_pool_25
    ldr	r2, .L_pool_22
    ldr	r0, .L_pool_26
    add	r0, r0, r2
    mov	r9, r0
    ldrb	r1, [r0, #0]
    lsl	r5, r1, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    mov	r8, r4
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r6, .L_pool_27
    mul	r0, r6
    add	r0, r0, r3
    ldrh	r0, [r0, #20]
    lsl	r0, r0, #18
    lsr	r0, r0, #25
    add	r7, r2, #0
    add	r4, r3, #0
    cmp	r0, #126
    bhi	.L_skip_20
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r4
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrh	r0, [r0, #20]
    lsl	r1, r0, #18
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_28
    ldrh	r5, [r2, #20]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r2, #20]
.L_skip_20:
    ldr	r3, .L_pool_29
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r7, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    sub	r0, #2
    cmp	r0, #4
    bls	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_30
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool_22:
    .word 0x0201FD00
.L_pool_23:
    .word 0x0000078C
.L_pool_24:
    .word 0x00000BB8
.L_pool_25:
    .word PlayerDuelData
.L_pool_26:
    .word 0x00000544
.L_pool_27:
    .word 0x00002B08
.L_pool_28:
    .word 0xFFFFC07F
.L_pool_29:
    .word card_stats
.L_pool_30:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_2:
    ldr	r2, .L_pool_31
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_32
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #128
    ldrb	r5, [r1, #25]
    orr	r0, r5
    strb	r0, [r1, #25]
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_31:
    .word 0x00000544
.L_pool_32:
    .word 0x00002B08
.L_case_5:
    ldr	r1, .L_pool_33
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_34
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #1
    ldrb	r3, [r1, #26]
    orr	r0, r3
    strb	r0, [r1, #26]
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_33:
    .word 0x00000544
.L_pool_34:
    .word 0x00002B08
.L_case_3:
    ldr	r5, .L_pool_36
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    .hword 0x4903   @ ldr	r1, [pc, #12]	@ (0x8024aec)
.L_pool_35:
    .word 0x19094341
    movs	r0, #2
    b	.L_skip_24
.L_pool_36:
    .word 0x00000544
    cmp	r3, #8
    .hword 0x0000
.L_case_4:
    ldr	r3, .L_pool_37
    add	r0, r7, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_38
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #4
.L_skip_24:
    ldrb	r2, [r1, #26]
    orr	r0, r2
    strb	r0, [r1, #26]
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_37:
    .word 0x00000544
.L_pool_38:
    .word 0x00002B08
.L_case:
    ldr	r3, .L_pool_39
    add	r0, r7, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_40
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #64
    ldrb	r2, [r1, #25]
    orr	r0, r2
    strb	r0, [r1, #25]
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_39:
    .word 0x00000544
.L_pool_40:
    .word 0x00002B08
.L_skip_22:
    mov	r5, r9
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrb	r0, [r0, #25]
    lsl	r0, r0, #26
    lsr	r0, r0, #29
.L_pool_41:
    .word 0xD8252806
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrb	r0, [r0, #25]
    lsl	r1, r0, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    ldrb	r3, [r2, #25]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #25]
.L_skip_23:
    ldr	r3, .L_pool_42
    movs	r5, #251
    lsl	r5, r5, #3
    add	r0, r7, r5
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, .L_pool_43
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_44
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    ldr	r0, .L_pool_45
    cmp	r1, r0
    beq	.L_skip_27
    add	r0, #30
    cmp	r1, r0
    beq	.L_skip_27
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_42:
    .word card_number_to_id
.L_pool_43:
    .word 0x00002B08
.L_pool_44:
    .word 0x0000149C
.L_pool_45:
    .word 0x000012E5
.L_skip_26:
    ldr	r0, .L_pool_47
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bge	.L_skip_28
    b	.L_skip_5
.L_skip_28:
    add	r0, #35
    cmp	r1, r0
    ble	.L_skip_29
    b	.L_skip_5
.L_skip_29:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_27
    b	.L_skip_5
.L_skip_27:
    ldr	r2, .L_pool_48
    ldr	r1, .L_pool_49
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, .L_pool_50
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #4
.L_pool_46:
    .word 0x43187E4B
    strb	r0, [r1, #25]
    b	.L_skip_5
.L_pool_47:
    .word 0x000018FE
.L_pool_48:
    .word 0x0201FD00
.L_pool_49:
    .word 0x00000544
.L_pool_50:
    .word 0x00002B08
.L_skip_25:
    ldr	r5, .L_pool_51
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    ldr	r1, .L_pool_52
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip_30
    b	.L_skip_5
.L_skip_30:
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r2
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r4, [r1, #25]
    orr	r0, r4
    strb	r0, [r1, #25]
    b	.L_skip_5
.L_pool_51:
    .word 0x00000544
.L_pool_52:
    .word 0x00000305
.L_skip_9:
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r7, #193
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    lsr	r0, r0, #25
    cmp	r0, #126
    bhi	.L_skip_31
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r1, r7, #0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r3, r0, #0
    mul	r3, r4
    add	r3, r8
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r2, r7, #0
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    lsr	r0, r0, #25
    add	r0, #1
    mov	r5, r9
    and	r0, r5
    lsl	r0, r0, #14
    ldr	r1, [r3, #20]
.L_pool_53:
    .word 0x40114A19
    orr	r1, r0
    str	r1, [r3, #20]
.L_skip_31:
    mov	r0, sl
    ldrb	r2, [r0, #0]
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, .L_pool_54
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #1
    beq	.L_skip_32
    cmp	r0, #4
    bne	.L_skip_33
    mov	r2, ip
    ldrb	r2, [r2, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r8
    movs	r0, #64
    ldrb	r3, [r1, #26]
    orr	r0, r3
    strb	r0, [r1, #26]
    b	.L_skip_5
    sub	r7, #255
    .hword 0xFFE0
.L_pool_54:
    .word card_stats
.L_skip_32:
    mov	r5, ip
    ldrb	r5, [r5, #0]
    lsr	r1, r5, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r8
    movs	r0, #128
    ldrb	r2, [r1, #26]
    orr	r0, r2
    strb	r0, [r1, #26]
    b	.L_skip_5
.L_skip_33:
    mov	r5, ip
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #26]
    lsl	r0, r0, #26
    lsr	r0, r0, #29
    cmp	r0, #6
    bhi	.L_skip_5
    lsr	r1, r3, #25
    sub	r1, #1
.L_pool_55:
    .word 0x18400048
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r4
    add	r2, r8
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #26]
    lsl	r1, r0, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    ldrb	r3, [r2, #26]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #26]
    b	.L_skip_5
.L_skip_11:
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #20]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r0, #126
    bhi	.L_skip_5
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r4
    add	r2, r8
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #20]
    lsl	r1, r0, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r4, [r2, #20]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #20]
.L_skip_5:
    ldr	r5, .L_pool_56
    ldr	r0, .L_pool_57
    add	r4, r5, r0
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    movs	r0, #0
    bl	F_080615CC
.L_skip_34:
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_35
    movs	r0, #1
    bl	F_080615CC
.L_skip_35:
    ldr	r2, .L_pool_58
    add	r0, r5, r2
    movs	r1, #1
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #200
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_08023F06
.L_pool_56:
    .word 0x0201FD00
.L_pool_57:
    .word 0x000007CE
.L_pool_58:
    .word 0x000007CC
