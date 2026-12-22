.file "effectToTopOfDeck.S"
.thumb
.balign 4
EffectToTopOfDeck:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_6
    movs	r7, #15
    ldrb	r2, [r5, #8]
    and	r7, r2
    cmp	r7, #1
    bne	.L_loc_6
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_loc_6
    bl	CleanupCardActions
    ldr	r4, .L_data_1
    ldr	r3, .L_data_2
    ldrh	r0, [r5, #0]
    lsl	r6, r0, #23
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
    ldr	r2, .L_data_3
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_4
    cmp	r1, r0
    beq	.L_loc_3
    cmp	r1, r0
    bgt	.L_loc_2
    sub	r0, #54
    cmp	r1, r0
    beq	.L_loc_3
    b	.L_loc_5
    .hword 0x0000
.L_data_1:
    .word card_number_to_id
.L_data_2:
    .word Duelist
.L_data_3:
    .word DUELIST_SIZE
.L_data_4:
    .word CARD_A_FEATHER_OF_THE_PHOENIX
.L_loc_2:
    ldr	r0, .L_data_5
    cmp	r1, r0
    beq	.L_loc_3
    add	r0, #163
    cmp	r1, r0
    beq	.L_loc_4
    b	.L_loc_5
    .hword 0x0000   @ pad
.L_data_5:
    .word CARD_PHOENIX_WING_WIND_BLAST
.L_loc_3:
    ldrb	r0, [r5, #9]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #16
    orr	r1, r2
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    b	.L_loc_5
.L_loc_4:
    ldrb	r0, [r5, #9]
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    and	r7, r1
    lsl	r1, r7, #15
    movs	r2, #32
    orr	r1, r2
    lsr	r2, r6, #24
    bl	SendCardToGraveyard
.L_loc_5:
    bl	ProcessCardActions
.L_loc_6:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
