.file "conditionCut5153.S"
.thumb
ConditionCut5153:
@ used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    cmp	r5, r0
    bge	.L_skip
    ldr	r0, =card_stats
    mov	r8, r0
    mov	ip, r7
    add	r3, r4, #0
    add	r4, r6, #0
    ldr	r0, =0x00002824
    add	r6, r7, r0
.L_loop:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r8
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
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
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
