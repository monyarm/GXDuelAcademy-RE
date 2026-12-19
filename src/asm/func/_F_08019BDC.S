.file "_F_08019BDC.S"
.thumb
F_08019BDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    mov	sl, r0
    add	r7, r1, #0
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    cmp	r2, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r7, #0
    bl	F_08019884
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r7, #0
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_ORD_5935
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r2, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r2, r0
    bgt	.L_skip_5
    sub	r0, #64
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r2, r0
    beq	.L_skip_3
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_OJAMA_KING
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_8
    sub	r0, #106
    cmp	r2, r0
    beq	.L_skip_9
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_RED_GADGET_STRONGHOLD
    cmp	r2, r0
    beq	.L_skip_10
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r0, r7, #0
    bl	F_080197A8
    b	.L_skip_7
.L_skip_3:
    movs	r2, #1
    neg	r2, r2
    movs	r5, #5
    ldr	r3, =PlayerDuelData
    mov	r8, r3
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    movs	r1, #11
    mul	r0, r1
    add	r0, r8
    ldr	r4, =0x00005615
    add	r1, r0, r4
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, r7
    bne	.L_skip_11
    sub	r2, r5, #5
.L_skip_11:
    add	r1, #1
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    bne	.L_skip_12
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r1, #128
    add	r0, r7, #0
    and	r0, r1
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r1, #128
    and	r1, r7
    lsr	r1, r1, #7
    lsl	r1, r1, #15
    movs	r0, #63
    and	r2, r0
    lsl	r0, r2, #4
    movs	r2, #160
    lsl	r2, r2, #5
    orr	r0, r2
    orr	r1, r0
    add	r0, r7, #0
    bl	F_080188AC
    b	.L_skip_7
.L_skip_10:
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
.L_skip_13:
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    add	r0, r7, #0
    bl	SendCardToGraveyard
    b	.L_skip_7
.L_skip_9:
    movs	r0, #1
    mov	r9, r0
    movs	r5, #0
.L_loop_3:
    movs	r1, #0
    mov	r8, r1
    add	r2, r5, #1
    str	r2, [sp, #12]
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_14
    ldr	r4, =PlayerDuelData
    ldr	r6, =card_number_to_id
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r4, r2
    add	r3, r1, r0
.L_loop_2:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_15
    cmp	r2, r7
    beq	.L_skip_15
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_15
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldr	r1, =CARD_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_15
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_15
    movs	r2, #0
    mov	r9, r2
.L_skip_15:
    add	r3, #1
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    cmp	r1, #4
    bgt	.L_skip_14
    mov	r2, r9
    cmp	r2, #0
    bne	.L_loop_2
.L_skip_14:
    ldr	r5, [sp, #12]
    cmp	r5, #1
    bgt	.L_skip_16
    mov	r3, r9
    cmp	r3, #0
    bne	.L_loop_3
.L_skip_16:
    mov	r4, r9
    cmp	r4, #0
    beq	.L_skip_7
    movs	r5, #0
.L_loop_5:
    movs	r0, #0
    mov	r8, r0
    add	r1, r5, #1
    str	r1, [sp, #12]
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_17
    ldr	r3, =PlayerDuelData
    mov	sl, r3
.L_loop_4:
    movs	r0, #11
    mul	r0, r5
    add	r0, r8
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_18
    movs	r0, #127
    mov	ip, r0
    add	r1, r4, #0
    and	r1, r0
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_18
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r3, #128
    lsr	r1, r4, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r0, r0, r1
    mov	r1, sl
    add	r2, r0, r1
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_GIANT_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_18
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_18
    add	r0, r7, #0
    mov	r2, ip
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r1, r3, #8
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    add	r0, r4, #0
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_18:
    movs	r3, #1
    add	r8, r3
    mov	r4, r8
    cmp	r4, #4
    bgt	.L_skip_17
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loop_4
.L_skip_17:
    ldr	r5, [sp, #12]
    cmp	r5, #1
    ble	.L_loop_5
.L_skip_7:
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r4, r0, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip_19
    movs	r0, #59
    cmp	r4, #0
    beq	.L_skip_20
    ldr	r0, =0x0000803B
.L_skip_20:
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    movs	r2, #19
    bl	DrawDialogueNumber
.L_skip_19:
    add	r0, r7, #0
    bl	F_08018794
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r4, r0, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    movs	r0, #59
    cmp	r4, #0
    beq	.L_skip_23
    ldr	r0, =0x0000803B
.L_skip_23:
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    movs	r2, #19
    bl	DrawDialogueNumber
    b	.L_skip_22
    .ltorg
.L_skip_2:
    cmp	r3, #0
    beq	.L_skip_24
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r7, #0
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r0, =0x0000148E
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r2, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r4, [r1, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_EXODIA_NECROSS
    mov	r8, r3
    cmp	r4, r0
    beq	.L_skip_26
    cmp	r4, r0
    bgt	.L_skip_27
    ldr	r0, =0x00001503
    cmp	r4, r0
    beq	.L_skip_28
    cmp	r4, r0
    bgt	.L_skip_29
    sub	r0, #6
    b	.L_skip_30
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001526
    b	.L_skip_30
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_OJAMA_KING
    cmp	r4, r0
    beq	.L_skip_28
    cmp	r4, r0
    bgt	.L_skip_31
    ldr	r0, =0x00001694
.L_skip_30:
    cmp	r4, r0
    beq	.L_skip_28
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r0, =CARD_GIANT_KOZAKY
    cmp	r4, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r0, #127
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r7, #0
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r8
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
.L_skip_25:
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    movs	r2, #255
    and	r2, r7
    movs	r1, #179
    lsl	r1, r1, #21
    orr	r1, r2
    orr	r0, r1
    movs	r1, #0
    bl	F_080314B4
    movs	r0, #1
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r4, #0
    mov	r9, r4
    mov	ip, r8
    movs	r2, #127
    movs	r6, #128
    b	.L_skip_35
.L_loop_6:
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r0, r9
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, r7
    beq	.L_skip_36
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r3, r6
    asr	r0, r3, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r2, =0xFFFFF049
    add	r0, r0, r2
    cmp	r0, #4
    bhi	.L_skip_36
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r0, #1
    b	.L_skip_37
.L_case_2:
    movs	r0, #2
    b	.L_skip_37
.L_case_3:
    movs	r0, #4
    b	.L_skip_37
.L_case_4:
    movs	r0, #8
    b	.L_skip_37
.L_case_5:
    movs	r0, #16
.L_skip_37:
    orr	r4, r0
.L_skip_36:
    movs	r3, #1
    add	r9, r3
    mov	ip, r8
    movs	r2, #127
    add	r0, r7, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r7, #0
    and	r0, r6
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r8
.L_skip_35:
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r0, r8
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r9, r0
    blt	.L_loop_6
    cmp	r4, #31
    bne	.L_skip_38
    b	.L_skip_22
.L_skip_38:
    movs	r0, #127
    mov	r4, sl
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r1, #128
    and	r4, r1
    asr	r3, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r2, r2, r0
    add	r2, r8
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    ldr	r2, =0x00004001
    add	r0, r2, #0
    orr	r1, r0
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    add	r0, r7, #0
    bl	SendCardToGraveyard
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    movs	r3, #1
    mov	sl, r3
    movs	r4, #0
    mov	r8, r4
.L_loop_8:
    movs	r0, #0
    mov	r9, r0
    mov	r1, r8
    add	r1, #1
    str	r1, [sp, #8]
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_39
    ldr	r4, =PlayerDuelData
    ldr	r5, =card_number_to_id
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r0, r4, r3
    add	r3, r1, r0
.L_loop_7:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_40
    cmp	r2, r7
    beq	.L_skip_40
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_40
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_40
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_40
    movs	r2, #0
    mov	sl, r2
.L_skip_40:
    add	r3, #1
    movs	r0, #1
    add	r9, r0
    mov	r1, r9
    cmp	r1, #4
    bgt	.L_skip_39
    mov	r2, sl
    cmp	r2, #0
    bne	.L_loop_7
.L_skip_39:
    ldr	r3, [sp, #8]
    mov	r8, r3
    cmp	r3, #1
    bgt	.L_skip_41
    mov	r4, sl
    cmp	r4, #0
    bne	.L_loop_8
.L_skip_41:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_22
    movs	r1, #0
    mov	r8, r1
.L_loop_10:
    movs	r2, #0
    mov	r9, r2
    mov	r3, r8
    add	r3, #1
    str	r3, [sp, #8]
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_42
.L_loop_9:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r2, =PlayerDuelData
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_43
    movs	r6, #127
    add	r1, r4, #0
    and	r1, r6
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_43
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r3, #128
    lsr	r1, r4, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, r0, r1
    add	r2, r0, r2
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_GIANT_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_43
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_43
    add	r0, r7, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    mul	r0, r5
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r1, r3, #8
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    add	r0, r4, #0
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_43:
    movs	r3, #1
    add	r9, r3
    mov	r4, r9
    cmp	r4, #4
    bgt	.L_skip_42
    mov	r0, sl
    cmp	r0, #0
    bne	.L_loop_9
.L_skip_42:
    ldr	r1, [sp, #8]
    mov	r8, r1
    cmp	r1, #1
    ble	.L_loop_10
.L_skip_22:
    movs	r0, #0
.L_skip_34:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
