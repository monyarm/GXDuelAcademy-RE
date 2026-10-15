.file "_F_08043234.S"
.thumb
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r4, r0, #0
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #148
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r5, #0
    ldr	r6, =PlayerDuelData
.L_loop:
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_5
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r1, r0
    beq	.L_skip_5
    add	r2, r0, #0
    add	r0, r1, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_6
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    ldr	r1, =str_will_you_offer_a_monster_on_your_field_t_2
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_loop_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_080184C0
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r2, =0x00000816
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loop_2
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    add	r3, r1, #0
    movs	r2, #3
    bl	F_08026B74
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =PromptState
    ldr	r2, =0x00000816
    add	r0, r0, r2
    strh	r1, [r0, #0]
    movs	r0, #126
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_8
    bl	CleanupCardActions
    movs	r4, #0
    add	r6, r5, #0
    add	r6, #9
.L_loop_3:
    add	r0, r6, r4
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #129
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000144B
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #10
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #3
    bl	F_0801ABF0
    b	.L_skip_8
.L_skip_10:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
.L_skip_8:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrh	r1, [r5, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001459
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #8
    cmp	r1, r0
    beq	.L_skip_16
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_12
    .ltorg
.L_skip_17:
    ldr	r0, =0x00001454
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =0x00001637
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #191
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =0x00001757
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    ldr	r0, =0x0000191D
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_30
    b	.L_skip_12
.L_skip_30:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_31
    b	.L_skip_12
.L_skip_31:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_32
    b	.L_skip_12
.L_skip_32:
    b	.L_skip_33
.L_skip_16:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_34
    b	.L_skip_12
.L_skip_34:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_35
    b	.L_skip_12
.L_skip_35:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_33
    b	.L_skip_12
.L_skip_33:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_36
    b	.L_skip_12
.L_skip_36:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_20:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_37
    b	.L_skip_12
.L_skip_37:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_38
    b	.L_skip_12
.L_skip_38:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_39
    b	.L_skip_12
.L_skip_39:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #200
    lsl	r1, r1, #2
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_14:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #8
    beq	.L_skip_40
    b	.L_skip_12
.L_skip_40:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    beq	.L_skip_41
    b	.L_skip_12
.L_skip_41:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #200
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_25:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_42
    b	.L_skip_12
.L_skip_42:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_43
    b	.L_skip_12
.L_skip_43:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_skip_12
.L_skip_44:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    b	.L_skip_45
.L_skip_22:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_46
    b	.L_skip_12
.L_skip_46:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_47
    b	.L_skip_12
.L_skip_47:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_48
    b	.L_skip_12
.L_skip_48:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #2
    b	.L_skip_45
.L_skip_27:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_49
    b	.L_skip_12
.L_skip_49:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_50
    b	.L_skip_12
.L_skip_50:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r3, #0
    movs	r2, #0
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #31
    ldr	r6, =0x00005610
    add	r6, r8
    movs	r5, #11
.L_loop_4:
    lsr	r0, r4, #31
    mul	r0, r5
    add	r0, r2, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_51
    add	r3, #1
.L_skip_51:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_4
    cmp	r3, #0
    ble	.L_skip_12
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r1, r3, #1
    add	r1, r1, r3
    lsl	r1, r1, #3
    add	r1, r1, r3
    lsl	r1, r1, #4
    bl	F_0801AD6C
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    bne	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r3, #0
    movs	r2, #0
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #31
    ldr	r7, =0x00005610
    add	r7, r8
    movs	r6, #1
    movs	r5, #11
.L_loop_5:
    lsr	r0, r4, #31
    sub	r0, r6, r0
    mul	r0, r5
    add	r0, r2, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_52
    add	r3, #1
.L_skip_52:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_5
    cmp	r3, #0
    ble	.L_skip_12
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
.L_skip_45:
    bl	F_0801ABF0
.L_skip_12:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
