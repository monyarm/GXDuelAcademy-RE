.file "conditionCut6284.S"
.thumb
ConditionCut6284:
@ used only by cut card 6284 (Deck Devastation Virus); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    bl	F_0802D130
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    add	r7, r5, #0
    add	r7, #40
.L_loop_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #0]
    ldr	r0, =0x000007CF
    cmp	r1, r0
    bls	.L_skip_3
    add	r0, r3, #0
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_3:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
