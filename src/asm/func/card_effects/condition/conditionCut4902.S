.file "conditionCut4902.S"
.thumb
ConditionCut4902:
@ used only by cut card 4902 (Darkness Approaches); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    movs	r7, #0
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r2, r8
    mov	r9, r2
    ldrh	r0, [r5, #0]
    lsl	r0, r0, #23
    mov	ip, r0
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    add	r0, r9
    mov	r2, ip
    lsr	r1, r2, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
    add	r7, #1
    cmp	r7, #1
    ble	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r4, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
