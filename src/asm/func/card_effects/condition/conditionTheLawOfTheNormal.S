.file "conditionTheLawOfTheNormal.S"
.thumb
ConditionTheLawOfTheNormal:
    push	{r4, r5, r6, r7, lr}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    mov	ip, r6
    ldrb	r0, [r0, #0]
    lsl	r7, r0, #31
.L_loop_2:
    lsr	r1, r7, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    movs	r3, #127
    and	r3, r4
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, ip
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
.L_skip_3:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #2
    bls	.L_skip_4
.L_skip_2:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
