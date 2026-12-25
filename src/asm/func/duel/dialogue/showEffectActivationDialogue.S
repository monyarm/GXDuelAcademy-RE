.file "showEffectActivationDialogue.S"
.thumb
ShowEffectActivationDialogue:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    add	r7, r1, #0
    mov	r9, r2
    mov	sl, r3
    ldr	r0, =0x00000101
    str	r0, [sp, #0]
    movs	r4, #1
    add	r0, r4, #0
    lsl	r0, r7
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r2, r3, #0
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #7
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r1, =DuelProgress
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =SaveData
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r1, =DuelState
    ldr	r0, =DuelState_unk_63C
    add	r1, r1, r0
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r0, =DuelState
    ldr	r1, =DuelState_unk_63C
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    orr	r2, r3
    strh	r2, [r0, #0]
    sub	r0, r7, #1
    cmp	r0, #13
    bls	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    lsl	r0, r0, #2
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
    .word .L_case_2
    .word .L_case
    .word .L_case
.L_case_2:
    cmp	r5, #1
    beq	.L_skip_7
    cmp	r5, #7
    beq	.L_skip_8
    b	.L_case
.L_skip_7:
    ldr	r0, =CARD_RAIGEKI
    bl	PutOpponentCardOnDeckTop
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =CARD_DARK_HOLE
    bl	PutOpponentCardOnDeckTop
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =CARD_MIRROR_FORCE
    bl	PutOpponentCardOnDeckTop
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =CARD_NEGATE_ATTACK
    bl	PutOpponentCardOnDeckTop
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =CARD_POLYMERIZATION
    bl	PutOpponentCardOnDeckTop
    b	.L_case
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_POWER_BOND
    bl	PutOpponentCardOnDeckTop
    ldr	r0, =CARD_CYBER_DRAGON
    bl	PutOpponentCardOnDeckTop
.L_case:
    ldr	r2, =char_duel_quote_table
    ldr	r6, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r5, r6, r0
    ldrh	r3, [r5, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #26
    lsl	r1, r1, #3
    lsl	r4, r7, #3
    add	r0, r4, r7
    lsl	r0, r0, #5
    add	r1, r1, r0
    add	r2, #4
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    bl	StringLength
    add	r2, r4, #0
    cmp	r0, #0
    ble	.L_skip_2
    ldr	r0, =char_duel_portraits
    ldrh	r3, [r5, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #26
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    mov	r8, r1
    movs	r0, #7
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #2
    bne	.L_skip_9
    ldr	r1, =SysState_duel
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #CYBER_END_DUEL
    bne	.L_skip_9
    movs	r3, #28
    mov	r8, r3
.L_skip_9:
    ldr	r6, =char_duel_quote_table
    ldr	r4, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r4, r4, r0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #26
    lsl	r0, r0, #3
    add	r1, r2, r7
    lsl	r5, r1, #5
    add	r0, r0, r5
    add	r1, r6, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r1, r9
    mov	r2, sl
    bl	ReplaceMonsterOrSpellInTemplate
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #22
    lsr	r0, r2, #26
    lsl	r0, r0, #3
    add	r0, r0, r5
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    movs	r3, #128
    lsl	r3, r3, #1
    str	r3, [sp, #0]
.L_skip_10:
    mov	r0, r8
    lsl	r1, r0, #24
    lsr	r1, r1, #24
    lsr	r0, r2, #26
    lsl	r0, r0, #3
    add	r0, r0, r5
    add	r0, r0, r6
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #8
    orr	r1, r0
    ldr	r3, =DuelState + 0x43B
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    lsr	r3, r3, #16
    ldr	r0, [sp, #0]
    bl	QueueActionParams3
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
