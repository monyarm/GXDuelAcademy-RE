.file "_F_08012460.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #64
    add	r7, r1, #0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #44]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #48]
    movs	r0, #0
    str	r0, [sp, #52]
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    ldr	r4, [sp, #44]
    and	r4, r6
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r3, #128
    ldr	r0, [sp, #44]
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r5, r1, r5
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    str	r3, [sp, #56]
    add	r0, r1, #0
    mov	r8, r6
    mov	r1, r8
    and	r1, r0
    mov	r8, r1
    ldrh	r2, [r5, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    strh	r0, [r7, #0]
    sub	r4, #100
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    cmp	r4, #26
    bhi	.L_skip
    ldrh	r5, [r5, #36]
    lsl	r2, r5, #17
    lsr	r2, r2, #13
    ldr	r0, =0x090A053E
    sub	r2, #16
    add	r2, r2, r0
    movs	r0, #31
    ldrh	r3, [r2, #8]
    lsr	r1, r3, #8
    and	r1, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r4, [r7, #2]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r7, #2]
    ldrb	r5, [r2, #8]
    lsl	r3, r5, #5
    movs	r1, #31
    and	r0, r1
    orr	r0, r3
    strb	r0, [r7, #2]
    movs	r1, #15
    ldrb	r6, [r2, #10]
    and	r1, r6
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #3]
    ldrh	r0, [r2, #12]
    str	r0, [r7, #4]
    ldrh	r0, [r2, #14]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =card_stats
    ldrh	r4, [r7, #0]
    lsl	r0, r4, #2
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r6, #248
    lsl	r6, r6, #17
    mov	r9, r6
    and	r0, r6
    movs	r1, #31
    lsr	r0, r0, #20
    movs	r6, #32
    neg	r6, r6
    add	r2, r6, #0
    ldrb	r4, [r7, #2]
    and	r2, r4
    orr	r2, r0
    strb	r2, [r7, #2]
    lsl	r0, r2, #27
    lsr	r0, r0, #27
    ldrh	r4, [r7, #0]
    cmp	r0, #21
    beq	.L_skip_3
    cmp	r0, #22
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r0, #31
    and	r2, r0
    strb	r2, [r7, #2]
    bl	F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #31
    mov	r9, r0
    mov	r3, r9
    and	r3, r2
    movs	r0, #32
    orr	r3, r0
    strb	r3, [r7, #2]
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001636
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =0x00001472
    cmp	r1, r0
    beq	.L_skip_8
    bl	F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x0000172F
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #218
    cmp	r1, r0
    beq	.L_skip_10
    bl	F_08015980
    .ltorg
.L_skip_8:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #20
    mov	r2, r9
    and	r0, r2
    movs	r1, #160
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    movs	r1, #4
    b	.L_skip_12
.L_skip_6:
    mov	r4, r8
    cmp	r4, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #14
    mov	r5, r9
    and	r0, r5
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r6, [r7, #3]
    and	r0, r6
    movs	r1, #10
    b	.L_skip_12
.L_skip_9:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #2
    mov	r1, r9
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
    movs	r1, #4
    b	.L_skip_12
.L_skip_10:
    mov	r4, r8
    cmp	r4, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #7
    mov	r5, r9
    and	r0, r5
    movs	r1, #160
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r6, [r7, #3]
    and	r0, r6
    movs	r1, #4
    b	.L_skip_12
.L_skip_5:
    lsl	r0, r4, #2
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    mov	r4, r9
    and	r0, r4
    lsr	r0, r0, #20
    and	r0, r1
    add	r1, r6, #0
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #2]
    ldrh	r5, [r7, #0]
    lsl	r0, r5, #2
    add	r0, r0, r3
    movs	r2, #224
    ldrb	r0, [r0, #3]
    and	r2, r0
    movs	r0, #31
    and	r1, r0
    orr	r1, r2
    strb	r1, [r7, #2]
    add	r6, r5, #0
    lsl	r0, r6, #2
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r1, r1, #25
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
.L_skip_12:
    orr	r0, r1
    strb	r0, [r7, #3]
.L_skip_11:
    add	r1, sp, #20
    add	r2, sp, #24
    ldr	r0, [sp, #44]
    bl	F_08011C10
    ldr	r0, [sp, #20]
    str	r0, [r7, #4]
    ldr	r0, [sp, #24]
.L_skip_2:
    str	r0, [r7, #8]
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_13
    cmp	r3, #15
    beq	.L_skip_14
    bl	F_08015980
.L_skip_14:
    bl	F_08011228
    ldr	r1, =0x0000150B
    cmp	r0, r1
    beq	.L_skip_15
    bl	F_08015980
.L_skip_15:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    bl	F_08015980
.L_skip_16:
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #1
    bhi	.L_skip_17
    bl	F_08015980
.L_skip_17:
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #3]
    bl	F_08015980
    .ltorg
.L_skip_13:
    ldr	r2, =PlayerDuelData
    movs	r3, #127
    ldr	r4, [sp, #44]
    and	r3, r4
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =0x00002B08
    mul	r0, r6
    add	r1, r1, r0
    add	r4, r1, r2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #27
    cmp	r5, #0
    blt	.L_skip_18
    bl	F_08015980
.L_skip_18:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =0x000016C3
    cmp	r2, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    cmp	r2, r0
    bgt	.L_skip_23
    ldr	r0, =0x00001284
    cmp	r2, r0
    beq	.L_skip_24
    cmp	r2, r0
    bgt	.L_skip_25
    sub	r0, #3
    cmp	r2, r0
    beq	.L_skip_24
    b	.L_skip_20
    .ltorg
.L_skip_25:
    ldr	r0, =0x000012BB
    cmp	r2, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    add	r0, #238
    cmp	r2, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =0x00001782
    cmp	r2, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r2, r0
    bgt	.L_skip_32
    sub	r0, #184
    cmp	r2, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r0, =0x00001809
    cmp	r2, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    add	r0, #50
    cmp	r2, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    movs	r0, #0
    str	r0, [r7, #4]
    str	r0, [r7, #8]
    ldr	r6, =PlayerDuelData
    ldr	r4, [sp, #44]
    movs	r3, #127
    and	r4, r3
    movs	r5, #128
    mov	sl, r5
    ldr	r0, [sp, #44]
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r9, r0
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r2, r0, #4
    ldr	r0, =0x00002B08
    mov	r8, r0
    mov	r1, r9
    mul	r1, r0
    add	r0, r2, r1
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r5, #0
    cmp	r0, #0
    bne	.L_skip_39
    b	.L_skip_20
.L_skip_39:
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r6, #0
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r0, #15
    and	r2, r0
    add	r0, r3, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	ip, r1
    add	r0, r3, #0
    mov	r1, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, ip
    add	r0, r0, r6
    cmp	r2, #6
    bne	.L_skip_40
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_40
    add	r0, r3, #0
    add	r1, sp, #28
    add	r2, sp, #32
    bl	F_08011C10
    ldr	r0, [sp, #28]
    str	r0, [r7, #4]
    ldr	r0, [sp, #32]
    str	r0, [r7, #8]
.L_skip_40:
    add	r5, #1
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r2, r0, #4
    ldr	r3, =0x00002B08
    mov	r8, r3
    mov	r1, r9
    mul	r1, r3
    add	r0, r2, r1
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_skip_39
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_41
    b	.L_skip_20
.L_skip_41:
    ldrh	r4, [r4, #56]
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    bne	.L_skip_42
    b	.L_skip_20
.L_skip_42:
    add	r1, sp, #36
    add	r2, sp, #40
    bl	F_08011C10
    ldr	r0, [sp, #36]
    str	r0, [r7, #4]
    ldr	r0, [sp, #40]
    str	r0, [r7, #8]
    b	.L_skip_20
.L_skip_29:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_43
    b	.L_skip_20
.L_skip_43:
    movs	r4, #0
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    movs	r0, #11
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =0x00005610
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_44
    ldr	r0, [sp, #44]
    cmp	r2, r0
    beq	.L_skip_44
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_44
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    bne	.L_skip_44
    movs	r4, #1
.L_skip_44:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_45
    cmp	r4, #0
    beq	.L_loop
.L_skip_45:
    cmp	r4, #0
    beq	.L_skip_46
    b	.L_skip_20
.L_skip_46:
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r7, #4]
    str	r0, [r7, #8]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    mov	r1, r8
    str	r1, [r7, #4]
    movs	r5, #0
    ldr	r3, [sp, #56]
    add	r2, r3, #0
    mul	r2, r6
    ldr	r4, =PlayerDuelData
    add	r1, r2, r4
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_skip_47
    b	.L_skip_20
.L_skip_47:
    mov	r8, r6
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_2:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_48
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_48:
    add	r3, #1
    add	r5, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r2, [sp, #56]
    add	r3, r2, #0
    mul	r3, r6
    ldr	r4, =PlayerDuelData
    add	r3, r3, r4
    ldrb	r5, [r3, #31]
    lsr	r0, r5, #3
    add	r4, r3, #0
    add	r4, #32
    movs	r2, #3
    add	r1, r2, #0
    ldrb	r6, [r4, #0]
    and	r1, r6
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    str	r0, [r7, #4]
    ldrb	r3, [r3, #31]
    lsr	r0, r3, #3
    ldrb	r4, [r4, #0]
    and	r2, r4
    lsl	r2, r2, #5
    orr	r2, r0
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #4
    str	r0, [r7, #8]
    b	.L_skip_20
    .ltorg
.L_skip_31:
    ldr	r1, [sp, #56]
    add	r0, r1, #0
    mul	r0, r6
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldr	r3, =0x00002AF0
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_skip_20
    b	.L_skip_49
    .ltorg
.L_skip_38:
    movs	r0, #8
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_20
    ldrh	r1, [r4, #56]
    sub	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #5
    bhi	.L_skip_20
    lsl	r1, r1, #5
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r7, #2]
    b	.L_skip_20
.L_skip_36:
    cmp	r5, #0
    bge	.L_skip_20
    movs	r3, #0
    ldr	r6, =PlayerDuelData
    mov	r8, r1
    movs	r0, #11
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r4, =0x00005610
    add	r0, r6, r4
    add	r4, r1, r0
    movs	r5, #4
.L_loop_3:
    ldrb	r2, [r4, #0]
    cmp	r2, #255
    beq	.L_skip_50
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_50
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_50
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000180B
    cmp	r2, r0
    beq	.L_skip_51
    cmp	r2, r0
    bgt	.L_skip_52
    sub	r0, #4
    cmp	r2, r0
    beq	.L_skip_53
    b	.L_skip_50
    .ltorg
.L_skip_52:
    ldr	r0, =0x0000180C
    cmp	r2, r0
    beq	.L_skip_54
    b	.L_skip_50
    .ltorg
.L_skip_53:
    movs	r0, #1
    b	.L_skip_55
.L_skip_51:
    movs	r0, #2
    b	.L_skip_55
.L_skip_54:
    movs	r0, #4
.L_skip_55:
    orr	r3, r0
.L_skip_50:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_3
    cmp	r3, #7
    bne	.L_skip_20
.L_skip_49:
    ldr	r0, =0x00000BB8
    str	r0, [r7, #4]
.L_skip_20:
    movs	r0, #12
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_56
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    mov	r8, r6
    ldr	r0, =card_number_to_id
    mov	sl, r0
.L_loop_5:
    movs	r6, #5
    add	r1, r5, #1
    mov	r9, r1
.L_loop_4:
    movs	r0, #11
    mul	r0, r5
    add	r0, r6, r0
    ldr	r1, =0x00005610
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_57
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    mov	r2, r8
    add	r4, r1, r2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_57
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_57
    ldrh	r2, [r4, #56]
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001357
    cmp	r1, r0
    beq	.L_skip_58
    ldr	r0, =0x0000171F
    cmp	r1, r0
    beq	.L_skip_59
    b	.L_skip_57
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_58:
    movs	r0, #4
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_57
    movs	r0, #31
    and	r2, r0
    movs	r4, #32
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r1, [r7, #2]
    and	r0, r1
    orr	r0, r2
    b	.L_skip_60
.L_skip_59:
    movs	r0, #8
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_57
    lsl	r1, r2, #5
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    orr	r0, r1
.L_skip_60:
    strb	r0, [r7, #2]
.L_skip_57:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_4
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_5
.L_skip_56:
    ldr	r4, =PlayerDuelData
    movs	r5, #127
    mov	r9, r5
    ldr	r1, [sp, #44]
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r6, #128
    mov	r8, r6
    ldr	r0, [sp, #44]
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =0x00002B08
    add	r1, r0, #0
    mul	r1, r6
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r5, #0
    cmp	r0, #0
    bne	F_08012BD8
    bl	F_0801401E
F_08012BD8:
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r4, #0
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r2, #15
    and	r2, r0
    lsr	r0, r0, #4
    mov	ip, r0
    add	r0, r3, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r9, r1
    add	r0, r3, #0
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    mov	r6, r9
    add	r1, r6, r0
    add	r1, r1, r4
    ldrh	r4, [r1, #36]
    lsl	r0, r4, #17
    lsr	r4, r0, #17
    ldrh	r6, [r1, #56]
    add	r0, r1, #0
    add	r0, #58
    ldrb	r0, [r0, #0]
    mov	sl, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #23
    str	r0, [sp, #60]
    sub	r0, r2, #1
    add	r2, r5, #1
    mov	r9, r2
    cmp	r0, #14
    bls	.L_skip_61
    bl	F_08013FE4
.L_skip_61:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    sub	r6, #184
    lsr	r1, r0, #32
    sub	r3, #76
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #12
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #34
    lsr	r1, r0, #32
    sub	r7, #56
    lsr	r1, r0, #32
    sub	r7, #122
    lsr	r1, r0, #32
    sub	r7, #148
    lsr	r1, r0, #32
    sub	r7, #96
    lsr	r1, r0, #32
    sub	r7, #170
    lsr	r1, r0, #32
    sub	r7, #202
    lsr	r1, r0, #32
.L_case:
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    add	r3, r5, #1
    mov	r9, r3
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    beq	.L_skip_62
    bl	F_08013B40
.L_skip_62:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =0x00001309
    cmp	r2, r0
    bne	.L_skip_63
    bl	F_080135B4
.L_skip_63:
    cmp	r2, r0
    ble	.L_skip_64
    b	.L_skip_65
.L_skip_64:
    ldr	r0, =0x000010E3
    cmp	r2, r0
    bne	.L_skip_66
    b	.L_skip_67
.L_skip_66:
    cmp	r2, r0
    ble	.L_skip_68
    b	.L_skip_69
.L_skip_68:
    sub	r0, #9
    cmp	r2, r0
    bne	.L_skip_70
    b	.L_skip_71
.L_skip_70:
    cmp	r2, r0
    bgt	.L_skip_72
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_73
    b	.L_skip_74
.L_skip_73:
    cmp	r2, r0
    bgt	.L_skip_75
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_76
    b	.L_skip_77
.L_skip_76:
    cmp	r2, r0
    ble	.L_skip_78
    b	.L_skip_79
.L_skip_78:
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_80
    b	.L_skip_81
.L_skip_80:
    bl	F_08013B40
    .ltorg
.L_skip_75:
    ldr	r0, =0x000010D8
    cmp	r2, r0
    bne	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    cmp	r2, r0
    ble	.L_skip_84
    b	.L_skip_85
.L_skip_84:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_86
    bl	F_08013B40
.L_skip_86:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #10
    beq	.L_skip_87
    bl	F_08013B40
.L_skip_87:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	F_08013A0A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_72:
    ldr	r0, =0x000010DE
    cmp	r2, r0
    bne	.L_skip_88
    b	.L_skip_89
.L_skip_88:
    cmp	r2, r0
    bgt	.L_skip_90
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_91
    b	.L_skip_92
.L_skip_91:
    cmp	r2, r0
    ble	.L_skip_93
    b	.L_skip_94
.L_skip_93:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_95
    bl	F_08013B40
.L_skip_95:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_96
    bl	F_08013B40
.L_skip_96:
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	.L_skip_97
    .ltorg
.L_skip_90:
    movs	r0, #135
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_98
    b	.L_skip_99
.L_skip_98:
    cmp	r2, r0
    bge	.L_skip_100
    b	.L_skip_101
.L_skip_100:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_102
    b	.L_skip_103
.L_skip_102:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_104
    b	.L_skip_105
.L_skip_104:
    bl	F_08013B40
.L_skip_69:
    ldr	r0, =0x000010ED
    cmp	r2, r0
    bne	.L_skip_106
    b	.L_skip_107
.L_skip_106:
    cmp	r2, r0
    bgt	.L_skip_108
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_109
    b	.L_skip_110
.L_skip_109:
    cmp	r2, r0
    bgt	.L_skip_111
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_112
    b	.L_skip_113
.L_skip_112:
    cmp	r2, r0
    ble	.L_skip_114
    b	.L_skip_115
.L_skip_114:
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_116
    b	.L_skip_117
.L_skip_116:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_111:
    ldr	r0, =0x000010EB
    cmp	r2, r0
    bne	.L_skip_118
    b	.L_skip_119
.L_skip_118:
    cmp	r2, r0
    ble	.L_skip_120
    b	.L_skip_121
.L_skip_120:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_122
    bl	F_08013B40
.L_skip_122:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_123
    bl	F_08013B40
.L_skip_123:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    bl	F_080137F2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_108:
    ldr	r0, =0x00001238
    cmp	r2, r0
    bne	.L_skip_124
    b	.L_skip_125
.L_skip_124:
    cmp	r2, r0
    bgt	.L_skip_126
    sub	r0, #7
    cmp	r2, r0
    bne	.L_skip_127
    b	.L_skip_128
.L_skip_127:
    cmp	r2, r0
    bgt	.L_skip_129
    ldr	r0, =0x000010EE
    cmp	r2, r0
    bne	.L_skip_130
    b	.L_skip_131
.L_skip_130:
    bl	F_08013B40
    .ltorg
.L_skip_129:
    ldr	r0, =0x00001234
    cmp	r2, r0
    bne	.L_skip_132
    b	.L_skip_133
.L_skip_132:
    b	.L_skip_134
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_126:
    ldr	r0, =0x000012C6
    cmp	r2, r0
    bne	.L_skip_135
    b	.L_skip_136
.L_skip_135:
    cmp	r2, r0
    bgt	.L_skip_137
    sub	r0, #132
    cmp	r2, r0
    bne	.L_skip_138
    b	.L_skip_139
.L_skip_138:
    bl	F_08013B40
    .ltorg
.L_skip_137:
    ldr	r0, =0x000012EE
    cmp	r2, r0
    bne	.L_skip_140
    b	.L_skip_141
.L_skip_140:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_142
    b	.L_skip_143
.L_skip_142:
    bl	F_080138FE
    .ltorg
.L_skip_65:
    ldr	r0, =0x000015B3
    cmp	r2, r0
    bne	.L_skip_144
    bl	F_08013A9C
.L_skip_144:
    cmp	r2, r0
    ble	.L_skip_145
    b	.L_skip_146
.L_skip_145:
    ldr	r0, =0x0000145B
    cmp	r2, r0
    bne	.L_skip_147
    bl	F_080136C2
.L_skip_147:
    cmp	r2, r0
    bgt	.L_skip_148
    sub	r0, #201
    cmp	r2, r0
    bne	.L_skip_149
    b	F_08013632
.L_skip_149:
    cmp	r2, r0
    bgt	.L_skip_150
    sub	r0, #122
    cmp	r2, r0
    bne	.L_skip_151
    b	F_080135F0
.L_skip_151:
    cmp	r2, r0
    bgt	.L_skip_152
    sub	r0, #11
    cmp	r2, r0
    bne	.L_skip_153
    b	F_080135BC
.L_skip_153:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_152:
    ldr	r0, =0x0000131A
    cmp	r2, r0
    bne	.L_skip_154
    b	F_08013608
.L_skip_154:
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_150:
    ldr	r0, =0x000013F4
    cmp	r2, r0
    bne	.L_skip_155
    b	F_08013678
.L_skip_155:
    cmp	r2, r0
    bgt	.L_skip_156
    sub	r0, #17
    cmp	r2, r0
    bne	.L_skip_157
    b	F_08013654
.L_skip_157:
    bl	F_08013B40
    .ltorg
.L_skip_156:
    ldr	r0, =0x000013F6
    cmp	r2, r0
    bne	.L_skip_97
    b	F_08013698
.L_skip_97:
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_148:
    ldr	r0, =0x00001496
    cmp	r2, r0
    bne	.L_skip_158
    bl	F_08013804
.L_skip_158:
    cmp	r2, r0
    bgt	.L_skip_159
    sub	r0, #57
    cmp	r2, r0
    bne	.L_skip_160
    bl	F_08013758
.L_skip_160:
    cmp	r2, r0
    bge	.L_skip_161
    b	F_080136D8
.L_skip_161:
    add	r0, #10
    cmp	r2, r0
    bne	.L_skip_162
    bl	F_080137A8
.L_skip_162:
    bl	F_08013B40
    .ltorg
.L_skip_159:
    ldr	r0, =0x000014ED
    cmp	r2, r0
    bne	.L_skip_163
    bl	F_0801387A
.L_skip_163:
    cmp	r2, r0
    bgt	.L_skip_164
    sub	r0, #78
    cmp	r2, r0
    bne	.L_skip_165
    bl	F_08013830
.L_skip_165:
    bl	F_08013B40
    .ltorg
.L_skip_164:
    ldr	r0, =0x0000150C
    cmp	r2, r0
    bne	.L_skip_166
    bl	F_0801389C
.L_skip_166:
    add	r0, #164
    cmp	r2, r0
    bne	.L_skip_167
    bl	F_08013A80
.L_skip_167:
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_146:
    ldr	r0, =0x0000165D
    cmp	r2, r0
    bne	.L_skip_168
    bl	F_0801393E
.L_skip_168:
    cmp	r2, r0
    bgt	.L_skip_169
    sub	r0, #134
    cmp	r2, r0
    bne	.L_skip_170
    bl	F_08013B02
.L_skip_170:
    cmp	r2, r0
    bgt	.L_skip_171
    sub	r0, #8
    cmp	r2, r0
    bne	.L_skip_172
    bl	F_08013ACA
.L_skip_172:
    cmp	r2, r0
    bgt	.L_skip_173
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_174
    bl	F_08013AAE
.L_skip_174:
    bl	F_08013B40
    .ltorg
.L_skip_173:
    ldr	r0, =0x000015D1
    cmp	r2, r0
    bne	.L_skip_175
    bl	F_08013ADC
.L_skip_175:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_171:
    movs	r0, #177
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_176
    bl	F_08013B02
.L_skip_176:
    cmp	r2, r0
    bgt	.L_skip_177
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_178
    bl	F_080138C8
.L_skip_178:
    bl	F_08013B40
.L_skip_177:
    ldr	r0, =0x00001625
    cmp	r2, r0
    bne	.L_skip_179
    bl	F_0801390A
.L_skip_179:
    add	r0, #55
    cmp	r2, r0
    bne	.L_skip_180
    bl	F_08013920
.L_skip_180:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_169:
    ldr	r0, =0x00001661
    cmp	r2, r0
    bne	.L_skip_181
    bl	F_08013990
.L_skip_181:
    cmp	r2, r0
    bgt	.L_skip_182
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_183
    bl	F_08013958
.L_skip_183:
    cmp	r2, r0
    ble	.L_skip_184
    bl	F_0801396E
.L_skip_184:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_185
    bl	F_08013B40
.L_skip_185:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	F_08013B3C
    .ltorg
.L_skip_182:
    ldr	r0, =0x000017FA
    cmp	r2, r0
    bne	.L_skip_186
    bl	F_08013A1C
.L_skip_186:
    cmp	r2, r0
    bgt	.L_skip_187
    ldr	r0, =0x000016CC
    cmp	r2, r0
    bne	.L_skip_188
    bl	F_080139A8
.L_skip_188:
    bl	F_08013B40
    .ltorg
.L_skip_187:
    ldr	r0, =0x000017FB
    cmp	r2, r0
    bne	.L_skip_189
    bl	F_08013A4C
.L_skip_189:
    ldr	r0, =0x00001917
    cmp	r2, r0
    bne	.L_skip_134
    bl	F_08013B24
.L_skip_134:
    add	r5, #1
    mov	r9, r5
    ldr	r6, [sp, #52]
    add	r6, #1
    mov	r8, r6
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_81:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_190
    bl	F_08013B40
.L_skip_190:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #15
    beq	.L_skip_191
    bl	F_08013B40
.L_skip_191:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_77:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_192
    bl	F_08013B40
.L_skip_192:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_193
    bl	F_08013B40
.L_skip_193:
    ldr	r0, [r7, #4]
    movs	r5, #200
    lsl	r5, r5, #1
    add	r0, r0, r5
    b	.L_skip_194
.L_skip_79:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_195
    bl	F_08013B40
.L_skip_195:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #3
    beq	.L_skip_196
    bl	F_08013B40
.L_skip_196:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_74:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_197
    bl	F_08013B40
.L_skip_197:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #2
    add	r0, r0, r4
    bl	F_08013B3E
.L_skip_83:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_198
    bl	F_08013B40
.L_skip_198:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #10
    beq	.L_skip_199
    bl	F_08013B40
.L_skip_199:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    add	r0, r0, r1
    bl	F_08013B3E
.L_skip_85:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_200
    bl	F_08013B40
.L_skip_200:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_201
    bl	F_08013B40
.L_skip_201:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	.L_skip_194
.L_skip_71:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_202
    bl	F_08013B40
.L_skip_202:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #11
    beq	.L_skip_203
    bl	F_08013B40
.L_skip_203:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_92:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_204
    bl	F_08013B40
.L_skip_204:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #13
    beq	.L_skip_205
    bl	F_08013B40
.L_skip_205:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_94:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_206
    bl	F_08013B40
.L_skip_206:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	F_08013B3C
.L_skip_89:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_207
    bl	F_08013B40
.L_skip_207:
    movs	r0, #31
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_208
    bl	F_08013B40
.L_skip_208:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_101:
    movs	r0, #2
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_209
    bl	F_08013B40
.L_skip_209:
    ldr	r0, [r7, #8]
    movs	r4, #200
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r7, #8]
    bl	F_08013B40
.L_skip_99:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_210
    bl	F_08013B40
.L_skip_210:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    bl	F_08013AF6
.L_skip_103:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_211
    bl	F_08013B40
.L_skip_211:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #1
    beq	.L_skip_212
    bl	F_08013B40
.L_skip_212:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_105:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_213
    bl	F_08013B40
.L_skip_213:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #19
    beq	.L_skip_214
    bl	F_08013B40
.L_skip_214:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_67:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_215
    bl	F_08013B40
.L_skip_215:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001477
    cmp	r1, r0
    beq	.L_skip_216
    cmp	r1, r0
    bgt	.L_skip_217
    ldr	r0, =0x00000FE5
    cmp	r1, r0
    ble	.L_skip_218
    bl	F_08013B40
.L_skip_218:
    sub	r0, #1
    b	.L_skip_219
    .ltorg
.L_skip_217:
    ldr	r0, =0x0000182C
    cmp	r1, r0
    ble	.L_skip_220
    bl	F_08013B40
.L_skip_220:
    sub	r0, #2
.L_skip_219:
    cmp	r1, r0
    bge	.L_skip_216
    bl	F_08013B40
.L_skip_216:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    .hword 0xE34A   @ b.n	0x8013a06
    .ltorg
.L_skip_117:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_221
    b	F_08013B40
.L_skip_221:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_222
    b	F_08013B40
.L_skip_222:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_113:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_223
    b	F_08013B40
.L_skip_223:
    ldr	r0, [r7, #4]
    movs	r4, #175
    lsl	r4, r4, #2
    add	r0, r0, r4
    b	F_08013B3E
.L_skip_115:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_224
    b	F_08013B40
.L_skip_224:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_225
    b	F_08013B40
.L_skip_225:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_110:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_226
    b	F_08013B40
.L_skip_226:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #18
    beq	.L_skip_227
    b	F_08013B40
.L_skip_227:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_119:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_228
    b	F_08013B40
.L_skip_228:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #7
    beq	.L_skip_229
    b	F_08013B40
.L_skip_229:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_121:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_230
    b	F_08013B40
.L_skip_230:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #9
    beq	.L_skip_231
    b	F_08013B40
.L_skip_231:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_107:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_232
    b	F_08013B40
.L_skip_232:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #16
    beq	.L_skip_233
    b	F_08013B40
.L_skip_233:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_131:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_234
    b	F_08013B40
.L_skip_234:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #14
    beq	.L_skip_235
    b	F_08013B40
.L_skip_235:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_128:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_236
    b	F_08013B40
.L_skip_236:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	F_08013B3E
.L_skip_133:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_237
    b	F_08013B40
.L_skip_237:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_238
    b	F_08013B40
.L_skip_238:
    ldr	r0, [r7, #4]
    movs	r2, #175
    lsl	r2, r2, #2
    add	r0, r0, r2
    b	F_08013B3E
.L_skip_125:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_239
    b	F_08013B40
.L_skip_239:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_139:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_240
    b	F_08013B40
.L_skip_240:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_241
    b	F_08013B40
.L_skip_241:
    ldr	r0, [r7, #4]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    b	F_08013B3E
.L_skip_136:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_242
    b	F_08013B40
.L_skip_242:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #7
    beq	.L_skip_243
    b	F_08013B40
.L_skip_243:
    cmp	r6, #1
    bne	.L_skip_244
    .hword 0xE262   @ b.n	0x8013a00
.L_skip_244:
    cmp	r6, #2
    beq	.L_skip_245
    b	F_08013B40
.L_skip_245:
    ldr	r0, [r7, #8]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    str	r0, [r7, #8]
    b	F_080138FE
.L_skip_141:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_246
    b	F_08013B40
.L_skip_246:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_247
    b	F_08013B40
.L_skip_247:
    ldr	r0, [r7, #4]
    movs	r3, #200
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_skip_194
.L_skip_143:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_248
    b	F_08013B40
.L_skip_248:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_249
    b	F_08013B40
.L_skip_249:
    ldr	r0, [r7, #4]
    movs	r6, #200
    lsl	r6, r6, #1
    add	r0, r0, r6
.L_skip_194:
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	F_08013B40
