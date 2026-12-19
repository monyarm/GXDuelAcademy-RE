.file "conditionOjamaDeltaHurricane.S"
.thumb
ConditionOjamaDeltaHurricane:
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #31
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r7, r5, r0
.L_loop:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_OJAMA_YELLOW
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_5
    sub	r0, #50
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_3
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_OJAMA_BLACK
    cmp	r2, r0
    beq	.L_skip_7
    b	.L_skip_3
    .ltorg
.L_skip_6:
    movs	r0, #1
    orr	r3, r0
    b	.L_skip_3
.L_skip_4:
    movs	r0, #2
    b	.L_skip_8
.L_skip_7:
    movs	r0, #4
.L_skip_8:
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_3:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    cmp	r3, #7
    beq	.L_skip_9
    movs	r0, #0
    b	.L_return_3
.L_skip_9:
    movs	r0, #1
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
