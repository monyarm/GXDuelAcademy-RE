.file "_F_08067586.S"
.thumb
.L_loop:
    movs	r0, #0
    bl	F_08067E1A
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldr	r0, [r5, #0]
    lsl	r6, r0, #11
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015D2
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x000013A7
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =0x00001184
    cmp	r1, r0
    beq	.L_skip_7
    ldr	r0, =0x00001397
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001419
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldr	r0, =0x00001566
    b	.L_skip_11
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001829
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_14
    ldr	r0, =0x00001643
    cmp	r1, r0
    beq	.L_skip_15
    ldr	r0, =0x000017ED
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =0x00001912
    cmp	r1, r0
    bne	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #32
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_9
    .ltorg
.L_skip_18:
    ldr	r0, =0x00001915
.L_skip_11:
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_21
    b	.L_skip_9
.L_skip_21:
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_22
    b	.L_skip_9
.L_skip_22:
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_23
    ldr	r0, =0x0000803B
.L_skip_23:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    ldrb	r4, [r5, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_25
    b	.L_skip_9
.L_skip_25:
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_26
    ldr	r0, =0x0000803B
.L_skip_26:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_24
    .ltorg
.L_skip_5:
    lsr	r2, r6, #24
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    lsl	r0, r0, #16
    orr	r2, r0
    add	r0, r7, #0
    movs	r1, #18
    bl	F_08059478
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_27
.L_skip_15:
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_28
    ldr	r0, =0x0000803B
.L_skip_28:
    lsr	r1, r6, #24
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r0, #1
    ldrb	r4, [r5, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_9
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_30
    ldr	r0, =0x0000803B
.L_skip_30:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_31
    ldr	r0, =0x0000803B
.L_skip_31:
    lsr	r1, r6, #24
    movs	r2, #27
.L_skip_24:
    bl	DrawDialogueNumber
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_32
    ldr	r0, =0x00008001
.L_skip_32:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	F_08022084
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r2, #59
    cmp	r7, #0
    beq	.L_skip_33
    ldr	r2, =0x0000803B
.L_skip_33:
    ldr	r0, =0x02020C20
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
.L_skip_29:
    movs	r2, #14
    bl	DrawDialogueNumber
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    lsl	r0, r7, #31
    lsr	r1, r6, #24
    ldr	r2, =0x24600000
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r6, #24
    ldrh	r5, [r5, #2]
    lsl	r2, r5, #19
    lsr	r2, r2, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080234F4
.L_skip_9:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_34
    ldr	r0, =0x00008003
.L_skip_34:
    ldr	r5, =0x02020C20
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	F_08022084
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    ldr	r3, =card_number_to_id
    ldr	r4, =PlayerDuelData
    mov	sl, r4
    ldrh	r0, [r5, #2]
    lsl	r4, r0, #19
    lsr	r1, r4, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001643
    cmp	r1, r0
    beq	.L_skip_37
    cmp	r1, r0
    bgt	.L_skip_38
    ldr	r0, =0x00001397
    cmp	r1, r0
    beq	.L_skip_39
    add	r0, #16
    cmp	r1, r0
    beq	.L_skip_40
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    ldr	r0, =0x00001829
    cmp	r1, r0
    beq	.L_skip_41
    cmp	r1, r0
    bgt	.L_skip_42
    sub	r0, #60
    cmp	r1, r0
    beq	.L_skip_43
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_42:
    ldr	r0, =0x000018F2
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_45
.L_skip_44:
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_39:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_46
    b	.L_skip_36
.L_skip_46:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_47
    ldr	r0, =0x0000803B
.L_skip_47:
    ldrh	r3, [r5, #2]
    lsl	r1, r3, #19
    b	.L_skip_48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    sub	r0, r6, r7
    lsr	r2, r4, #24
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    lsl	r1, r1, #16
    orr	r2, r1
    movs	r1, #18
    bl	F_08059478
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_27
.L_skip_37:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_49
    ldr	r0, =0x0000803B
.L_skip_49:
    lsr	r1, r4, #24
    movs	r2, #14
    bl	DrawDialogueNumber
    b	.L_skip_36
    .ltorg
.L_skip_43:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_36
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_50
    ldr	r0, =0x0000803B
.L_skip_50:
    ldrh	r4, [r5, #2]
    lsl	r1, r4, #19
.L_skip_48:
    lsr	r1, r1, #24
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_51
    ldr	r0, =0x00008001
.L_skip_51:
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    bl	F_08022084
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    lsr	r1, r4, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_36
    sub	r0, r6, r7
    and	r0, r6
    lsl	r0, r0, #31
    lsr	r1, r4, #24
    ldr	r2, =0x24600000
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r4, #24
    ldr	r2, [r5, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080234F4
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_52
    ldr	r0, =0x0000803B
.L_skip_52:
    lsr	r1, r4, #24
    movs	r2, #28
    bl	DrawDialogueNumber
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_53
    ldr	r0, =0x00008001
.L_skip_53:
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    bl	F_08022084
.L_skip_36:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_54
    ldr	r0, =0x00008003
.L_skip_54:
    ldr	r4, =0x02020C20
    ldrh	r3, [r4, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    bl	F_08022084
    ldrb	r0, [r4, #11]
    add	r0, #1
    b	.L_skip_55
    .ltorg
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_56
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00005632
    add	r2, r2, r4
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #240
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x02020C20
    movs	r0, #0
    strb	r0, [r1, #10]
    strb	r0, [r1, #11]
    b	F_08067E1A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    add	r0, r7, #0
    movs	r1, #0
    bl	F_08021A78
    ldr	r4, =0x02020C20
    mov	r8, r4
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_57
    ldr	r2, =PlayerDuelData
    mov	r9, r2
    ldrh	r3, [r4, #2]
    lsl	r4, r3, #19
    lsr	r1, r4, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_57
    ldr	r3, =card_number_to_id
    add	r1, r2, #0
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000111B
    cmp	r1, r0
    bgt	.L_skip_57
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_57
    add	r0, r2, #0
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_57
    movs	r0, #10
    mov	r4, r8
.L_skip_55:
    strb	r0, [r4, #11]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_57:
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_58
    .ltorg
    movs	r3, #92
    cmp	r7, #0
    beq	.L_skip_59
    ldr	r3, =0x0000805C
    ldrh	r1, [r5, #2]
    lsr	r0, r1, #5
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, [r5, #0]
    lsr	r0, r0, #13
.L_skip_60:
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r7, #0
    beq	.L_skip_61
    ldr	r0, [r5, #0]
    lsr	r0, r0, #13
    b	.L_skip_62
.L_skip_61:
    ldrh	r5, [r5, #2]
    lsr	r0, r5, #5
.L_skip_62:
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r0, r3, #0
    bl	DrawDialogueNumber
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_58
    .ltorg
    movs	r2, #93
    mov	r9, r2
    cmp	r7, #0
    beq	.L_skip_63
    ldr	r3, =0x0000805D
    mov	r9, r3
.L_skip_63:
    ldrh	r4, [r5, #28]
    mov	r8, r4
    ldrh	r2, [r5, #52]
    movs	r4, #0
    cmp	r7, #0
    bne	.L_skip_64
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_65
.L_skip_64:
    movs	r4, #1
.L_skip_65:
    add	r0, r5, #0
    add	r0, #60
    ldrb	r0, [r0, #0]
    movs	r3, #2
    and	r3, r0
    orr	r3, r4
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    orr	r3, r0
    movs	r6, #0
    cmp	r7, #1
    bne	.L_skip_66
    ldrb	r4, [r5, #0]
    and	r7, r4
    cmp	r7, #0
    bne	.L_skip_67
.L_skip_66:
    movs	r6, #1
.L_skip_67:
    add	r0, r5, #0
    add	r0, #36
    ldrb	r0, [r0, #0]
    movs	r4, #2
    and	r4, r0
    orr	r4, r6
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    orr	r4, r0
    ldr	r0, [r5, #32]
    cmp	r0, #0
    beq	.L_skip_68
    movs	r1, #8
    orr	r1, r4
    b	.L_skip_69
    .ltorg
.L_skip_68:
    add	r1, r4, #0
.L_skip_69:
    ldr	r0, [r5, #56]
    cmp	r0, #0
    beq	.L_skip_70
    movs	r0, #8
    orr	r3, r0
.L_skip_70:
    lsl	r3, r3, #8
    orr	r3, r1
    mov	r0, r9
    mov	r1, r8
    bl	DrawDialogueText
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_58
    .ltorg
    ldr	r5, =0x02020C20
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080666B8
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_71
    ldr	r0, =0x0000803B
.L_skip_71:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	DrawDialogueNumber
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldr	r0, [r5, #0]
    lsl	r5, r0, #11
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001135
    cmp	r1, r0
    beq	.L_skip_72
    cmp	r1, r0
    bgt	.L_skip_73
    sub	r0, #6
    cmp	r1, r0
    beq	.L_skip_72
    b	.L_skip_74
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_73:
    ldr	r0, =0x000012AC
    cmp	r1, r0
    beq	.L_skip_75
    b	.L_skip_74
    .ltorg
.L_skip_72:
    lsl	r0, r7, #31
    ldr	r4, =0x02020C20
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r2, r1, #24
    ldr	r3, =0x26600000
    orr	r2, r3
    orr	r0, r2
    lsr	r1, r1, #24
    ldrh	r4, [r4, #2]
    lsl	r2, r4, #19
    lsr	r2, r2, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080234F4
    b	.L_skip_74
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_75:
    movs	r0, #66
    cmp	r7, #0
    beq	.L_skip_76
    ldr	r0, =0x00008042
.L_skip_76:
    lsr	r1, r5, #24
    bl	F_08022084
.L_skip_74:
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_58
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    cmp	r7, #0
    beq	.L_skip_77
    ldr	r5, =0x0946A26A
    ldr	r4, =0x02020C20
    ldrh	r1, [r4, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    ldrb	r0, [r4, #11]
    add	r0, #1
    strb	r0, [r4, #11]
    b	.L_skip_78
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    ldr	r1, =0x03000040
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_79
    ldr	r0, =0x020278D0
    ldr	r3, =0x00000816
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
    b	.L_skip_78
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    ldr	r0, =0x0000F057
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x02020C20
    ldrh	r1, [r1, #2]
    lsl	r3, r1, #19
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	F_08026E60
    ldr	r1, =0x02020630
    movs	r4, #179
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_78:
    ldr	r1, =0x02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_58
    .ltorg
    ldr	r1, =0x02020630
    movs	r3, #179
    lsl	r3, r3, #3
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_80
    b	.L_loop
.L_skip_80:
    ldr	r0, =0x020278D0
    ldr	r4, =0x000005A2
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    ldr	r2, =0x00000816
    add	r0, r0, r2
    strh	r1, [r0, #0]
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r0, =0x020278D0
    ldr	r3, =0x00000816
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_81
    movs	r0, #1
    sub	r0, r0, r7
    ldrh	r4, [r5, #2]
    lsl	r1, r4, #19
    lsr	r1, r1, #24
    bl	F_0801AA84
    movs	r0, #60
    cmp	r7, #1
    beq	.L_skip_82
    ldr	r0, =0x0000803C
.L_skip_82:
    ldrh	r2, [r5, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #101
    cmp	r7, #0
    beq	.L_skip_83
    ldr	r0, =0x00008065
.L_skip_83:
    bl	F_080220D4
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_27
    .ltorg
.L_skip_81:
    movs	r0, #2
.L_skip_27:
    strb	r0, [r5, #11]
    bl	.L_loop
    add	r0, r7, #0
    movs	r1, #1
    bl	F_08021A78
    ldr	r1, =0x02020C20
    movs	r0, #2
.L_skip_58:
    strb	r0, [r1, #11]
    bl	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
