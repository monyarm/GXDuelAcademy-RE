.file "_F_08089024.S"
.thumb
F_08089024:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFDFC
    add	sp, r4
    ldr	r1, =CardListData
    movs	r2, #0
    movs	r5, #0
    ldr	r3, =CardListData_unk_70BE_0
    add	r0, r1, r3
    ldr	r7, =EffectContext
    ldrh	r3, [r0, #0]
    cmp	r2, r3
    bge	.L_skip
    add	r6, r0, #0
    add	r4, r1, #0
.L_loop:
    ldr	r3, [r4, #0]
    lsl	r0, r3, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_2
    mov	r1, sp
    add	r1, r1, r2
    add	r1, #4
    lsr	r0, r3, #11
    strb	r0, [r1, #0]
    add	r2, #1
.L_skip_2:
    add	r4, #4
    add	r5, #1
    ldrh	r0, [r6, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EE_0
    add	r6, r0, r1
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    strb	r0, [r6, #0]
    ldr	r0, =UnkRam_02020508 - EffectContext
    add	r5, r7, r0
    ldrb	r0, [r5, #0]
    add	r1, sp, #4
    bl	F_0805A25C
    cmp	r0, #3
    bgt	.L_skip_3
    cmp	r0, #2
    bge	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #4
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_4:
    ldr	r4, =str_you_have_not_selected_the_correct_offeri_2
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r4, =str_you_did_not_select_a_correct_offering_to
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r5, #0]
    movs	r0, #127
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    movs	r0, #1
    ldrb	r3, [r6, #0]
    orr	r0, r3
    b	.L_skip_9
    .ltorg
.L_skip_5:
    ldr	r4, =str_you_have_not_selected_the_correct_offeri
.L_skip_8:
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r5, #0]
    movs	r0, #127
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    movs	r0, #1
    ldrb	r1, [r6, #0]
    orr	r0, r1
.L_skip_9:
    strb	r0, [r6, #0]
.L_skip_6:
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_unk_18EE_0
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =UnkRam_0203B4F0
    ldr	r1, =ScreenWork
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r3, #0
    str	r3, [sp, #0]
    movs	r3, #5
    bl	F_0800457C
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, sp, #4
    bl	F_080046C4
    movs	r0, #0
.L_skip_11:
    movs	r3, #129
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
