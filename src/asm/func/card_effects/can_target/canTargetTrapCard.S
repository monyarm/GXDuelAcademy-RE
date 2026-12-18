.file "canTargetTrapCard.S"
.thumb
CanTargetTrapCard:
@ name: low confidence, shared by Hannibal Necromancer; Remove Trap
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    movs	r5, #127
    add	r3, r4, #0
    and	r3, r5
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip
    ldr	r2, =PlayerDuelData
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r4, #0
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r7, r1, r2
    add	r1, r7, #0
    add	r1, #60
    ldrb	r0, [r1, #0]
    mov	ip, r2
    cmp	r0, #255
    beq	.L_skip_2
    add	r2, r0, #0
    add	r1, r2, #0
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r2, r6
    asr	r2, r2, #7
    add	r1, r2, #0
    mul	r1, r3
    add	r0, r0, r1
    mov	r1, ip
    add	r2, r0, r1
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    add	r0, r7, #0
    add	r0, #61
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip
.L_skip_2:
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, ip
    add	r2, r1, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_4
    cmp	r3, #5
    bne	.L_skip
.L_skip_4:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
