.file "effectCut6284.S"
.thumb
EffectCut6284:
@ used only by cut card 6284 (Deck Devastation Virus); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r7, r1, r0
    movs	r0, #8
    mov	r2, sl
    ldrb	r2, [r2, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    bl	CleanupCardActions
    movs	r3, #0
    mov	r9, r3
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r9
    ldr	r5, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r6, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    mov	r8, r0
    movs	r3, #0
    str	r3, [sp, #0]
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_4
    ldr	r0, =0x00008001
.L_skip_4:
    lsl	r4, r6, #16
    lsr	r5, r4, #16
    add	r1, r5, #0
    bl	F_08022084
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #58
    cmp	r7, #0
    beq	.L_skip_6
    ldr	r0, =0x0000803A
.L_skip_6:
    add	r1, r5, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_5:
    ldr	r3, =card_stats
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_7
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_skip_7
    movs	r3, #1
    str	r3, [sp, #0]
.L_skip_7:
    ldr	r5, [sp, #0]
    cmp	r5, #0
    beq	.L_skip_8
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_0801AAD4
    mov	r0, sl
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    mov	r3, sl
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r6, #0
    bl	SendCardToGraveyard
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_0801AA64
    mov	r5, r8
    cmp	r5, #0
    beq	.L_skip_3
    movs	r0, #58
    cmp	r7, #0
    beq	.L_skip_9
    ldr	r0, =0x0000803A
.L_skip_9:
    lsr	r1, r4, #16
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_3:
    movs	r0, #1
    add	r9, r0
    mov	r1, r9
    cmp	r1, #4
    bgt	.L_skip_10
    b	.L_loop
.L_skip_10:
    movs	r2, #0
    mov	r9, r2
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r9, r0
    bge	.L_skip_11
    ldr	r0, =card_stats
    mov	r8, r0
    add	r6, r2, #0
.L_loop_2:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r1
    add	r0, r9
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r5, #0
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r3, =PlayerDuelData
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_12
    lsr	r0, r2, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_skip_12
    movs	r5, #1
.L_skip_12:
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_13
    ldr	r0, =0x00008001
.L_skip_13:
    add	r1, r4, #0
    bl	F_08022084
    cmp	r5, #0
    beq	.L_skip_14
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_0801AAD4
    mov	r5, sl
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    mov	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_0801AA64
.L_skip_15:
    movs	r1, #1
    add	r9, r1
    ldrb	r2, [r6, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r6, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r9, r0
    blt	.L_loop_2
.L_skip_11:
    bl	ProcessCardActions
    movs	r0, #54
    cmp	r7, #0
    beq	.L_skip_16
    ldr	r0, =0x00008036
.L_skip_16:
    ldr	r1, =0x0000188C
    movs	r2, #3
    bl	DrawDialogueNumber
.L_skip_2:
    movs	r0, #0
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
