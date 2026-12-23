.file "_F_080674DC.S"
.thumb
F_080674DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r7, r0, #0
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r5, r1, #0
    cmp	r0, #13
    bls	.L_skip
    bl	.L_F_08067DAC
.L_skip:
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
    .word .L_F_08067DAC
    .word .L_F_08067DAC
    .word .L_F_08067DAC
    .word .L_F_08067DAC
    .word .L_F_08067DAC
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    beq	.L_skip_3
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080666B8
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803B
.L_skip_2:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
    bl	.L_F_08067E18
    .ltorg
.L_skip_3:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    strb	r4, [r5, #10]
    strb	r4, [r5, #11]
.L_F_08067586:
    movs	r0, #0
    bl	.L_F_08067E1A
.L_skip_4:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GIANT_ORC
    cmp	r1, r0
    bne	.L_skip_5
    b	.L_skip_32
.L_skip_5:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_23
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_INSECT_SOLDIERS_OF_THE_SKY
    cmp	r1, r0
    beq	.L_skip_16
    ldr	r0, =CARD_LUMINOUS_SOLDIER
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_32
.L_skip_8:
    ldr	r0, =0x00001566
    b	.L_skip_14
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_SASUKE_SAMURAI_4
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_35
.L_skip_10:
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_MIRAGE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_24
    ldr	r0, =CARD_PENUMBRAL_SOLDIER_LADY
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_GOBLIN_ELITE_ATTACK_FORCE
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_32
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #32
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_36
    .ltorg
.L_skip_13:
    ldr	r0, =0x00001915
.L_skip_14:
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_32
.L_skip_15:
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_17
    b	.L_skip_36
.L_skip_17:
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    movs	r1, #6
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_36
.L_skip_18:
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_19
    ldr	r0, =0x0000803B
.L_skip_19:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    movs	r0, #1
    ldrb	r4, [r5, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_21
    b	.L_skip_36
.L_skip_21:
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #2
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_36
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_22
    ldr	r0, =0x0000803B
.L_skip_22:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_30
    .ltorg
.L_skip_23:
    lsr	r2, r6, #24
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    lsl	r0, r0, #16
    orr	r2, r0
    add	r0, r7, #0
    movs	r1, #18
    bl	TriggerCardEffectEvent
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_86
.L_skip_24:
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_25
    ldr	r0, =0x0000803B
.L_skip_25:
    lsr	r1, r6, #24
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r0, #1
    ldrb	r4, [r5, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_36
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #1
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_36
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_27
    ldr	r0, =0x0000803B
.L_skip_27:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_36
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_29
    ldr	r0, =0x0000803B
.L_skip_29:
    lsr	r1, r6, #24
    movs	r2, #27
.L_skip_30:
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_31
    ldr	r0, =0x00008001
.L_skip_31:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    movs	r2, #59
    cmp	r7, #0
    beq	.L_skip_33
    ldr	r2, =0x0000803B
.L_skip_33:
    ldr	r0, =UnkRam_02020C20
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
.L_skip_34:
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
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
    bl	TriggerCardEffectEventAtLocation
.L_skip_36:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_37
    ldr	r0, =0x00008003
.L_skip_37:
    ldr	r5, =UnkRam_02020C20
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_38
    b	.L_skip_56
.L_skip_38:
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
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
    ldr	r2, =DUELIST_SIZE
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
    ldr	r0, =CARD_MIRAGE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_46
    cmp	r1, r0
    bgt	.L_skip_39
    ldr	r0, =CARD_LUMINOUS_SOLDIER
    cmp	r1, r0
    beq	.L_skip_42
    add	r0, #16
    cmp	r1, r0
    beq	.L_skip_45
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_SASUKE_SAMURAI_4
    cmp	r1, r0
    beq	.L_skip_52
    cmp	r1, r0
    bgt	.L_skip_40
    sub	r0, #60
    cmp	r1, r0
    beq	.L_skip_48
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    ldr	r0, =CARD_STEAMROID
    cmp	r1, r0
    bne	.L_skip_41
    b	.L_skip_53
.L_skip_41:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_42:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #2
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_43
    b	.L_skip_56
.L_skip_43:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_44
    ldr	r0, =0x0000803B
.L_skip_44:
    ldrh	r3, [r5, #2]
    lsl	r1, r3, #19
    b	.L_skip_50
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    sub	r0, r6, r7
    lsr	r2, r4, #24
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    lsl	r1, r1, #16
    orr	r2, r1
    movs	r1, #18
    bl	TriggerCardEffectEvent
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_86
.L_skip_46:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_47
    ldr	r0, =0x0000803B
.L_skip_47:
    lsr	r1, r4, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_56
    .ltorg
.L_skip_48:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #1
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_56
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_49
    ldr	r0, =0x0000803B
.L_skip_49:
    ldrh	r4, [r5, #2]
    lsl	r1, r4, #19
.L_skip_50:
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_51
    ldr	r0, =0x00008001
.L_skip_51:
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_52:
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
    bge	.L_skip_56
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
    bl	TriggerCardEffectEventAtLocation
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_86
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    movs	r0, #59
    cmp	r7, #1
    beq	.L_skip_54
    ldr	r0, =0x0000803B
.L_skip_54:
    lsr	r1, r4, #24
    movs	r2, #28
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_55
    ldr	r0, =0x00008001
.L_skip_55:
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    bl	QueueActionParam
.L_skip_56:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_57
    ldr	r0, =0x00008003
.L_skip_57:
    ldr	r4, =UnkRam_02020C20
    ldrh	r3, [r4, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    bl	QueueActionParam
    ldrb	r0, [r4, #11]
    add	r0, #1
    b	.L_skip_59
    .ltorg
.L_case_2:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_58
    ldr	r2, =Duelist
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
    ldr	r1, =UnkRam_02020C20
    movs	r0, #0
    strb	r0, [r1, #10]
    strb	r0, [r1, #11]
    b	.L_F_08067E1A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_58:
    add	r0, r7, #0
    movs	r1, #0
    bl	F_08021A78
    ldr	r4, =UnkRam_02020C20
    mov	r8, r4
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_60
    ldr	r2, =Duelist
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
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_60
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
    bgt	.L_skip_60
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_60
    add	r0, r2, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_60
    movs	r0, #10
    mov	r4, r8
.L_skip_59:
    strb	r0, [r4, #11]
    b	.L_F_08067586
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_87
    .ltorg
.L_case_3:
    movs	r3, #92
    cmp	r7, #0
    beq	.L_skip_61
    ldr	r3, =0x0000805C
    ldrh	r1, [r5, #2]
    lsr	r0, r1, #5
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    ldr	r0, [r5, #0]
    lsr	r0, r0, #13
.L_skip_62:
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r7, #0
    beq	.L_skip_63
    ldr	r0, [r5, #0]
    lsr	r0, r0, #13
    b	.L_skip_64
.L_skip_63:
    ldrh	r5, [r5, #2]
    lsr	r0, r5, #5
.L_skip_64:
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r0, r3, #0
    bl	QueueActionParams
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_87
    .ltorg
.L_case_4:
    movs	r2, #93
    mov	r9, r2
    cmp	r7, #0
    beq	.L_skip_65
    ldr	r3, =0x0000805D
    mov	r9, r3
.L_skip_65:
    ldrh	r4, [r5, #28]
    mov	r8, r4
    ldrh	r2, [r5, #52]
    movs	r4, #0
    cmp	r7, #0
    bne	.L_skip_66
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_67
.L_skip_66:
    movs	r4, #1
.L_skip_67:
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
    bne	.L_skip_68
    ldrb	r4, [r5, #0]
    and	r7, r4
    cmp	r7, #0
    bne	.L_skip_69
.L_skip_68:
    movs	r6, #1
.L_skip_69:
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
    beq	.L_skip_70
    movs	r1, #8
    orr	r1, r4
    b	.L_skip_71
    .ltorg
.L_skip_70:
    add	r1, r4, #0
.L_skip_71:
    ldr	r0, [r5, #56]
    cmp	r0, #0
    beq	.L_skip_72
    movs	r0, #8
    orr	r3, r0
.L_skip_72:
    lsl	r3, r3, #8
    orr	r3, r1
    mov	r0, r9
    mov	r1, r8
    bl	QueueActionParams3
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_87
    .ltorg
.L_case_5:
    ldr	r5, =UnkRam_02020C20
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080666B8
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_73
    ldr	r0, =0x0000803B
.L_skip_73:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SWORDSMAN_FROM_A_FOREIGN_LAND
    cmp	r1, r0
    beq	.L_skip_75
    cmp	r1, r0
    bgt	.L_skip_74
    sub	r0, #6
    cmp	r1, r0
    beq	.L_skip_75
    b	.L_skip_78
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_74:
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r1, r0
    beq	.L_skip_76
    b	.L_skip_78
    .ltorg
.L_skip_75:
    lsl	r0, r7, #31
    ldr	r4, =UnkRam_02020C20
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
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_78
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_76:
    movs	r0, #66
    cmp	r7, #0
    beq	.L_skip_77
    ldr	r0, =0x00008042
.L_skip_77:
    lsr	r1, r5, #24
    bl	QueueActionParam
.L_skip_78:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_87
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    cmp	r7, #0
    beq	.L_skip_79
    ldr	r5, =str_5_s_7_has_been_selected_as_attack_target_3
    ldr	r4, =UnkRam_02020C20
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
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_80
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_80:
    ldr	r0, =0x0000F057
    ldr	r4, =Duelist
    ldr	r1, =UnkRam_02020C20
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
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	QueueDuelCommandOneArg
    ldr	r1, =UnkRam_02020630
    movs	r4, #179
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_81:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_87
    .ltorg
.L_case_7:
    ldr	r1, =UnkRam_02020630
    movs	r3, #179
    lsl	r3, r3, #3
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_82
    b	.L_F_08067586
.L_skip_82:
    ldr	r0, =PromptState
    ldr	r4, =0x000005A2
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    strh	r1, [r0, #0]
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_86
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_85
    movs	r0, #1
    sub	r0, r0, r7
    ldrh	r4, [r5, #2]
    lsl	r1, r4, #19
    lsr	r1, r1, #24
    bl	F_0801AA84
    movs	r0, #60
    cmp	r7, #1
    beq	.L_skip_83
    ldr	r0, =0x0000803C
.L_skip_83:
    ldrh	r2, [r5, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #101
    cmp	r7, #0
    beq	.L_skip_84
    ldr	r0, =0x00008065
.L_skip_84:
    bl	QueueAction
    ldrb	r0, [r5, #11]
    add	r0, #1
    b	.L_skip_86
    .ltorg
.L_skip_85:
    movs	r0, #2
.L_skip_86:
    strb	r0, [r5, #11]
    bl	.L_F_08067586
.L_case_9:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_08021A78
    ldr	r1, =UnkRam_02020C20
    movs	r0, #2
.L_skip_87:
    strb	r0, [r1, #11]
    bl	.L_F_08067586
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08067DAC:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_F_08067E18
    ldr	r2, =EffectContext
    movs	r4, #241
    lsl	r4, r4, #3
    add	r3, r2, r4
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r4, [r3, #0]
    and	r0, r4
    strb	r0, [r3, #0]
    ldr	r0, =EffectContext_unk_545
    add	r3, r2, r0
    movs	r0, #0
    strb	r0, [r3, #0]
    ldr	r4, =EffectContext_unk_544_0
    add	r3, r2, r4
    add	r0, r1, #0
    ldrb	r4, [r3, #0]
    and	r0, r4
    strb	r0, [r3, #0]
    ldr	r3, =0x000007CC
    add	r0, r2, r3
    ldrb	r4, [r0, #0]
    and	r1, r4
    strb	r1, [r0, #0]
    ldr	r0, =EffectContext_unk_7BC_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_unk_7BC_10_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r4, =0x00005634
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =0x00005636
    add	r2, r2, r0
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
.L_F_08067E18:
    movs	r0, #1
.L_F_08067E1A:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
