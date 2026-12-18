.file "conditionOpponentSummon.S"
.thumb
ConditionOpponentSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    ldrh	r1, [r4, #4]
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    movs	r7, #127
    add	r0, r1, #0
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r3, #128
    mov	r8, r3
    and	r1, r3
    asr	r1, r1, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r3
    add	r2, r2, r0
    mov	r0, ip
    add	r6, r2, r0
    ldr	r1, [r6, #48]
    lsl	r1, r1, #12
    lsr	r3, r1, #24
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r5, r0, #23
    add	r1, r3, #0
    add	r3, r7, #0
    and	r3, r1
    mov	r0, ip
    add	r0, #40
    add	r0, r2, r0
    ldr	r0, [r0, #0]
    mov	r9, r0
    mov	r0, ip
    add	r0, #44
    add	r2, r2, r0
    ldr	r2, [r2, #0]
    mov	sl, r2
    cmp	r3, #0
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, r5
    beq	.L_skip
    add	r0, r6, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r3, =card_number_to_id
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_EATGABOON
    cmp	r3, r0
    beq	.L_skip_2
    cmp	r3, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r3, r0
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_TRAP_HOLE
    cmp	r3, r0
    bne	.L_skip
    movs	r1, #0
    ldr	r0, =0x000003E7
    cmp	r9, r0
    ble	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    movs	r1, #0
    movs	r0, #250
    lsl	r0, r0, #1
    cmp	sl, r0
    bgt	.L_skip_5
    b	.L_skip_6
.L_skip_2:
    movs	r1, #0
    movs	r0, #250
    lsl	r0, r0, #1
    cmp	r9, r0
    bgt	.L_skip_5
.L_skip_6:
    movs	r1, #1
.L_skip_5:
    add	r0, r1, #0
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
