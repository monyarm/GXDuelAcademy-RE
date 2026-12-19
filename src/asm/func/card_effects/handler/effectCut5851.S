.file "effectCut5851.S"
.thumb
EffectCut5851:
@ used only by cut card 5851 (Big Burn); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r3, #0
.L_loop_2:
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r6
    add	r1, r2, r5
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r3, #1
    mov	r8, r3
    cmp	r4, r0
    bge	.L_skip_2
    add	r7, r2, #0
    ldr	r2, =card_stats
    mov	sl, r2
    add	r6, r1, #0
.L_loop:
    add	r0, r4, r7
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_3
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    movs	r1, #2
    bl	SendCardToGraveyard
.L_skip_3:
    add	r4, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    mov	r3, r8
    cmp	r3, #1
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
