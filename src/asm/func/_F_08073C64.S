.file "_F_08073C64.S"
.thumb
F_08073C64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =UnkRam_02019EF0
    ldrb	r1, [r0, #3]
    add	r4, r0, #0
    cmp	r1, #10
    bls	.L_skip
    b	.L_case_4
.L_skip:
    lsl	r0, r1, #2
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
    .word .L_case_4
    .word .L_case_5
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_6
.L_case:
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r3, =PlayerDuelData
    ldr	r1, =ai_group_flip_monsters
    str	r1, [sp, #8]
.L_loop_3:
    movs	r2, #0
    mov	r9, r2
.L_loop_2:
    add	r2, r3, #0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r1
    add	r0, r0, r3
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r4, #0
    mov	r8, r4
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r7, =card_number_to_id
    mov	sl, r7
    movs	r5, #0
    ldr	r6, [sp, #8]
.L_loop:
    movs	r0, #1
    mov	r4, r9
    and	r0, r4
    lsl	r4, r0, #7
    movs	r7, #128
    and	r4, r7
    movs	r0, #127
    mov	r7, r8
    and	r0, r7
    orr	r4, r0
    mov	r0, r9
    mul	r0, r1
    add	r0, r5, r0
    add	r1, r0, r2
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    ldrh	r7, [r6, #0]
    cmp	r0, r7
    bne	.L_skip_3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #128
    bne	.L_skip_3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_3
    add	r0, r4, #0
    str	r3, [sp, #4]
    bl	F_08015A90
    lsl	r0, r0, #16
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    add	r1, r4, #0
    bl	F_08031070
    ldr	r3, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    add	r5, #80
    movs	r0, #1
    add	r8, r0
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r1
    add	r0, r0, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r8, r0
    blt	.L_loop
.L_skip_2:
    movs	r1, #1
    add	r9, r1
    mov	r2, r9
    cmp	r2, #1
    ble	.L_loop_2
    ldr	r4, [sp, #8]
    add	r4, #2
    str	r4, [sp, #8]
    ldr	r7, [sp, #0]
    add	r7, #1
    str	r7, [sp, #0]
    cmp	r7, #2
    bls	.L_loop_3
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_5
    .ltorg
.L_case_2:
    movs	r0, #0
    mov	r9, r0
    ldr	r7, =PlayerDuelData
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r6, =ai_group_ignition_monsters
.L_loop_5:
    movs	r2, #0
    mov	r8, r2
    add	r4, r6, #0
.L_loop_4:
    ldr	r3, =UnkRam_0202786B - PlayerDuelData
    add	r0, r7, r3
    add	r0, r8
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_6
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r7
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    ldrh	r1, [r4, #0]
    cmp	r0, r1
    bne	.L_skip_6
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08031070
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r2, #1
    add	r8, r2
    mov	r3, r8
    cmp	r3, #4
    ble	.L_loop_4
    add	r6, #2
    add	r9, r2
    mov	r4, r9
    cmp	r4, #5
    bls	.L_loop_5
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r7, #0
    mov	r9, r7
    ldr	r3, =PlayerDuelData
.L_loop_6:
    movs	r0, #0
    mov	r8, r0
    add	r4, r3, #0
    ldr	r1, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r7, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r3, r7
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r8, r0
    blt	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r1, =0x0000532C
    add	r0, r4, r1
    add	r0, r8
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    bne	.L_skip_10
    b	.L_case_7
.L_skip_10:
    ldr	r3, =card_number_to_id
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r7, r1, r4
    ldrh	r2, [r7, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r3
    ldr	r2, =ai_group_ignition_monsters
    mov	r3, r9
    lsl	r0, r3, #1
    add	r0, r0, r2
    ldrh	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_case_7
.L_skip_11:
    movs	r0, #1
    add	r1, r6, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_12
    b	.L_case_7
.L_skip_12:
    add	r0, r7, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    ldrh	r4, [r7, #36]
    lsl	r2, r4, #17
    cmp	r0, #6
    bhi	.L_skip_13
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_9
.L_case_8:
    ldr	r2, =0x00FFFFFF
    movs	r0, #1
    add	r1, r6, #0
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r1, =UnkRam_02019EF0
    strb	r6, [r1, #4]
    movs	r0, #5
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    ldr	r0, =0x0000270F
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r6, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    movs	r1, #1
    movs	r3, #255
    bl	F_080767A8
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #255
    beq	.L_case_7
    lsl	r2, r5, #24
    lsr	r2, r2, #24
    movs	r7, #255
    lsl	r7, r7, #8
    add	r0, r7, #0
    orr	r2, r0
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    add	r1, r6, #0
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r1, =UnkRam_02019EF0
    strb	r6, [r1, #4]
    movs	r0, #5
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r4, =0x0000270F
    lsr	r2, r2, #17
    add	r0, r4, #0
    movs	r1, #1
    movs	r3, #255
    bl	F_080767A8
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldrh	r7, [r7, #36]
    lsl	r2, r7, #17
    lsr	r2, r2, #17
    add	r0, r4, #0
    movs	r1, #1
    add	r3, r5, #0
    bl	F_080767A8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, #255
    beq	.L_case_7
    cmp	r0, #255
    beq	.L_case_7
    b	.L_skip_14
.L_case_7:
    movs	r0, #1
    add	r8, r0
    ldr	r4, =PlayerDuelData
    ldr	r1, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r3, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r4, r3
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r3, r4, #0
    cmp	r8, r0
    bge	.L_skip_9
    b	.L_skip_8
.L_skip_9:
    movs	r4, #1
    add	r9, r4
    mov	r7, r9
    cmp	r7, #5
    bhi	.L_skip_15
    b	.L_loop_6
.L_skip_15:
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r3, =PlayerDuelData
    ldrb	r5, [r4, #4]
    movs	r2, #127
    add	r1, r5, #0
    add	r0, r1, #0
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldr	r0, [r2, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_16
    add	r1, r5, #0
    movs	r0, #1
    bl	F_08031070
    cmp	r0, #0
    beq	.L_skip_16
    ldrb	r1, [r4, #4]
    movs	r0, #1
    bl	F_08022084
    ldr	r0, =0x80600000
    ldrb	r1, [r4, #4]
    orr	r0, r1
    movs	r1, #0
    bl	F_080234F4
    movs	r0, #10
    strb	r0, [r4, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r0, #1
    b	.L_skip_17
.L_skip_4:
    movs	r0, #1
    add	r1, r4, #0
    bl	F_0806C578
    add	r1, r4, #0
    movs	r0, #59
    movs	r2, #8
    bl	DrawDialogueNumber
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #10
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08022084
    ldr	r0, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #6
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r0, =0x80600000
    orr	r0, r5
    movs	r1, #0
    bl	F_080234F4
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #10
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    lsl	r2, r5, #24
    lsl	r0, r0, #24
    lsr	r2, r2, #8
    orr	r2, r0
    lsr	r2, r2, #16
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    add	r1, r6, #0
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r1, =UnkRam_02019EF0
    strb	r6, [r1, #4]
    movs	r0, #5
    strb	r0, [r1, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrb	r0, [r4, #2]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r4, #2]
    strb	r1, [r4, #3]
.L_skip_5:
    movs	r0, #0
.L_skip_17:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
