.file "_F_080188AC.S"
.thumb
F_080188AC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    movs	r2, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r9, r0
    movs	r4, #127
    add	r0, r5, #0
    and	r0, r4
    str	r0, [sp, #16]
    ldr	r3, =PlayerDuelData
    lsl	r0, r0, #2
    ldr	r1, [sp, #16]
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r6, r9
    mul	r6, r1
    add	r1, r6, #0
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r3, [r0, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #17
    str	r1, [sp, #20]
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r3, r1, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    str	r2, [sp, #24]
    add	r1, r3, #0
    add	r6, r4, #0
    and	r6, r1
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    str	r0, [sp, #28]
    movs	r0, #128
    lsl	r0, r0, #8
    mov	r1, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #31
    str	r0, [sp, #32]
    movs	r0, #248
    lsl	r0, r0, #7
    and	r0, r1
    lsr	r0, r0, #10
    mov	r8, r0
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #19
    ldr	r0, [sp, #16]
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip
    movs	r0, #56
    add	r1, r5, #0
    mov	r2, sl
    bl	DrawDialogueNumber
    bl	.L_case
    .ltorg
.L_skip:
    mov	r2, r8
    cmp	r2, #12
    beq	.L_skip_2
    cmp	r2, #15
    bne	.L_skip_3
.L_skip_2:
    ldr	r0, [sp, #20]
    bl	F_080DD52C
    cmp	r0, #0
    beq	.L_skip_3
    movs	r3, #11
    mov	r8, r3
    ldr	r0, [sp, #32]
    lsl	r0, r0, #15
    mov	sl, r0
    movs	r0, #176
    lsl	r0, r0, #6
    mov	r1, sl
    orr	r1, r0
    mov	sl, r1
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r2, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =CARD_OJAMA_KING
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r3, #0
    str	r3, [sp, #36]
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_8
    cmp	r6, #0
    bne	.L_skip_8
    mov	r1, r8
    neg	r0, r1
    orr	r0, r1
    lsr	r0, r0, #31
    str	r0, [sp, #36]
.L_skip_8:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_9
    cmp	r6, #0
    bne	.L_skip_9
    mov	r3, r8
    cmp	r3, #0
    bne	.L_skip_9
    cmp	r7, #0
    bne	.L_skip_9
    movs	r0, #1
    str	r0, [sp, #36]
.L_skip_9:
    ldr	r1, [sp, #36]
    cmp	r1, #0
    bne	.L_skip_10
    b	.L_skip_7
.L_skip_10:
    add	r0, r5, #0
    movs	r2, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r7, r0, #0
    mul	r7, r1
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    add	r0, r1, r7
    ldr	r3, =PlayerDuelData
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_11
.L_loop:
    lsl	r0, r4, #1
    add	r0, r0, r1
    add	r0, r0, r7
    ldr	r1, =PlayerDuelData
    add	r1, #64
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r1, #3
    bne	.L_skip_12
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #128
    and	r1, r0
    movs	r0, #35
    cmp	r1, #0
    beq	.L_skip_13
    ldr	r0, =0x00008023
.L_skip_13:
    add	r1, r3, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_12:
    add	r4, #1
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    add	r0, r1, r7
    ldr	r3, =PlayerDuelData
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip_11:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #78
    cmp	r3, #0
    beq	.L_skip_14
    ldr	r0, =0x0000804E
.L_skip_14:
    add	r1, r5, #0
    bl	F_08022084
    b	.L_skip_7
    .ltorg
.L_skip_5:
    movs	r2, #0
    str	r2, [sp, #36]
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_15
    cmp	r6, #5
    bne	.L_skip_15
    mov	r1, r8
    eor	r1, r6
    neg	r0, r1
    orr	r0, r1
    lsr	r0, r0, #31
    str	r0, [sp, #36]
.L_skip_15:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_16
    cmp	r6, #5
    bne	.L_skip_16
    mov	r0, r8
    cmp	r0, #5
    bne	.L_skip_16
    cmp	r7, #0
    bne	.L_skip_16
    movs	r1, #1
    str	r1, [sp, #36]
.L_skip_16:
    ldr	r2, [sp, #36]
    cmp	r2, #0
    beq	.L_skip_7
    add	r0, r5, #0
    movs	r3, #128
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r7, r0, #0
    mul	r7, r1
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    add	r0, r1, r7
    ldr	r3, =PlayerDuelData
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_17
.L_loop_2:
    lsl	r0, r4, #1
    add	r0, r0, r1
    add	r0, r0, r7
    ldr	r1, =PlayerDuelData
    add	r1, #64
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r1, #3
    bne	.L_skip_18
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #128
    and	r1, r0
    movs	r0, #35
    cmp	r1, #0
    beq	.L_skip_19
    ldr	r0, =0x00008023
.L_skip_19:
    add	r1, r3, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_18:
    add	r4, #1
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    add	r0, r1, r7
    ldr	r3, =PlayerDuelData
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_17:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #78
    cmp	r3, #0
    beq	.L_skip_20
    ldr	r0, =0x0000804E
.L_skip_20:
    add	r1, r5, #0
    bl	F_08022084
.L_skip_7:
    movs	r0, #56
    add	r1, r5, #0
    mov	r2, sl
    bl	DrawDialogueNumber
    movs	r1, #0
    str	r1, [sp, #36]
    cmp	r6, #5
    beq	.L_skip_21
    cmp	r6, #5
    bgt	.L_skip_22
    cmp	r6, #0
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    b	.L_skip_25
    .ltorg
.L_skip_22:
    cmp	r6, #10
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    b	.L_skip_25
.L_skip_21:
    ldr	r0, =card_stats
    ldr	r2, [sp, #20]
    lsl	r1, r2, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_28
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #3
    bne	.L_skip_28
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    ldr	r0, =0x00001666
    add	r1, #7
    str	r1, [sp, #0]
    ldr	r3, [sp, #36]
    str	r3, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_28
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_28
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    mov	r0, r9
    bl	F_0801AAA4
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #3
    mov	r0, r9
    bl	F_0801ABF0
.L_skip_28:
    ldr	r2, =card_number_to_id
    mov	sl, r2
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_CATHEDRAL_OF_NOBLES
    cmp	r4, r0
    beq	.L_skip_29
    ldr	r0, =CARD_MOKEY_MOKEY_KING
    cmp	r4, r0
    beq	.L_skip_30
    b	.L_skip_25
    .ltorg
.L_skip_29:
    movs	r1, #1
    add	r2, r1, #0
    ldr	r3, [sp, #24]
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #131
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_31
    b	.L_skip_25
.L_skip_31:
    movs	r4, #0
    ldr	r7, =PlayerDuelData
    movs	r0, #11
    ldr	r2, [sp, #24]
    add	r1, r2, #0
    mul	r1, r0
    mov	sl, r1
.L_loop_3:
    mov	r3, sl
    add	r0, r4, r3
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_32
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_32
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r7
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_32
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_MYSTICAL_BEAST_SERKET
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_32
    add	r2, r3, #0
    add	r0, r2, #0
    ldr	r1, =0x00004001
    bl	SendCardToGraveyard
.L_skip_32:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_3
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    mov	r2, r8
    cmp	r2, #5
    bne	.L_skip_33
    b	.L_skip_25
.L_skip_33:
    cmp	r2, #5
    bgt	.L_skip_34
    cmp	r2, #0
    bne	.L_skip_35
    b	.L_skip_25
.L_skip_35:
    b	.L_skip_36
.L_skip_34:
    mov	r3, r8
    cmp	r3, #10
    bne	.L_skip_36
    b	.L_skip_25
.L_skip_36:
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    ldr	r1, =PlayerDuelData
    add	r2, r2, r1
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    cmp	r0, #0
    beq	.L_skip_25
    movs	r2, #1
    str	r2, [sp, #36]
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r3, [sp, #28]
    cmp	r3, #0
    beq	.L_skip_25
    bl	F_080111B8
    cmp	r5, r0
    bne	.L_skip_25
    movs	r0, #34
    movs	r1, #255
    bl	F_08022084
    b	.L_skip_25
.L_skip_24:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_MOKEY_MOKEY_KING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_25
    mov	r0, r8
    cmp	r0, #5
    beq	.L_skip_25
    cmp	r0, #5
    bgt	.L_skip_37
    cmp	r0, #0
    beq	.L_skip_25
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    mov	r1, r8
    cmp	r1, #10
    beq	.L_skip_25
.L_skip_38:
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    ldr	r3, =PlayerDuelData
    add	r2, r2, r3
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    cmp	r0, #0
    beq	.L_skip_25
    movs	r0, #1
    str	r0, [sp, #36]
.L_skip_25:
    mov	r1, r8
    cmp	r1, #15
    bls	.L_skip_39
    b	.L_case
.L_skip_39:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case_3
.L_case_3:
    cmp	r6, #0
    beq	.L_skip_40
    b	.L_case
.L_skip_40:
    ldr	r2, [sp, #32]
    cmp	r2, r9
    beq	.L_skip_41
    b	.L_case
.L_skip_41:
    movs	r7, #0
.L_loop_6:
    cmp	r7, #0
    beq	.L_skip_42
    ldr	r4, [sp, #32]
    b	.L_skip_43
.L_loop_4:
    add	r0, r4, #0
    add	r1, r3, #0
    bl	F_0801AA84
    b	.L_skip_44
.L_skip_42:
    movs	r0, #1
    ldr	r3, [sp, #32]
    sub	r4, r0, r3
.L_skip_43:
    add	r0, r4, #0
    ldr	r1, =0x0000142C
    movs	r2, #255
    bl	F_08010C78
    add	r5, r0, #0
    add	r6, r7, #1
    mov	r9, r6
    cmp	r5, #0
    ble	.L_skip_45
    movs	r6, #0
    lsl	r0, r5, #5
    mov	r8, r0
    ldr	r1, =0x0000142C
    mov	sl, r1
.L_loop_5:
    add	r0, r4, #0
    movs	r1, #5
    add	r2, r7, #0
    bl	F_0800E6A0
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_46
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    beq	.L_loop_4
.L_skip_46:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_5
.L_skip_44:
    mov	r2, r8
    sub	r1, r2, r5
    lsl	r1, r1, #2
    add	r1, r1, r5
    lsl	r1, r1, #2
    add	r0, r4, #0
    bl	F_0801AD6C
.L_skip_45:
    mov	r7, r9
    cmp	r7, #1
    ble	.L_loop_6
    b	.L_case
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =card_number_to_id
    ldr	r3, [sp, #20]
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PINCH_HOPPER
    cmp	r1, r0
    bne	.L_skip_47
    b	.L_skip_48
.L_skip_47:
    cmp	r1, r0
    bgt	.L_skip_49
    movs	r0, #135
    lsl	r0, r0, #5
    cmp	r1, r0
    bgt	.L_skip_50
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_51
    b	.L_skip_52
.L_skip_51:
    sub	r0, #9
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_52
.L_skip_53:
    cmp	r1, r0
    bgt	.L_skip_54
    ldr	r0, =CARD_SANGAN
    cmp	r1, r0
    beq	.L_skip_55
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_54:
    ldr	r0, =CARD_BLACK_PENDANT
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_58
.L_skip_57:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_50:
    ldr	r0, =CARD_COCKROACH_KNIGHT
    cmp	r1, r0
    bne	.L_skip_59
    b	.L_skip_60
.L_skip_59:
    cmp	r1, r0
    bgt	.L_skip_61
    sub	r0, #158
    cmp	r1, r0
    beq	.L_skip_52
    add	r0, #141
    cmp	r1, r0
    bne	.L_skip_62
    b	.L_skip_63
.L_skip_62:
    b	.L_skip_56
    .ltorg
.L_skip_61:
    ldr	r0, =CARD_WITCH_OF_THE_BLACK_FOREST
    cmp	r1, r0
    beq	.L_skip_55
    add	r0, #190
    cmp	r1, r0
    bne	.L_skip_64
    b	.L_skip_65
.L_skip_64:
    b	.L_skip_56
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_BURNING_ALGAE
    cmp	r1, r0
    bne	.L_skip_66
    b	.L_skip_65
.L_skip_66:
    cmp	r1, r0
    bgt	.L_skip_67
    ldr	r0, =CARD_DARK_MAGICIAN_S_TOME_OF_BLACK_MAGIC
    cmp	r1, r0
    bne	.L_skip_68
    b	.L_skip_69
.L_skip_68:
    cmp	r1, r0
    bgt	.L_skip_70
    ldr	r0, =CARD_SWORD_OF_DEEP_SEATED
    cmp	r1, r0
    bne	.L_skip_71
    b	.L_skip_60
.L_skip_71:
    add	r0, #50
    cmp	r1, r0
    bne	.L_skip_72
    b	.L_skip_73
.L_skip_72:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_70:
    ldr	r0, =CARD_OUTSTANDING_DOG_MARRON
    cmp	r1, r0
    bne	.L_skip_74
    b	.L_skip_60
.L_skip_74:
    add	r0, #69
    cmp	r1, r0
    bne	.L_skip_75
    b	.L_skip_76
.L_skip_75:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_67:
    ldr	r0, =CARD_PETEN_THE_DARK_CLOWN
    cmp	r1, r0
    bne	.L_skip_77
    b	.L_skip_78
.L_skip_77:
    cmp	r1, r0
    bgt	.L_skip_79
    sub	r0, #43
    cmp	r1, r0
    bne	.L_skip_80
    b	.L_skip_81
.L_skip_80:
    add	r0, #11
    cmp	r1, r0
    bne	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    ldr	r0, =CARD_ROC_FROM_THE_VALLEY_OF_HAZE
    cmp	r1, r0
    bne	.L_skip_84
    b	.L_skip_81
.L_skip_84:
    add	r0, #242
    cmp	r1, r0
    bne	.L_skip_85
    b	.L_skip_86
.L_skip_85:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    cmp	r6, #5
    beq	.L_skip_87
    cmp	r6, #5
    bgt	.L_skip_88
    cmp	r6, #0
    beq	.L_skip_87
    b	.L_skip_56
.L_skip_88:
    cmp	r6, #17
    beq	.L_skip_87
    b	.L_skip_56
.L_skip_87:
    mov	r1, r9
    lsl	r0, r1, #31
    b	.L_skip_89
.L_skip_52:
    add	r0, r5, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_90
    b	.L_skip_56
.L_skip_90:
    cmp	r6, #5
    beq	.L_skip_91
    b	.L_skip_56
.L_skip_91:
    mov	r2, r9
    lsl	r0, r2, #31
.L_skip_89:
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    cmp	r0, #0
    bne	.L_skip_92
    b	.L_skip_56
.L_skip_92:
    b	.L_case
    .ltorg
.L_skip_58:
    cmp	r6, #5
    beq	.L_skip_93
    cmp	r6, #5
    bgt	.L_skip_94
    cmp	r6, #0
    beq	.L_skip_93
    b	.L_skip_56
.L_skip_94:
    cmp	r6, #17
    beq	.L_skip_93
    b	.L_skip_56
.L_skip_93:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #31
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_95
    b	.L_skip_56
.L_skip_95:
    ldr	r0, [sp, #24]
    add	r1, r5, #0
    bl	F_0801AA84
    movs	r0, #1
    ldr	r3, [sp, #24]
    sub	r0, r0, r3
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip_56
.L_skip_63:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #31
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_96
    b	.L_skip_56
.L_skip_96:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #14
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_97
    b	.L_skip_56
.L_skip_97:
    cmp	r6, #5
    beq	.L_skip_98
    cmp	r6, #5
    bgt	.L_skip_99
    cmp	r6, #0
    beq	.L_skip_98
    b	.L_skip_56
.L_skip_99:
    cmp	r6, #17
    beq	.L_skip_98
    b	.L_skip_56
.L_skip_98:
    mov	r6, r9
    lsl	r0, r6, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    b	.L_skip_100
    .ltorg
.L_skip_65:
    cmp	r6, #13
    bne	.L_skip_101
    b	.L_skip_56
.L_skip_101:
    mov	r1, r9
    lsl	r0, r1, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    b	.L_skip_100
    .ltorg
.L_skip_48:
    cmp	r6, #5
    beq	.L_skip_102
    cmp	r6, #5
    bgt	.L_skip_103
    cmp	r6, #0
    beq	.L_skip_102
    b	.L_skip_56
.L_skip_103:
    cmp	r6, #17
    beq	.L_skip_102
    b	.L_skip_56
.L_skip_102:
    ldr	r2, [sp, #24]
    ldr	r3, [sp, #32]
    cmp	r2, r3
    beq	.L_skip_104
    b	.L_skip_56
.L_skip_104:
    mov	r0, r9
    add	r1, r5, #0
    movs	r2, #14
    bl	F_08031174
    cmp	r0, #0
    bne	.L_skip_105
    b	.L_skip_56
.L_skip_105:
    mov	r6, r9
    lsl	r0, r6, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    b	.L_skip_100
    .ltorg
.L_skip_73:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #14
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_106
    b	.L_skip_56
.L_skip_106:
    cmp	r6, #13
    bne	.L_skip_107
    b	.L_skip_56
.L_skip_107:
    mov	r0, r9
    add	r1, r5, #0
    movs	r2, #14
    bl	F_08031174
    cmp	r0, #0
    bne	.L_skip_108
    b	.L_skip_56
.L_skip_108:
    mov	r1, r9
    lsl	r0, r1, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    b	.L_skip_100
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_69:
    cmp	r6, #5
    beq	.L_skip_109
    cmp	r6, #5
    bgt	.L_skip_110
    cmp	r6, #0
    beq	.L_skip_109
    b	.L_skip_56
.L_skip_110:
    cmp	r6, #17
    beq	.L_skip_109
    b	.L_skip_56
.L_skip_109:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #31
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_111
    b	.L_skip_56
.L_skip_111:
    ldr	r0, [sp, #24]
    add	r1, r5, #0
    bl	F_0801AA84
    movs	r1, #250
    lsl	r1, r1, #2
    b	.L_skip_112
.L_skip_76:
    cmp	r6, #5
    beq	.L_skip_113
    cmp	r6, #5
    bgt	.L_skip_114
    cmp	r6, #0
    beq	.L_skip_113
    b	.L_skip_56
.L_skip_114:
    cmp	r6, #17
    beq	.L_skip_113
    b	.L_skip_56
.L_skip_113:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #31
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_115
    b	.L_skip_56
.L_skip_115:
    ldr	r0, [sp, #24]
    add	r1, r5, #0
    bl	F_0801AA84
    movs	r0, #1
    ldr	r2, [sp, #24]
    sub	r0, r0, r2
    movs	r1, #175
    lsl	r1, r1, #2
    bl	F_0801ABF0
    b	.L_skip_56
.L_skip_83:
    cmp	r6, #5
    beq	.L_skip_116
    cmp	r6, #5
    bgt	.L_skip_117
    cmp	r6, #0
    beq	.L_skip_116
    b	.L_skip_56
.L_skip_117:
    cmp	r6, #17
    beq	.L_skip_116
    b	.L_skip_56
.L_skip_116:
    mov	r0, r9
    ldr	r1, [sp, #16]
    movs	r2, #31
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_118
    b	.L_skip_56
.L_skip_118:
    ldr	r0, [sp, #24]
    add	r1, r5, #0
    bl	F_0801AA84
    movs	r1, #175
    lsl	r1, r1, #2
.L_skip_112:
    ldr	r0, [sp, #24]
    bl	F_0801AD6C
    b	.L_skip_56
.L_skip_78:
    mov	r0, r9
    add	r1, r5, #0
    movs	r2, #14
    bl	F_08031174
    cmp	r0, #0
    bne	.L_skip_119
    b	.L_skip_56
.L_skip_119:
    mov	r3, r9
    lsl	r0, r3, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    b	.L_skip_100
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_86:
    cmp	r6, #0
    beq	.L_skip_120
    cmp	r6, #17
    bne	.L_skip_56
.L_skip_120:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_56
    mov	r6, r9
    lsl	r0, r6, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
.L_skip_100:
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    b	.L_case
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    cmp	r6, #14
    beq	.L_skip_56
    mov	r1, r9
    lsl	r0, r1, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_81:
    cmp	r6, #15
    bne	.L_skip_56
    mov	r2, r9
    lsl	r0, r2, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r1, r2, #24
    lsl	r1, r1, #8
    orr	r1, r5
    lsr	r2, r2, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_080314B4
    movs	r3, #1
    str	r3, [sp, #36]
.L_skip_56:
    ldr	r0, [sp, #36]
    cmp	r0, #0
    bne	.L_case
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_case
    cmp	r6, #5
    beq	.L_skip_121
    cmp	r6, #5
    bgt	.L_skip_122
    cmp	r6, #0
    beq	.L_skip_121
    b	.L_case
    .ltorg
.L_skip_122:
    cmp	r6, #17
    bne	.L_case
.L_skip_121:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    lsl	r2, r2, #8
    orr	r2, r5
    lsr	r0, r0, #24
    lsl	r0, r0, #8
    orr	r0, r5
    lsl	r0, r0, #16
    orr	r2, r0
    mov	r0, r9
    movs	r1, #14
    bl	F_08059478
.L_case:
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
