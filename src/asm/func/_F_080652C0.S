.file "_F_080652C0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, .L_pool
    ldr	r0, .L_pool_2
    add	r6, r4, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #30
    lsr	r7, r0, #31
    bl	HandleWinCondition
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_skip
    ldr	r2, .L_pool_3
    movs	r5, #241
    lsl	r5, r5, #3
    add	r3, r2, r5
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r5, [r3, #0]
    and	r0, r5
    strb	r0, [r3, #0]
    ldr	r0, .L_pool_4
    add	r3, r2, r0
    movs	r0, #0
    strb	r0, [r3, #0]
    ldr	r5, .L_pool_5
    add	r3, r2, r5
    add	r0, r1, #0
    ldrb	r5, [r3, #0]
    and	r0, r5
    strb	r0, [r3, #0]
    ldr	r3, .L_pool_6
    add	r0, r2, r3
    ldrb	r5, [r0, #0]
    and	r1, r5
    strb	r1, [r0, #0]
    ldr	r0, .L_pool_7
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_8
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, .L_pool_9
    ldr	r0, .L_pool_10
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, .L_pool_11
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_12
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r5, .L_pool_13
    add	r1, r4, r5
    ldr	r0, .L_pool_14
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
F_08065342:
    movs	r0, #0
    bl	F_08065BE4
.L_pool:
    .word PlayerDuelData
.L_pool_2:
    .word 0x0000562E
.L_pool_3:
    .word 0x0201FD00
.L_pool_4:
    .word 0x00000545
.L_pool_5:
    .word 0x00000544
.L_pool_6:
    .word 0x000007CC
.L_pool_7:
    .word 0x000007BC
.L_pool_8:
    .word 0xFFFC03FF
.L_pool_9:
    .word 0x02019EE0
.L_pool_10:
    .word 0xFFFFFE01
.L_pool_11:
    .word 0x00005634
.L_pool_12:
    .word 0xFF807FFF
.L_pool_13:
    .word 0x00005636
.L_pool_14:
    .word 0xFFFF807F
.L_skip:
    .hword 0x4B08
    add	r5, r4, r3
    ldr	r3, [r5, #0]
    lsl	r0, r3, #9
    lsr	r1, r0, #24
    cmp	r1, #12
    bgt	.L_skip_2
    cmp	r1, #10
    blt	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r1, #1
    beq	.L_skip_5
    cmp	r1, #1
    bgt	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_7
    bl	F_08065BE2
    ldrsb	r4, [r6, r0]
    .hword 0x0000
.L_skip_6:
    cmp	r1, #2
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r1, #3
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    bl	F_08065BE2
.L_skip_2:
    cmp	r1, #110
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    cmp	r1, #110
    bgt	.L_skip_14
    cmp	r1, #100
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, #101
    bne	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    bl	F_08065BE2
.L_skip_14:
    cmp	r1, #111
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, #200
    bne	.L_skip_21
    bl	F_08065BDC
.L_skip_21:
    bl	F_08065BE2
.L_skip_7:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #30
    lsr	r0, r0, #31
    ldr	r1, .L_pool_15
    mul	r0, r1
    add	r0, r0, r4
    sub	r1, #98
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_22
    movs	r0, #46
    cmp	r7, #0
    beq	.L_skip_23
    ldr	r0, .L_pool_16
.L_skip_23:
    movs	r1, #0
    bl	F_08022084
    ldr	r0, [r5, #0]
    ldr	r1, .L_pool_17
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #15
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_15:
    .word 0x00002B08
.L_pool_16:
    .word 0x0000802E
.L_pool_17:
    .word 0xFF807FFF
.L_skip_22:
    .hword 0x2016
    cmp	r7, #0
    beq	.L_skip_25
    ldr	r0, .L_pool_18
.L_skip_25:
    bl	F_080220D4
    ldr	r2, [r5, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_19
    and	r0, r2
.L_skip_24:
    orr	r0, r1
    str	r0, [r5, #0]
    b	F_08065342
.L_pool_18:
    .word 0x00008016
.L_pool_19:
    .word 0xFF807FFF
.L_skip_5:
    .hword 0x481D
    ldr	r3, .L_pool_20
    add	r1, r0, r3
    strb	r2, [r1, #0]
    movs	r5, #0
    mov	ip, r0
    ldr	r7, .L_pool_21
    ldr	r0, .L_pool_22
    mov	r9, r0
    mov	r8, ip
    add	r4, r1, #0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, .L_pool_23
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_26
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_26
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, .L_pool_24
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r7
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_26
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_25
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #148
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #22
    b	.L_skip_30
    .hword 0xFD00, 0x0201   @ stc2	2, cr0, [r0, #-4]
.L_pool_20:
    .word 0x00000914
.L_pool_21:
    .word PlayerDuelData
.L_pool_22:
    .word card_number_to_id
.L_pool_23:
    .word 0x00005610
.L_pool_24:
    .word 0x00002B08
.L_pool_25:
    .word 0x000013F4
.L_skip_29:
    ldr	r0, .L_pool_26
    b	.L_skip_30
.L_pool_26:
    .word 0x00001381
.L_skip_28:
    ldr	r0, .L_pool_27
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #81
.L_skip_30:
    cmp	r1, r0
    beq	.L_skip_27
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_27:
    .word 0x0000144A
.L_skip_31:
    ldr	r0, .L_pool_28
    cmp	r1, r0
    beq	.L_skip_27
    ldr	r0, .L_pool_29
    cmp	r1, r0
    bne	.L_skip_26
.L_skip_27:
    ldr	r0, .L_pool_30
    add	r0, r8
    ldrb	r1, [r4, #0]
    add	r0, r1, r0
    strb	r3, [r0, #0]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_26:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop
    ldr	r0, .L_pool_31
    add	r0, ip
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_32
    cmp	r0, #1
    bls	.L_skip_33
    ldr	r0, .L_pool_32
    ldr	r2, .L_pool_33
    add	r1, r0, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_33
    ldr	r0, .L_pool_34
    bl	AskQuestion
    ldr	r3, .L_pool_32
    ldr	r5, .L_pool_35
    add	r2, r3, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_36
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #14
    b	.L_skip_34
.L_pool_28:
    .word 0x0000151A
.L_pool_29:
    .word 0x0000161B
.L_pool_30:
    .word 0x00000894
.L_pool_31:
    .word 0x00000914
.L_pool_32:
    .word PlayerDuelData
.L_pool_33:
    .word 0x0000562E
.L_pool_34:
    .word 0x0946BA4E
.L_pool_35:
    .word 0x00005634
.L_pool_36:
    .word 0xFF807FFF
.L_skip_33:
    .hword 0x4801
    ldr	r1, .L_pool_37
    add	r3, r0, r1
    b	.L_skip_35
    movs	r2, #80
    lsl	r2, r0, #8
.L_pool_37:
    .word 0x00005634
.L_skip_9:
    ldr	r1, .L_pool_38
    ldr	r2, .L_pool_39
    add	r3, r1, r2
    ldrb	r2, [r3, #0]
    ldr	r5, .L_pool_40
    add	r0, r1, r5
    strb	r2, [r0, #0]
    movs	r5, #0
    mov	ip, r1
    ldr	r0, .L_pool_41
    mov	sl, r0
    mov	r9, r6
    ldr	r1, .L_pool_42
    mov	r8, r1
    ldr	r2, .L_pool_43
    add	r7, r0, r2
    ldr	r6, .L_pool_44
    add	r6, ip
.L_loop_2:
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_36
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_36
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, .L_pool_45
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, sl
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_36
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, .L_pool_46
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_36
    ldrb	r1, [r3, #0]
    add	r0, r1, r6
    strb	r4, [r0, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
.L_skip_36:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_2
    ldr	r0, .L_pool_39
    add	r0, ip
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_37
.L_skip_32:
    ldr	r2, .L_pool_41
    ldr	r5, .L_pool_47
    add	r3, r2, r5
.L_skip_35:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_48
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	F_08065342
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_38:
    .word 0x0201FD00
.L_pool_39:
    .word 0x00000914
.L_pool_40:
    .word 0x00000915
.L_pool_41:
    .word PlayerDuelData
.L_pool_42:
    .word card_number_to_id
.L_pool_43:
    .word 0x00005610
.L_pool_44:
    .word 0x00000894
.L_pool_45:
    .word 0x00002B08
.L_pool_46:
    .word 0x0000161B
.L_pool_47:
    .word 0x00005634
.L_pool_48:
    .word 0xFF807FFF
.L_skip_37:
    .hword 0x4804
    ldr	r1, .L_pool_49
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_50
    and	r0, r1
    movs	r1, #220
    lsl	r1, r1, #14
    b	.L_skip_34
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
.L_pool_49:
    .word 0x00005634
.L_pool_50:
    .word 0xFF807FFF
.L_skip_11:
    .hword 0x493A
    ldr	r3, .L_pool_52
    add	r0, r1, r3
    strb	r2, [r0, #0]
    movs	r5, #0
    add	r7, r4, #0
    add	r6, r0, #0
    ldr	r0, .L_pool_53
    add	r0, r0, r1
    mov	r8, r0
.L_loop_3:
    ldr	r1, .L_pool_54
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #30
    lsr	r1, r3, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, .L_pool_55
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_38
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_38
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, .L_pool_56
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_38
    lsr	r0, r3, #31
    add	r1, r4, #0
    bl	F_08064FA8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_38
    ldrb	r0, [r6, #0]
    add	r0, r8
    strb	r4, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
.L_skip_38:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_3
    movs	r5, #0
    ldr	r3, .L_pool_57
    mov	r9, r3
    ldr	r1, .L_pool_54
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r2, .L_pool_56
    mul	r0, r2
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_39
    add	r6, r3, #0
    add	r7, r2, #0
    ldr	r3, .L_pool_51
    mov	sl, r3
    ldr	r0, .L_pool_52
    add	r0, sl
    mov	r8, r0
.L_loop_4:
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #30
    lsr	r0, r4, #31
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, .L_pool_58
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #0
    mov	ip, r0
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, .L_pool_59
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_60
    cmp	r1, r0
    beq	.L_skip_40
    cmp	r1, r0
    bgt	.L_skip_41
    ldr	r0, .L_pool_61
    cmp	r1, r0
    beq	.L_skip_40
    b	.L_skip_42
.L_pool_51:
    .word 0x0201FD00
.L_pool_52:
    .word 0x00000914
.L_pool_53:
    .word 0x00000894
.L_pool_54:
    .word 0x0000562E
.L_pool_55:
    .word 0x00005610
.L_pool_56:
    .word 0x00002B08
.L_pool_57:
    .word PlayerDuelData
.L_pool_58:
    .word 0x00002924
.L_pool_59:
    .word card_number_to_id
.L_pool_60:
    .word 0x00001459
.L_pool_61:
    .word 0x00001181
.L_skip_41:
    ldr	r0, .L_pool_62
    cmp	r1, r0
    bne	.L_skip_42
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_42
    lsr	r0, r4, #31
    mul	r0, r7
    add	r0, r0, r6
    ldr	r1, [r0, #0]
    ldr	r0, .L_pool_63
    cmp	r1, r0
    bls	.L_skip_42
    movs	r1, #1
    mov	ip, r1
.L_skip_42:
    mov	r2, ip
    cmp	r2, #0
    beq	.L_skip_43
.L_skip_40:
    ldr	r0, .L_pool_64
    add	r0, sl
    mov	r1, r8
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    strb	r3, [r0, #0]
    mov	r2, r8
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_43:
    add	r5, #1
    ldr	r1, .L_pool_65
    mov	r3, r9
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r2, .L_pool_66
    mul	r0, r2
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_4
.L_skip_39:
    movs	r5, #0
    ldr	r7, .L_pool_67
    movs	r3, #1
    mov	r8, r3
    ldr	r0, .L_pool_68
    mov	r9, r0
    mov	r6, r9
    add	r6, #128
.L_loop_5:
    ldr	r1, .L_pool_65
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #30
    lsr	r0, r3, #31
    mov	r2, r8
    sub	r0, r2, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, .L_pool_69
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_44
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_44
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, .L_pool_66
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_44
    lsr	r0, r3, #31
    mov	r3, r8
    sub	r0, r3, r0
    add	r1, r4, #0
    bl	F_08064FA8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_44
    ldrb	r0, [r6, #0]
    add	r0, r9
    strb	r4, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
.L_skip_44:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_5
    ldr	r2, .L_pool_70
    ldr	r5, .L_pool_71
    add	r1, r2, r5
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_45
    ldr	r4, .L_pool_67
    ldr	r1, .L_pool_65
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r1, #2
    movs	r2, #0
    bl	F_08059478
    ldr	r2, .L_pool_72
    add	r4, r4, r2
    ldr	r0, [r4, #0]
    ldr	r1, .L_pool_73
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r4, #0]
    b	F_08065342
.L_pool_62:
    .word 0x00001775
.L_pool_63:
    .word 0x000001F3
.L_pool_64:
    .word 0x00000894
.L_pool_65:
    .word 0x0000562E
.L_pool_66:
    .word 0x00002B08
.L_pool_67:
    .word PlayerDuelData
.L_pool_68:
    .word 0x02020594
.L_pool_69:
    .word 0x00005610
.L_pool_70:
    .word 0x0201FD00
.L_pool_71:
    .word 0x00000914
.L_pool_72:
    .word 0x00005634
.L_pool_73:
    .word 0xFF807FFF
.L_skip_45:
    .hword 0x2500
    ldrb	r3, [r1, #0]
    cmp	r5, r3
    bge	.L_skip_46
    ldr	r0, .L_pool_74
    add	r0, r0, r2
    mov	sl, r0
    ldr	r2, .L_pool_75
    mov	r8, r2
    movs	r7, #127
    movs	r4, #128
    mov	r9, r1
    movs	r6, #1
.L_loop_6:
    mov	r3, sl
    add	r0, r5, r3
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, .L_pool_76
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    add	r2, r7, #0
    and	r2, r0
    cmp	r2, #5
    beq	.L_skip_47
    cmp	r2, #5
    bgt	.L_skip_48
    cmp	r2, #0
    beq	.L_skip_49
    b	.L_skip_50
.L_pool_74:
    .word 0x00000894
.L_pool_75:
    .word PlayerDuelData
.L_pool_76:
    .word 0x00002B08
.L_skip_48:
    cmp	r2, #10
    beq	.L_skip_47
    cmp	r2, #13
    bne	.L_skip_50
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #144
    lsl	r1, r1, #19
    b	.L_skip_51
.L_skip_49:
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #140
    lsl	r1, r1, #19
.L_skip_51:
    orr	r3, r1
    orr	r0, r3
    movs	r1, #0
    bl	F_080234F4
    b	.L_skip_50
.L_skip_47:
    add	r0, r3, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, .L_pool_77
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #152
    lsl	r1, r1, #19
    orr	r3, r1
    orr	r0, r3
    movs	r1, #0
    bl	F_080234F4
.L_skip_50:
    add	r5, #1
    mov	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop_6
.L_skip_46:
    ldr	r2, .L_pool_78
    ldr	r1, .L_pool_79
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_80
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_77:
    .word 0x00002B08
.L_pool_78:
    .word PlayerDuelData
.L_pool_79:
    .word 0x00005634
.L_pool_80:
    .word 0xFF807FFF
.L_skip_4:
    .hword 0x0E00
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, .L_pool_81
    and	r1, r3
    orr	r1, r0
    str	r1, [r5, #0]
    b	F_08065342
.L_pool_81:
    .word 0xFF807FFF
.L_skip_16:
    .hword 0x2006
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r1, .L_pool_82
    ldr	r2, .L_pool_83
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    cmp	r5, r3
    bge	.L_skip_52
    add	r6, r0, #0
    ldr	r0, .L_pool_84
    add	r4, r1, r0
.L_loop_7:
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r5, #1
    ldrb	r1, [r6, #0]
    cmp	r5, r1
    blt	.L_loop_7
.L_skip_52:
    ldr	r0, .L_pool_82
    ldr	r2, .L_pool_83
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    ldr	r4, .L_pool_85
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #7
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r5, [r4, #0]
    and	r0, r5
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, .L_pool_86
    ldr	r3, .L_pool_87
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_88
    and	r0, r3
    b	.L_skip_34
.L_pool_82:
    .word 0x0201FD00
.L_pool_83:
    .word 0x00000914
.L_pool_84:
    .word 0x00000894
.L_pool_85:
    .word 0x02019F24
.L_pool_86:
    .word PlayerDuelData
.L_pool_87:
    .word 0x00005634
.L_pool_88:
    .word 0xFF807FFF
.L_skip_18:
    .hword 0x2500
    ldr	r0, .L_pool_89
    ldr	r2, .L_pool_90
    add	r1, r0, r2
    ldrb	r3, [r1, #0]
    cmp	r5, r3
    bge	.L_skip_53
    sub	r2, #128
    add	r4, r0, r2
    add	r3, r1, #0
    ldr	r2, .L_pool_91
.L_loop_8:
    add	r1, r5, r4
    ldr	r0, [r2, #36]
    lsr	r0, r0, #11
    strb	r0, [r1, #0]
    add	r2, #4
    add	r5, #1
    ldrb	r0, [r3, #0]
    cmp	r5, r0
    blt	.L_loop_8
.L_skip_53:
    ldr	r1, .L_pool_92
    ldr	r3, .L_pool_93
    add	r2, r1, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_94
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_89:
    .word 0x0201FD00
.L_pool_90:
    .word 0x00000914
.L_pool_91:
    .word 0x02019F00
.L_pool_92:
    .word PlayerDuelData
.L_pool_93:
    .word 0x00005634
.L_pool_94:
    .word 0xFF807FFF
.L_skip_13:
    .hword 0x4826
    add	r1, r4, r0
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_pool_96
    add	r1, r4, r3
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    sub	r3, #2
    add	r1, r4, r3
    ldr	r0, .L_pool_97
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, [r5, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_98
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_20:
    ldr	r4, .L_pool_99
    ldr	r3, .L_pool_100
    add	r6, r4, r3
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #17
    ldr	r5, .L_pool_101
    ldr	r0, .L_pool_102
    add	r1, r5, r0
    lsr	r0, r2, #24
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bcs	.L_skip_54
    ldr	r2, .L_pool_103
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	F_08051298
    cmp	r0, #0
    bne	.L_skip_55
    bl	F_08065342
.L_skip_55:
    ldr	r3, .L_pool_95
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, .L_pool_96
    add	r1, r4, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_97
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    bl	F_08065342
.L_pool_95:
    .word 0x00005637
.L_pool_96:
    .word 0x00005638
.L_pool_97:
    .word 0xFFFF807F
.L_pool_98:
    .word 0xFF807FFF
.L_pool_99:
    .word PlayerDuelData
.L_pool_100:
    .word 0x00005636
.L_pool_101:
    .word 0x0201FD00
.L_pool_102:
    .word 0x00000914
.L_pool_103:
    .word 0x00000894
.L_skip_54:
    ldr	r0, .L_pool_104
    and	r0, r3
    strh	r0, [r6, #0]
    ldr	r3, .L_pool_105
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_106
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #9
.L_skip_34:
    orr	r0, r1
    str	r0, [r2, #0]
    bl	F_08065342
.L_pool_104:
    .word 0xFFFF807F
.L_pool_105:
    .word 0x00005634
.L_pool_106:
    .word 0xFF807FFF
