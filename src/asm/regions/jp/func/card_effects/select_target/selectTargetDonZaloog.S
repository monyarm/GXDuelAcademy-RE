.file "selectTargetDonZaloog.S"
.thumb
.balign 4
SelectTargetDonZaloog:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    ldr	r0, .L_data_1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #13
    bls	.L_loc_2
    b	.L_loc_29
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word EffectContext
.L_data_2:
    .word .L_data_3
.L_data_3:
    .word .L_loc_3
    .word .L_loc_11
    .word .L_loc_14
    .word .L_loc_18
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_24
    .word .L_loc_27
    .word .L_loc_28
.L_loc_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    strb	r0, [r6, #8]
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_4
    b	.L_loc_29
.L_loc_4:
    movs	r5, #0
    movs	r4, #0
.L_loc_5:
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_08034E9C
    cmp	r0, #0
    beq	.L_loc_6
    movs	r0, #1
    lsl	r0, r4
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_loc_6:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loc_5
    cmp	r5, #1
    beq	.L_loc_8
    cmp	r5, #1
    bgt	.L_loc_7
    b	.L_loc_29
.L_loc_7:
    cmp	r5, #2
    beq	.L_loc_9
    cmp	r5, #3
    beq	.L_loc_10
    b	.L_loc_29
.L_loc_8:
    ldr	r0, .L_data_4
    ldr	r4, .L_data_5
    add	r1, r0, r4
    ldr	r3, .L_data_6
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, .L_data_7
    movs	r4, #248
    lsl	r4, r4, #3
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_8
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_loc_22
.L_data_4:
    .word str_select_effect_to_activate
.L_data_5:
    .word 0x00000A2A
.L_data_6:
    .word 0x00000AF6
.L_data_7:
    .word EffectContext
.L_data_8:
    .word 0xFFFC03FF
.L_loc_9:
    ldr	r0, .L_data_9
    ldr	r2, .L_data_10
    add	r1, r0, r2
    ldr	r3, .L_data_11
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, .L_data_12
    movs	r4, #248
    lsl	r4, r4, #3
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_13
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    b	.L_loc_22
.L_data_9:
    .word str_select_effect_to_activate
.L_data_10:
    .word 0x00000A56
.L_data_11:
    .word 0x00000AF6
.L_data_12:
    .word EffectContext
.L_data_13:
    .word 0xFFFC03FF
.L_loc_10:
    ldr	r0, .L_data_14
    ldr	r2, .L_data_15
    add	r1, r0, r2
    ldr	r3, .L_data_16
    add	r2, r0, r3
    ldr	r4, .L_data_17
    add	r3, r0, r4
    bl	AskMultiple
    ldr	r2, .L_data_18
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_19
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    b	.L_loc_22
    .hword 0x0000
.L_data_14:
    .word str_select_effect_to_activate
.L_data_15:
    .word 0x00000A2A
.L_data_16:
    .word 0x00000A56
.L_data_17:
    .word 0x00000AF6
.L_data_18:
    .word EffectContext
.L_data_19:
    .word 0xFFFC03FF
.L_loc_11:
    ldr	r0, .L_data_20
    ldr	r1, .L_data_21
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_12
    cmp	r0, #1
    beq	.L_loc_13
    b	.L_loc_20
    .hword 0x0000
.L_data_20:
    .word PromptState
.L_data_21:
    .word PromptState_answer
.L_loc_12:
    add	r0, r6, #0
    movs	r1, #0
    b	.L_loc_19
.L_loc_13:
    add	r0, r6, #0
    movs	r1, #2
    bl	F_08051650
    b	.L_loc_20
.L_loc_14:
    ldr	r0, .L_data_22
    ldr	r4, .L_data_23
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_15
    cmp	r0, #1
    beq	.L_loc_16
    b	.L_loc_17
    .hword 0x0000
.L_data_22:
    .word PromptState
.L_data_23:
    .word PromptState_answer
.L_loc_15:
    add	r0, r6, #0
    movs	r1, #1
    bl	F_08051650
    b	.L_loc_17
.L_loc_16:
    add	r0, r6, #0
    movs	r1, #2
    bl	F_08051650
.L_loc_17:
    ldr	r2, .L_data_24
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_loc_21
.L_data_24:
    .word EffectContext
.L_loc_18:
    ldr	r0, .L_data_25
    ldr	r1, .L_data_26
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r6, #0
.L_loc_19:
    bl	F_08051650
.L_loc_20:
    ldr	r2, .L_data_27
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r2, r3
.L_loc_21:
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_28
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #5
.L_loc_22:
    orr	r0, r1
    str	r0, [r2, #0]
.L_loc_23:
    movs	r0, #0
    b	.L_loc_30
.L_data_25:
    .word PromptState
.L_data_26:
    .word PromptState_answer
.L_data_27:
    .word EffectContext
.L_data_28:
    .word 0xFFFC03FF
.L_loc_24:
    ldr	r0, .L_data_29
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_23
    ldr	r0, .L_data_30
    ldr	r4, .L_data_31
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loc_26
.L_loc_25:
    movs	r0, #1
    bl	PlaySfx
    b	.L_loc_29
.L_data_29:
    .word 0x000E000E
.L_data_30:
    .word Duelist
.L_data_31:
    .word 0x00005668
.L_loc_26:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_23
.L_loc_27:
    ldr	r0, .L_data_32
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_23
    ldr	r0, .L_data_33
    ldr	r1, .L_data_34
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_loc_25
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_23
.L_data_32:
    .word 0x00FE00FE
.L_data_33:
    .word Duelist
.L_data_34:
    .word 0x00005668
.L_loc_28:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_23
    ldr	r0, .L_data_35
    ldr	r2, .L_data_36
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_loc_25
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_23
    .hword 0x0000
.L_data_35:
    .word Duelist
.L_data_36:
    .word 0x00005668
.L_loc_29:
    movs	r0, #1
.L_loc_30:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
