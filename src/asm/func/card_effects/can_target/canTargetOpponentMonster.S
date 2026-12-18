.file "canTargetOpponentMonster.S"
.thumb
CanTargetOpponentMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    ldrb	r0, [r4, #0]
    lsl	r2, r0, #31
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    movs	r6, #127
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r3, #0
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r3
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    mov	r0, r8
    add	r5, r1, r0
    ldr	r0, [r5, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r2, #31
    lsr	r0, r0, #23
    cmp	r2, r0
    beq	.L_skip_2
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r3, =card_number_to_id
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CHANGE_OF_HEART
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_RESHEF_THE_DARK_BEING
    cmp	r1, r0
    bne	.L_skip
.L_skip_3:
    ldrh	r1, [r5, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_MATAZA_THE_ZAPPER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
