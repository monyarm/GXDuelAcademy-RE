.file "conditionAntiSpell.S"
.thumb
ConditionAntiSpell:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    cmp	r1, #0
    beq	.L_skip_5
    ldr	r3, =card_stats
    ldr	r5, =PlayerDuelData
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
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
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_6
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_3:
    movs	r0, #1
    b	.L_return_5
.L_skip_6:
    movs	r4, #0
    movs	r3, #0
    ldrb	r6, [r6, #0]
    lsl	r6, r6, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r7, r5, r0
.L_loop_4:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_7
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r4, r0, r4
    cmp	r4, #1
    bgt	.L_loop_3
.L_skip_7:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop_4
.L_skip_5:
    movs	r0, #0
.L_return_5:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
