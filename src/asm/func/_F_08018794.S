.file "_F_08018794.S"
.thumb
F_08018794:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    bl	IsOncePerTurnEffectMonster
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =Duelist
    movs	r6, #127
    and	r6, r4
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r4, #0
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r5, r1, r3
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    movs	r2, #59
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r2, =0x0000803B
.L_skip_2:
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    add	r0, r2, #0
    add	r1, r4, #0
    movs	r2, #14
    bl	QueueActionParams
    add	r0, r6, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    ldr	r0, =card_number_to_id
    ldrh	r2, [r5, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_BAZOO_THE_SOUL_EATER
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_3
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    movs	r0, #83
    cmp	r1, #0
    beq	.L_skip_4
    ldr	r0, =0x00008053
.L_skip_4:
    add	r1, r4, #0
    movs	r2, #13
    bl	QueueActionParams
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    movs	r0, #3
    cmp	r1, #0
    beq	.L_skip_5
    ldr	r0, =0x00008003
.L_skip_5:
    add	r1, r4, #0
    bl	QueueActionParam
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
