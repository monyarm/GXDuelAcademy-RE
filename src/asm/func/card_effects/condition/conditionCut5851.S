.file "conditionCut5851.S"
.thumb
ConditionCut5851:
@ used only by cut card 5851 (Big Burn); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r3, r0, #0
    add	r2, r1, #0
    cmp	r2, #0
    beq	.L_skip_3
    movs	r0, #1
    add	r1, r0, #0
    ldrb	r4, [r2, #0]
    and	r1, r4
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #164
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_BACKUP_SOLDIER
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #108
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #3
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x0000133B
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_THE_SHALLOW_GRAVE
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_4
    add	r0, #23
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_SOUL_RESURRECTION
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #240
    b	.L_skip_8
    .ltorg
.L_skip_10:
    ldr	r0, =0x000016C2
.L_skip_8:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_3
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_DARK_BLADE_THE_DRAGON_KNIGHT
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #69
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_3
.L_skip_4:
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
