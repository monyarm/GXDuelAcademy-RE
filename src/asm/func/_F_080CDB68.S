.file "_F_080CDB68.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r7, r0, #0
    movs	r0, #0
    str	r0, [sp, #20]
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r6, r1, #28
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    mov	r8, r0
    ldr	r2, =0x00004D40
    add	r1, r4, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    cmp	r0, #2
    bne	.L_skip
    movs	r0, #7
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #0
    ble	.L_skip
    ldr	r2, =0x0000384C
    add	r1, r4, r2
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #35
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #158
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =0x00003844
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    ldr	r2, =0x0000384D
    add	r4, r4, r2
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #26
    lsr	r1, r1, #30
    bl	F_080E6670
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #142
    lsl	r0, r0, #2
    str	r0, [sp, #20]
    movs	r1, #2
    mov	r2, r8
    strh	r2, [r7, #0]
    movs	r0, #7
    strb	r0, [r7, #2]
    strb	r1, [r7, #3]
    movs	r0, #158
    bl	F_080E6A4C
    ldr	r1, =0xFFFF0000
    ldr	r0, [sp, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #26
    lsr	r1, r1, #30
    lsl	r1, r1, #16
    ldr	r2, =0xFFFCFFFF
    and	r0, r2
    orr	r0, r1
    ldr	r1, =0xFF83FFFF
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #13
    orr	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #17
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [sp, #0]
    movs	r1, #16
    neg	r1, r1
    ldr	r0, [sp, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    ldr	r1, =0x0001FFFF
    and	r0, r1
    movs	r1, #142
    lsl	r1, r1, #19
    orr	r0, r1
    str	r0, [sp, #4]
    mov	r0, sp
    bl	F_080E63BC
.L_skip:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r0, #113
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #114
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_5
    movs	r2, #1
    str	r2, [sp, #20]
    movs	r0, #6
    strh	r0, [r7, #0]
    movs	r0, #5
    strb	r0, [r7, #2]
    movs	r0, #4
    strb	r0, [r7, #3]
.L_skip_5:
    movs	r0, #114
    bl	F_080E6A4C
.L_skip_4:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_3
.L_skip_6:
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r4, r5, r1
    movs	r0, #0
    movs	r1, #11
    movs	r2, #3
    bl	F_080DC880
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcc	.L_skip_7
    movs	r0, #113
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_7
    movs	r0, #116
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r2, =0x00004D1C
    add	r1, r5, r2
    movs	r2, #4
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r6, #10
    bls	.L_skip_8
    movs	r0, #1
    str	r0, [sp, #20]
    movs	r0, #8
    strh	r0, [r7, #0]
    strb	r2, [r7, #2]
    movs	r0, #15
    strb	r0, [r7, #3]
.L_skip_8:
    movs	r0, #116
    bl	F_080E6A4C
.L_skip_7:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_9
    b	.L_skip_3
.L_skip_9:
    ldr	r4, =BaseMemoryAddr
    ldr	r2, =0x00003844
    add	r4, r4, r2
    movs	r0, #1
    movs	r1, #1
    movs	r2, #10
    bl	F_080DC880
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcc	.L_skip_10
    movs	r0, #117
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_10
    movs	r0, #118
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    cmp	r6, #8
    bls	.L_skip_11
    movs	r0, #1
    str	r0, [sp, #20]
    movs	r0, #9
    movs	r1, #9
    strh	r1, [r7, #0]
    strb	r0, [r7, #2]
    movs	r0, #21
    strb	r0, [r7, #3]
.L_skip_11:
    movs	r0, #118
    bl	F_080E6A4C
.L_skip_10:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_12
    b	.L_skip_3
.L_skip_12:
    ldr	r5, =BaseMemoryAddr
    ldr	r2, =0x00003844
    add	r4, r5, r2
    movs	r0, #1
    movs	r1, #10
    movs	r2, #1
    bl	F_080DC880
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcc	.L_skip_13
    movs	r0, #119
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r0, =0x00004DDC
    add	r1, r5, r0
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r0, =0x00004DD0
    add	r1, r5, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r1, =0x0000013F
    str	r1, [sp, #20]
    movs	r0, #10
    strh	r0, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    movs	r0, #18
    strb	r0, [r7, #3]
.L_skip_14:
    movs	r0, #119
    bl	F_080E6A4C
.L_skip_13:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    beq	.L_skip_15
    b	.L_skip_3
.L_skip_15:
    ldr	r5, =BaseMemoryAddr
    ldr	r0, =0x00003844
    add	r4, r5, r0
    movs	r0, #1
    movs	r1, #10
    movs	r2, #1
    bl	F_080DC880
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcc	.L_skip_16
    movs	r0, #120
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    ldr	r2, =0x00004DE8
    add	r1, r5, r2
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    movs	r0, #160
    lsl	r0, r0, #1
    str	r0, [sp, #20]
    movs	r0, #11
    strh	r0, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    strb	r2, [r7, #3]
.L_skip_17:
    movs	r0, #120
    bl	F_080E6A4C
.L_skip_16:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_18
    b	.L_skip_3
.L_skip_18:
    cmp	r6, #13
    bne	.L_skip_19
    movs	r0, #122
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_19
    ldr	r2, =0x0000022D
    str	r2, [sp, #20]
    strh	r6, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    movs	r0, #19
    strb	r0, [r7, #3]
    movs	r0, #122
    bl	F_080E6A4C
.L_skip_19:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_20
    b	.L_skip_3
.L_skip_20:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #30
    bls	.L_skip_21
    movs	r0, #7
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_21
    movs	r0, #123
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r2, =0x00000231
    str	r2, [sp, #20]
    movs	r0, #14
    strh	r0, [r7, #0]
    movs	r0, #1
    strb	r0, [r7, #2]
    movs	r0, #22
    strb	r0, [r7, #3]
    movs	r0, #123
    bl	F_080E6A4C
.L_skip_21:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_22
    b	.L_skip_3
.L_skip_22:
    ldr	r4, =BaseMemoryAddr
    ldr	r2, =0x000060F8
    add	r1, r4, r2
    ldr	r0, =0x0000FFF9
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_23
    movs	r0, #126
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r0, =0x00004D1C
    add	r1, r4, r0
    movs	r2, #4
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_23
    movs	r1, #146
    lsl	r1, r1, #2
    str	r1, [sp, #20]
    movs	r0, #17
    strh	r0, [r7, #0]
    strb	r2, [r7, #2]
    movs	r0, #15
    strb	r0, [r7, #3]
    movs	r0, #126
    bl	F_080E6A4C
.L_skip_23:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    beq	.L_skip_24
    b	.L_skip_3
.L_skip_24:
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x00004D94
    add	r1, r2, r0
    movs	r4, #4
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    beq	.L_skip_26
    ldr	r0, =0x00004DA0
    add	r1, r2, r0
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r0, =0x00004D1C
    add	r1, r2, r0
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    movs	r0, #8
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_26
    movs	r0, #127
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_26
    ldr	r1, =0x0000024D
    str	r1, [sp, #20]
    movs	r0, #18
    strh	r0, [r7, #0]
    strb	r4, [r7, #2]
    movs	r0, #16
    strb	r0, [r7, #3]
    movs	r0, #127
    bl	F_080E6A4C
.L_skip_26:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    beq	.L_skip_27
    b	.L_skip_3
.L_skip_27:
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x00004DDC
    add	r1, r2, r0
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    ldr	r1, =0x00006104
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #9
    bhi	.L_skip_28
    movs	r0, #10
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_28
    movs	r0, #128
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_28
    ldr	r2, =0x00000255
    str	r2, [sp, #20]
    movs	r0, #19
    strh	r0, [r7, #0]
    strb	r4, [r7, #2]
    movs	r0, #18
    strb	r0, [r7, #3]
    movs	r0, #128
    bl	F_080E6A4C
.L_skip_28:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_29
    b	.L_skip_3
.L_skip_29:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #29
    bls	.L_skip_30
    mov	r2, r8
    cmp	r2, #0
    bne	.L_skip_30
    movs	r0, #145
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_30
    movs	r0, #130
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_30
    ldr	r0, =0x00000262
    str	r0, [sp, #20]
    movs	r0, #21
    strh	r0, [r7, #0]
    movs	r0, #2
    strb	r0, [r7, #2]
    movs	r0, #19
    strb	r0, [r7, #3]
    movs	r0, #130
    bl	F_080E6A4C
.L_skip_30:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_31
    b	.L_skip_3
.L_skip_31:
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip_32
    movs	r0, #131
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_32
    ldr	r2, =0x00000267
    str	r2, [sp, #20]
    movs	r0, #22
    strh	r0, [r7, #0]
    strb	r4, [r7, #2]
    movs	r0, #5
    strb	r0, [r7, #3]
    movs	r0, #131
    bl	F_080E6A4C
.L_skip_32:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_33
    b	.L_skip_3
.L_skip_33:
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_34
    movs	r0, #132
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_34
    ldr	r1, =0x00000276
    str	r1, [sp, #20]
    movs	r0, #23
    strh	r0, [r7, #0]
    movs	r0, #2
    strb	r0, [r7, #2]
    movs	r0, #22
    strb	r0, [r7, #3]
    movs	r0, #132
    bl	F_080E6A4C
.L_skip_34:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    beq	.L_skip_35
    b	.L_skip_3
.L_skip_35:
    movs	r0, #10
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_36
    movs	r0, #66
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_36
    movs	r0, #22
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_36
    movs	r0, #138
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_36
    cmp	r6, #5
    bhi	.L_skip_37
    ldr	r0, =0x00000293
    str	r0, [sp, #20]
    movs	r0, #29
    strh	r0, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    strb	r0, [r7, #3]
.L_skip_37:
    movs	r0, #138
    bl	F_080E6A4C
.L_skip_36:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_38
    b	.L_skip_3
.L_skip_38:
    cmp	r6, #9
    bhi	.L_skip_39
    mov	r2, r8
    cmp	r2, #1
    bhi	.L_skip_39
    movs	r0, #28
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_39
    movs	r0, #140
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_39
    movs	r0, #5
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #6
    movs	r1, #1
    bl	GetDuelStatByType
    mov	sl, r0
    movs	r0, #7
    movs	r1, #1
    bl	GetDuelStatByType
    mov	r9, r0
    movs	r0, #12
    movs	r1, #1
    bl	GetDuelStatByType
    mov	r8, r0
    movs	r0, #13
    movs	r1, #1
    bl	GetDuelStatByType
    add	r6, r0, #0
    movs	r0, #17
    movs	r1, #1
    bl	GetDuelStatByType
    add	r5, r0, #0
    movs	r0, #18
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, sl
    add	r4, r9
    add	r4, r8
    add	r4, r4, r6
    add	r4, r4, r5
    add	r4, r4, r0
    cmp	r4, #2
    bls	.L_skip_39
    ldr	r0, =0x000002A1
    str	r0, [sp, #20]
    movs	r0, #31
    strh	r0, [r7, #0]
    movs	r0, #2
    strb	r0, [r7, #2]
    movs	r0, #1
    strb	r0, [r7, #3]
    movs	r0, #140
    bl	F_080E6A4C
.L_skip_39:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    beq	.L_skip_40
    b	.L_skip_3
.L_skip_40:
    movs	r0, #22
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip_41
    movs	r0, #19
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_41
    movs	r0, #141
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_41
    ldr	r2, =0x000002A6
    str	r2, [sp, #20]
    movs	r0, #32
    strh	r0, [r7, #0]
    strb	r4, [r7, #2]
    movs	r0, #18
    strb	r0, [r7, #3]
    movs	r0, #141
    bl	F_080E6A4C
.L_skip_41:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_42
    b	.L_skip_3
.L_skip_42:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #14
    bls	.L_skip_43
    cmp	r0, #28
    bhi	.L_skip_43
    movs	r0, #142
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_43
    ldr	r2, =0x000002AB
    str	r2, [sp, #20]
    movs	r0, #33
    strh	r0, [r7, #0]
    movs	r0, #2
    strb	r0, [r7, #2]
    movs	r0, #4
    strb	r0, [r7, #3]
    movs	r0, #142
    bl	F_080E6A4C
.L_skip_43:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_skip_3
.L_skip_44:
    movs	r0, #143
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_45
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    add	r4, sp, #8
    add	r1, r4, #0
    bl	F_080DCA00
    movs	r0, #63
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_45
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r4, #0]
    and	r0, r4
    movs	r1, #160
    lsl	r1, r1, #2
    cmp	r0, r1
    bne	.L_skip_45
    ldr	r0, [sp, #8]
    lsl	r1, r0, #16
    lsr	r0, r1, #26
    cmp	r0, #14
    bls	.L_skip_45
    cmp	r0, #31
    bhi	.L_skip_45
    ldr	r0, =0x000002AB
    str	r0, [sp, #20]
    movs	r0, #4
    strb	r0, [r7, #3]
    ldr	r1, =0x00004CE8
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_46
    cmp	r0, #1
    bgt	.L_skip_47
    cmp	r0, #0
    beq	.L_skip_48
    b	.L_skip_49
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    cmp	r0, #2
    beq	.L_skip_50
    b	.L_skip_49
.L_skip_46:
    movs	r0, #34
    strh	r0, [r7, #0]
    movs	r0, #10
    b	.L_skip_51
.L_skip_48:
    movs	r0, #35
    strh	r0, [r7, #0]
    movs	r0, #9
    b	.L_skip_51
.L_skip_50:
    movs	r0, #36
    strh	r0, [r7, #0]
    movs	r0, #8
.L_skip_51:
    strb	r0, [r7, #2]
.L_skip_49:
    movs	r0, #143
    bl	F_080E6A4C
.L_skip_45:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    beq	.L_skip_52
    b	.L_skip_3
.L_skip_52:
    movs	r0, #149
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_53
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #55
    bls	.L_skip_53
    movs	r0, #17
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_53
    movs	r0, #150
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_53
    ldr	r2, =0x000002BE
    str	r2, [sp, #20]
    movs	r0, #39
    strh	r0, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    movs	r0, #19
    strb	r0, [r7, #3]
    movs	r0, #150
    bl	F_080E6A4C
.L_skip_53:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_54
    b	.L_skip_3
.L_skip_54:
    movs	r0, #91
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #94
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #97
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #100
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #103
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #106
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_55
    movs	r0, #109
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_56
.L_skip_55:
    movs	r0, #151
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_56
    movs	r1, #134
    lsl	r1, r1, #3
    str	r1, [sp, #20]
    movs	r0, #40
    strh	r0, [r7, #0]
    movs	r0, #9
    strb	r0, [r7, #2]
    movs	r0, #21
    strb	r0, [r7, #3]
    movs	r0, #151
    bl	F_080E6A4C
.L_skip_56:
    ldr	r2, [sp, #20]
    cmp	r2, #0
    bne	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #6
    bne	.L_skip_57
    movs	r0, #153
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_57
    ldr	r0, [r4, #0]
    add	r4, sp, #12
    add	r1, r4, #0
    bl	F_080DCA00
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r4, #0]
    and	r0, r4
    movs	r1, #192
    lsl	r1, r1, #2
    cmp	r0, r1
    bne	.L_skip_57
    ldr	r0, [sp, #12]
    lsl	r1, r0, #16
    lsr	r0, r1, #26
    cmp	r0, #7
    bls	.L_skip_57
    cmp	r0, #14
    bhi	.L_skip_57
    ldr	r2, =0x000002C6
    str	r2, [sp, #20]
    movs	r0, #44
    strh	r0, [r7, #0]
    movs	r0, #3
    strb	r0, [r7, #2]
    movs	r0, #22
    strb	r0, [r7, #3]
    movs	r0, #153
    bl	F_080E6A4C
.L_skip_57:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r1, #7
    bl	FastModulo
    add	r5, r0, #0
    cmp	r5, #6
    bne	.L_skip_3
    movs	r0, #157
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, [r4, #0]
    add	r4, sp, #16
    add	r1, r4, #0
    bl	F_080DCA00
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #128
    bne	.L_skip_3
    ldr	r0, [sp, #16]
    lsl	r1, r0, #16
    lsr	r0, r1, #26
    cmp	r0, #24
    bls	.L_skip_3
    cmp	r0, #31
    bhi	.L_skip_3
    ldr	r2, =0x000004A9
    str	r2, [sp, #20]
    movs	r0, #49
    strh	r0, [r7, #0]
    movs	r0, #2
    strb	r0, [r7, #2]
    strb	r5, [r7, #3]
    movs	r0, #157
    bl	F_080E6A4C
.L_skip_3:
    bl	F_080E6EF8
    ldr	r0, [sp, #20]
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
