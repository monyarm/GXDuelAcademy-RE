.file "conditionTranscendentWings.S"
.thumb
ConditionTranscendentWings:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    add	r4, r1, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #0
    mov	ip, r0
    movs	r4, #255
    movs	r5, #0
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r1
    mov	r1, sl
    mul	r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    add	r6, r3, #0
    cmp	ip, r0
    bge	.L_skip_4
    mov	r8, sl
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r5, r0
    ldr	r3, =UnkRam_02024A74
    add	r0, r0, r3
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldr	r1, =CARD_WINGED_KURIBOH_LV10
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    cmp	r4, #255
    bne	.L_skip_5
    add	r4, r2, #0
.L_skip_5:
    cmp	r2, r4
    beq	.L_skip_6
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip_6
    movs	r2, #1
    add	ip, r2
.L_skip_6:
    add	r5, #1
    add	r3, r6, #0
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    mov	r1, sl
    mul	r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip_4:
    movs	r5, #0
    mov	sl, r9
    add	r1, r6, #0
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, sl
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_7
    movs	r3, #127
    movs	r7, #128
    mov	r8, r7
.L_loop_2:
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =UnkRam_02024AF4
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r2, #0
    mov	r7, r8
    and	r0, r7
    asr	r0, r0, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_WINGED_KURIBOH_LV10
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_8
    cmp	r4, #255
    beq	.L_skip_9
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r7, r8
    and	r4, r7
    asr	r0, r4, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_9
    movs	r7, #1
    add	ip, r7
.L_skip_9:
    add	r4, r2, #0
.L_skip_8:
    add	r5, #1
    add	r1, r6, #0
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, sl
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_7:
    cmp	r4, #255
    beq	.L_skip_2
    mov	r3, ip
    cmp	r3, #1
    ble	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
