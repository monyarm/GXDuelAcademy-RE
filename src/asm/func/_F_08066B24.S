.file "_F_08066B24.S"
.thumb
F_08066B24:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r6, r0, #0
    ldr	r0, .L_pool
    ldrb	r4, [r0, #11]
    mov	sl, r0
    cmp	r4, #5
    bls	.L_skip
    bl	F_080674CA
.L_skip:
    lsl	r0, r4, #2
    ldr	r1, .L_pool_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word BattleState
.L_pool_2:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    movs	r0, #1
    mov	r1, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r2, #1
    sub	r0, r2, r6
    mov	r3, sl
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    movs	r1, #255
    lsl	r1, r1, #16
    orr	r2, r1
    movs	r1, #17
    bl	TriggerCardEffectEvent
    movs	r0, #4
    bl	.L_F_0806744A
.L_skip_2:
    ldr	r4, .L_pool_3
    ldr	r3, .L_pool_4
    mov	r2, sl
    ldr	r0, [r2, #0]
    lsl	r5, r0, #11
    lsr	r1, r5, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_pool_5
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #175
    lsl	r0, r0, #5
    mov	r9, r3
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #188
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #9
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
.L_pool_3:
    .word card_number_to_id
.L_pool_4:
    .word Duelist
.L_pool_5:
    .word 0x00002B08
.L_skip_5:
    ldr	r0, .L_pool_6
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #7
    b	.L_skip_11
.L_pool_6:
    .word 0x000017DF
.L_skip_10:
    ldr	r0, .L_pool_7
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_7
.L_pool_7:
    .word 0x00001823
.L_skip_6:
    mov	r0, sl
    ldrh	r0, [r0, #2]
    lsl	r3, r0, #19
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_12
    b	.L_skip_7
.L_skip_12:
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_13
    b	.L_skip_7
.L_skip_13:
    lsr	r1, r5, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_7
.L_skip_14:
    lsr	r1, r5, #24
    add	r0, r6, #0
    bl	QueueShowSummonFromHand
    movs	r0, #59
    cmp	r6, #0
    beq	.L_skip_15
    ldr	r0, .L_pool_8
.L_skip_15:
    mov	r3, sl
    ldr	r1, [r3, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_8:
    .word 0x0000803B
.L_skip_4:
    mov	r0, sl
    ldrh	r0, [r0, #2]
    lsl	r5, r0, #19
    lsr	r1, r5, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, .L_pool_9
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_16
    b	.L_skip_7
.L_skip_16:
    add	r1, r2, #0
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_7
    mov	r3, sl
    ldr	r0, [r3, #0]
    lsl	r3, r0, #11
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    lsl	r0, r6, #31
    add	r1, r2, #0
    ldr	r2, .L_pool_10
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r3, #24
    lsr	r2, r5, #24
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_9:
    .word 0x00002B08
.L_pool_10:
    .word 0x22600000
.L_skip_9:
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r3, r2, #19
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_7
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_7
    lsr	r1, r5, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r6, #0
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    lsr	r1, r5, #24
    ldr	r2, .L_pool_11
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r5, #24
    b	.L_skip_18
.L_pool_11:
    .word 0x22600000
.L_skip_7:
    ldr	r1, .L_pool_12
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
.L_case_2:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    ldr	r5, .L_pool_12
    ldr	r2, .L_pool_13
    mov	sl, r2
    ldrh	r3, [r5, #2]
    lsl	r2, r3, #19
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r9, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r3, #128
    mov	r8, r3
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, .L_pool_14
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    sub	r3, #161
    ldrb	r1, [r5, #3]
    and	r3, r1
    orr	r3, r0
    strb	r3, [r5, #3]
    ldrh	r0, [r5, #2]
    lsl	r2, r0, #19
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #31
    lsl	r1, r1, #6
    movs	r0, #65
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #3]
    movs	r1, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    ldrh	r2, [r5, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r0, #58
    movs	r2, #0
    bl	QueueActionParams
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	QueueShowDeckTopCard
    b	.L_skip_22
.L_pool_12:
    .word BattleState
.L_pool_13:
    .word Duelist
.L_pool_14:
    .word 0x00002B08
.L_skip_21:
    ldr	r3, .L_pool_15
    ldr	r0, [r5, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, .L_pool_16
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_23
    ldrh	r0, [r5, #2]
    lsl	r3, r0, #19
    lsr	r1, r3, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_23
    lsl	r0, r6, #31
    b	.L_skip_24
.L_pool_15:
    .word card_number_to_id
.L_pool_16:
    .word 0x000018F3
.L_skip_23:
    ldr	r1, .L_pool_17
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
.L_skip_22:
    ldr	r1, .L_pool_17
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_skip_25
.L_pool_17:
    .word BattleState
.L_case_3:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_26
    b	.L_skip_20
.L_skip_26:
    ldr	r1, .L_pool_18
    mov	sl, r1
    ldr	r5, .L_pool_19
    ldrh	r3, [r5, #2]
    lsl	r2, r3, #19
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r9, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r3, #128
    mov	r8, r3
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, .L_pool_20
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	IsFlipEffectMonster
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #3
    movs	r4, #9
    neg	r4, r4
    add	r1, r4, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #0]
    ldr	r0, .L_pool_21
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r3, #1
    str	r3, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_27
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
.L_skip_27:
    ldr	r3, .L_pool_22
    ldr	r0, [r5, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, .L_pool_23
    mov	ip, r3
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_28
    ldrh	r2, [r5, #2]
    lsl	r3, r2, #19
    lsr	r1, r3, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_28
    add	r0, r6, #0
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
.L_skip_24:
    lsr	r1, r4, #24
    ldr	r2, .L_pool_24
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r4, #24
    lsr	r2, r3, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #98
    cmp	r6, #0
    beq	.L_skip_29
    ldr	r0, .L_pool_25
.L_skip_29:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #59
    cmp	r6, #0
    beq	.L_skip_30
    ldr	r0, .L_pool_26
.L_skip_30:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
    movs	r0, #5
    strb	r0, [r5, #11]
    movs	r0, #0
    b	F_080674CC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_18:
    .word Duelist
.L_pool_19:
    .word BattleState
.L_pool_20:
    .word 0x00002B08
.L_pool_21:
    .word 0x0000148E
.L_pool_22:
    .word card_number_to_id
.L_pool_23:
    .word 0x000018F3
.L_pool_24:
    .word 0x22600000
.L_pool_25:
    .word 0x00008062
.L_pool_26:
    .word 0x0000803B
.L_skip_28:
    ldr	r4, .L_pool_27
    ldr	r3, .L_pool_28
    ldrh	r0, [r3, #2]
    lsl	r2, r0, #19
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
    ldr	r2, .L_pool_29
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_30
    mov	sl, r3
    mov	r9, r4
    cmp	r1, r0
    beq	.L_skip_31
    cmp	r1, r0
    bgt	.L_skip_32
    ldr	r0, .L_pool_31
    cmp	r1, r0
    beq	.L_skip_33
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #234
    cmp	r1, r0
    beq	.L_skip_33
    b	.L_skip_35
.L_pool_27:
    .word Duelist
.L_pool_28:
    .word BattleState
.L_pool_29:
    .word 0x00002B08
.L_pool_30:
    .word 0x00001503
.L_pool_31:
    .word 0x00001370
.L_skip_34:
    ldr	r0, .L_pool_32
    b	.L_skip_36
.L_pool_32:
    .word 0x000014FD
.L_skip_32:
    ldr	r0, .L_pool_33
    cmp	r1, r0
    beq	.L_skip_31
    cmp	r1, r0
    bgt	.L_skip_37
    ldr	r0, .L_pool_34
.L_skip_36:
    cmp	r1, r0
    beq	.L_skip_31
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_33:
    .word 0x00001694
.L_pool_34:
    .word 0x00001526
.L_skip_37:
    ldr	r0, .L_pool_35
    cmp	r1, r0
    beq	.L_skip_31
    add	r0, #126
    cmp	r1, r0
    beq	.L_skip_31
    b	.L_skip_35
.L_skip_31:
    movs	r0, #8
    mov	r1, sl
    ldrb	r1, [r1, #0]
    orr	r0, r1
    mov	r2, sl
    strb	r0, [r2, #0]
    b	.L_skip_35
.L_pool_35:
    .word 0x00001770
.L_skip_33:
    mov	r0, sl
    ldrh	r0, [r0, #2]
    lsl	r3, r0, #19
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, .L_pool_36
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_38
    movs	r0, #1
    sub	r5, r0, r6
    add	r1, r2, #0
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    add	r0, r5, #0
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_38
    add	r0, r5, #0
    bl	FindEmptySpellTrapZone
    add	r4, r0, #0
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	QueueShowSummonFromHand
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    add	r1, r5, #0
    movs	r2, #1
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r4
    lsl	r2, r2, #4
    movs	r3, #160
    lsl	r3, r3, #5
    orr	r2, r3
    orr	r1, r2
    movs	r2, #8
    orr	r1, r2
    bl	ActionMoveCard
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    mov	r0, sl
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	F_0801A600
    movs	r0, #2
    mov	r1, sl
    ldrb	r1, [r1, #0]
    orr	r0, r1
    mov	r2, sl
    strb	r0, [r2, #0]
    add	r2, #36
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    mov	r0, sl
    add	r0, #60
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #0
    mov	r3, sl
    str	r0, [r3, #32]
    str	r0, [r3, #56]
    sub	r0, #9
    ldrb	r1, [r3, #0]
    and	r0, r1
    strb	r0, [r3, #0]
    b	F_080674CA
.L_pool_36:
    .word 0x00002B08
.L_skip_38:
    ldr	r1, .L_pool_37
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    mov	sl, r1
.L_skip_35:
    mov	r3, sl
    ldrb	r0, [r3, #11]
    add	r0, #1
    strb	r0, [r3, #11]
    movs	r0, #0
    b	F_080674CC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_37:
    .word BattleState
.L_case_4:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_39
.L_skip_20:
    ldr	r1, .L_pool_38
    movs	r0, #0
    strb	r0, [r1, #10]
    strb	r0, [r1, #11]
    b	F_080674CC
.L_pool_38:
    .word BattleState
.L_skip_39:
    ldr	r3, .L_pool_39
    ldr	r7, .L_pool_40
    ldr	r0, .L_pool_41
    mov	sl, r0
    ldrh	r1, [r0, #2]
    lsl	r4, r1, #19
    lsr	r1, r4, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, .L_pool_42
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, .L_pool_43
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_40
    add	r1, r2, #0
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_40
    movs	r0, #1
    sub	r0, r0, r6
    add	r1, r2, #0
    bl	QueueHighlightCard
    mov	r1, sl
    ldr	r2, [r1, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r4, r7, #0
    add	r4, #40
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    add	r0, r6, #0
    bl	InflictDamage
    add	r3, r6, #0
    mul	r3, r5
    add	r3, r3, r7
    mov	r0, sl
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bhi	.L_skip_40
    movs	r0, #5
    mov	r1, sl
    strb	r0, [r1, #10]
    b	F_080674CA
.L_pool_39:
    .word card_number_to_id
.L_pool_40:
    .word Duelist
.L_pool_41:
    .word BattleState
.L_pool_42:
    .word 0x00002B08
.L_pool_43:
    .word 0x0000129A
.L_skip_40:
    movs	r0, #1
    sub	r0, r0, r6
    ldr	r4, .L_pool_44
    ldr	r2, [r4, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r3, [r4, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    lsl	r1, r1, #16
    orr	r2, r1
    movs	r1, #17
    bl	TriggerCardEffectEvent
    ldrb	r0, [r4, #11]
    add	r0, #1
    strb	r0, [r4, #11]
    movs	r0, #0
    b	F_080674CC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_44:
    .word BattleState
.L_case_5:
    ldr	r3, .L_pool_45
    ldr	r0, .L_pool_46
    mov	r9, r0
    mov	r1, sl
    ldr	r0, [r1, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, .L_pool_47
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, .L_pool_48
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_41
    b	F_080674CA
.L_skip_41:
    mov	r0, sl
    ldrh	r0, [r0, #2]
    lsl	r3, r0, #19
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    .hword 0xDA73   @ bge.n	0x80674ca
    add	r1, r2, #0
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #44
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    ldr	r0, .L_pool_49
    cmp	r1, r0
    .hword 0xD960   @ bls.n	0x80674ca
    lsl	r0, r6, #31
    lsr	r1, r4, #24
    ldr	r2, .L_pool_50
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r4, #24
.L_skip_18:
    lsr	r2, r3, #24
.L_skip_17:
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #98
    cmp	r6, #0
    beq	.L_skip_42
    ldr	r0, .L_pool_51
.L_skip_42:
    mov	r2, sl
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #59
    cmp	r6, #0
    beq	.L_skip_43
    ldr	r0, .L_pool_52
.L_skip_43:
    mov	r3, sl
    ldr	r1, [r3, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
    movs	r0, #5
.L_F_0806744A:
    mov	r1, sl
.L_skip_25:
    strb	r0, [r1, #11]
    movs	r0, #0
    b	F_080674CC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_45:
    .word card_number_to_id
.L_pool_46:
    .word Duelist
.L_pool_47:
    .word 0x00002B08
.L_pool_48:
    .word 0x00001752
.L_pool_49:
    .word 0x000007CF
.L_pool_50:
    .word 0x22600000
.L_pool_51:
    .word 0x00008062
.L_pool_52:
    .word 0x0000803B
.L_case_6:
    ldr	r4, .L_pool_53
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r2, r3, #19
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_pool_54
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r2, #1
    sub	r0, r2, r6
    and	r0, r2
    lsl	r0, r0, #7
    and	r0, r3
    cmp	r1, r0
    bne	.L_skip_44
    mov	r0, sl
    strb	r2, [r0, #11]
    movs	r0, #0
    b	F_080674CC
.L_pool_53:
    .word Duelist
.L_pool_54:
    .word 0x00002B08
.L_skip_44:
    movs	r1, #0
    movs	r0, #4
    mov	r2, sl
    strb	r0, [r2, #10]
    strb	r1, [r2, #11]
