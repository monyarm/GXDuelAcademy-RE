.file "_F_0801AE7C.S"
.thumb
F_0801AE7C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r6, r0, #0
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    movs	r5, #0
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =card_number_to_id
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r3, r9
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldr	r1, =CARD_GRAVEKEEPER_S_VASSAL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_3
    movs	r0, #87
    cmp	r6, #1
    beq	.L_skip_4
    ldr	r0, =0x00008057
.L_skip_4:
    mov	r1, r9
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r6, #0
    mov	r1, r8
    bl	F_0801ABF0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r6, #0
    beq	.L_skip_5
    add	r0, r6, #0
    mul	r0, r3
    add	r4, r0, r4
    ldr	r1, [r4, #0]
    lsr	r0, r1, #1
    cmp	r8, r0
    bls	.L_skip_6
    movs	r5, #12
.L_skip_6:
    mov	r0, r8
    sub	r1, r1, r0
    ldr	r0, =0x00000BB7
    cmp	r1, r0
    bhi	.L_skip_7
    movs	r5, #12
.L_skip_7:
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bhi	.L_skip_8
    movs	r0, #12
    bl	F_080086EC
    movs	r5, #12
.L_skip_8:
    ldr	r0, [r4, #0]
    cmp	r0, r8
    bhi	.L_skip_9
    movs	r5, #13
    movs	r0, #13
    bl	F_080086EC
.L_skip_9:
    cmp	r5, #13
    bne	.L_skip_5
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    movs	r1, #13
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_5:
    movs	r0, #42
    cmp	r6, #0
    beq	.L_skip_10
    ldr	r0, =0x0000802A
.L_skip_10:
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    lsr	r2, r2, #16
    bl	DrawDialogueNumber
    cmp	r6, #0
    beq	.L_skip_11
    cmp	r5, #12
    bne	.L_skip_11
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    movs	r1, #12
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_11:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_12
    ldr	r1, =SysState_unk_20A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    cmp	r6, #0
    beq	.L_skip_12
    ldr	r0, =str_hmm_nice_attack
    bl	ExamDialogueShow
.L_skip_12:
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r6, #0
    mul	r2, r0
    add	r1, r3, #0
    add	r1, #12
    add	r1, r2, r1
    ldr	r0, [r1, #0]
    add	r0, r8
    str	r0, [r1, #0]
    add	r1, r3, #0
    add	r1, #8
    add	r1, r2, r1
    ldr	r0, [r1, #0]
    add	r0, r8
    str	r0, [r1, #0]
    add	r2, r2, r3
    ldr	r0, [r2, #0]
    cmp	r0, r8
    bhi	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    ldr	r0, =0x0000130C
    movs	r2, #1
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r3, =0x00000421
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_14
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_14
    movs	r2, #87
    cmp	r6, #1
    beq	.L_skip_15
    ldr	r2, =0x00008057
.L_skip_15:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r6, #0
    movs	r1, #1
    add	r2, r4, #0
    bl	F_08026ADC
.L_skip_14:
    ldr	r0, =0x0000171E
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r2, sp, #12
    str	r2, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_16
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_16
    movs	r2, #87
    cmp	r6, #0
    beq	.L_skip_17
    ldr	r2, =0x00008057
.L_skip_17:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    bl	CleanupCardActions
    mov	r0, r9
    movs	r1, #4
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
.L_skip_16:
    movs	r0, #185
    lsl	r0, r0, #5
    movs	r2, #1
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r3, =0x00000421
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_18
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_18
    movs	r2, #87
    cmp	r6, #1
    beq	.L_skip_19
    ldr	r2, =0x00008057
.L_skip_19:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	F_0801AB64
.L_skip_18:
    ldr	r7, =0x000014ED
    mov	r0, r9
    add	r1, r7, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_20
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    mov	sl, r2
.L_loop:
    movs	r0, #1
    sub	r0, r0, r6
    movs	r1, #5
    add	r2, r5, #0
    bl	F_0800E6A0
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_21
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
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    bne	.L_skip_21
    movs	r0, #87
    cmp	r6, #1
    beq	.L_skip_22
    ldr	r0, =0x00008057
.L_skip_22:
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    movs	r2, #1
    bl	DrawDialogueNumber
    b	.L_skip_23
    .ltorg
.L_skip_21:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_skip_23:
    cmp	r4, #0
    beq	.L_skip_20
    movs	r5, #1
.L_loop_2:
    sub	r0, r5, r6
    mov	r1, r8
    bl	F_0801AD6C
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_20:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    mov	r2, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #11
    bne	.L_skip_24
    ldr	r0, =0x0000187B
    movs	r2, #1
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r3, sp, #12
    str	r3, [sp, #8]
    movs	r1, #255
    movs	r3, #32
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_24
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_24
    movs	r2, #87
    cmp	r6, #0
    beq	.L_skip_25
    ldr	r2, =0x00008057
.L_skip_25:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #2
    add	r0, r6, #0
    bl	F_0801ABF0
.L_skip_24:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r2, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_BLOOD_SUCKER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    movs	r0, #87
    cmp	r6, #0
    beq	.L_skip_26
    ldr	r0, =0x00008057
.L_skip_26:
    mov	r1, r9
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r6, #0
    movs	r1, #1
    movs	r2, #1
    bl	F_0801AB64
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
