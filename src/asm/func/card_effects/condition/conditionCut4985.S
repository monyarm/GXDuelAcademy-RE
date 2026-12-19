.file "conditionCut4985.S"
.thumb
ConditionCut4985:
@ used only by cut card 4985 (Graverobber); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	ip, r2
    cmp	r5, r0
    bge	.L_skip
    mov	r8, ip
    movs	r6, #1
    add	r4, r1, #0
    ldr	r7, =UnkRam_02024B74 - PlayerDuelData
    add	r7, ip
.L_loop:
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r5, #1
    lsr	r0, r3, #31
    sub	r0, r6, r0
    mul	r0, r4
    add	r0, ip
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
