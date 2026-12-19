.file "processMonsterRecord.S"
.thumb
ProcessMonsterRecord:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r1, =MonsterRecord
    add	r0, r1, #0
    add	r0, #94
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    sub	r0, #1
    add	r4, r1, #0
    cmp	r0, #7
    bhi	.L_case_4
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
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_3
.L_case_3:
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r2, =0x00002AA5
    add	r1, r1, r2
    movs	r0, #16
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldrb	r1, [r4, #5]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_case_4
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	F_0806DF2C
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r3, =0x00002AA5
    add	r1, r1, r3
    b	.L_skip_5
    .ltorg
.L_case_2:
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r0, r2
    ldr	r3, =0x00002AA4
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r0, =0x00002AA5
    add	r1, r2, r0
.L_skip_5:
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
.L_skip_3:
    strb	r0, [r1, #0]
.L_case_4:
    ldr	r5, =MonsterRecord
    add	r6, r5, #0
    add	r6, #94
    ldr	r0, =0xFFFFE03F
    ldrh	r3, [r6, #0]
    and	r0, r3
    strh	r0, [r6, #0]
    add	r1, r5, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r5, #96]
    ldr	r1, =~MonsterRecord_unk_60_12_MASK
    and	r0, r1
    str	r0, [r5, #96]
    movs	r0, #1
    ldrb	r3, [r6, #0]
    orr	r0, r3
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r6, #0]
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r5, #2]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_7
    add	r0, r5, #0
    add	r0, #92
    movs	r1, #16
    ldrh	r2, [r0, #0]
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_7:
    ldr	r0, =CARD_LIGHT_OF_INTERVENTION
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #2
    ldrb	r3, [r5, #5]
    orr	r0, r3
    strb	r0, [r5, #5]
.L_skip_8:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #26
    lsr	r0, r0, #28
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_7
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
.L_case_6:
    ldr	r0, =MonsterRecord
    ldrb	r1, [r0, #2]
    movs	r0, #8
    movs	r2, #1
    bl	DrawDialogueNumber
    b	.L_case_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r0, #8
    movs	r1, #255
    movs	r2, #1
    bl	DrawDialogueNumber
.L_case_7:
    ldr	r2, =MonsterRecord
    ldrb	r1, [r2, #3]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    add	r1, r2, #0
    add	r1, #94
    movs	r0, #2
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x0000F05A
    add	r1, r2, #0
    movs	r2, #104
    bl	F_08026F30
    ldr	r1, =UnkRam_02020630
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
