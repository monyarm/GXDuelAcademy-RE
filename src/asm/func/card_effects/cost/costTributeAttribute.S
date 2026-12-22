.file "costTributeAttribute.S"
.thumb
CostTributeAttribute:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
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
    ldr	r0, =CARD_SPIRITUAL_WATER_ART_AOI
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_21
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_SPIRITUAL_FIRE_ART_KURENAI
    cmp	r1, r0
    beq	.L_skip_23
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_24
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r1, =str_select_5_s_7_monster_to_offer
.ifdef REGION_JP
    ldr	r0, =0x000037AA
.else
    ldr	r0, =0x000035E8
.endif
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r1, =str_select_5_s_7_monster_to_offer
.ifdef REGION_JP
    ldr	r0, =0x0000379A
.else
    ldr	r0, =0x000035DC
.endif
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r1, =str_select_5_s_7_monster_to_offer
.ifdef REGION_JP
    ldr	r0, =0x000037A2
.else
    ldr	r0, =0x000035E2
.endif
.L_skip_25:
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r1, =str_select_5_s_7_monster_to_offer
.ifdef REGION_JP
    ldr	r0, =0x000037B2
.else
    ldr	r0, =0x000035EE
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
.L_skip_22:
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    ldr	r4, =Duelist
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r6, [r0, #0]
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r6, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r3, =card_number_to_id
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SPIRITUAL_WATER_ART_AOI
    cmp	r1, r0
    beq	.L_skip_28
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_30
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    ldr	r0, =CARD_SPIRITUAL_FIRE_ART_KURENAI
    cmp	r1, r0
    beq	.L_skip_32
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_33
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    add	r0, r6, #0
    movs	r1, #5
    b	.L_skip_34
.L_skip_28:
    add	r0, r6, #0
    movs	r1, #3
    b	.L_skip_34
.L_skip_32:
    add	r0, r6, #0
    movs	r1, #4
.L_skip_34:
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_35
.L_skip_33:
    add	r0, r6, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_31
    movs	r7, #0
.L_skip_31:
    cmp	r7, #0
    beq	.L_skip_35
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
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
    ldr	r0, =CARD_SPIRITUAL_EARTH_ART_KUROGANE
    cmp	r1, r0
    beq	.L_skip_36
    add	r0, #2
    cmp	r1, r0
    beq	.L_skip_37
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_08051650
    b	.L_skip_38
.L_skip_37:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    add	r0, r6, #0
    bl	F_080122EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
.L_skip_38:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r1, =0x00008001
.L_skip_39:
    add	r4, r6, #0
    add	r0, r1, #0
    add	r1, r4, #0
    bl	QueueActionParam
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    movs	r0, #3
    bl	PlaySfx
.L_skip_26:
    movs	r0, #0
.L_skip_40:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
