.file "targetingModeFilter.S"
.thumb
TargetingModeFilter:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    add	r5, r1, #0
    mov	r8, r2
    add	r0, r5, #0
    bl	CardTypeClassifier
    mov	r9, r0
    movs	r7, #127
    add	r1, r5, #0
    and	r1, r7
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r0, r9
    cmp	r0, #0
    bge	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r2, =card_number_to_id
    ldr	r3, =PlayerDuelData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r6, #128
    and	r5, r6
    asr	r1, r5, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_F_G_D
    mov	sl, r2
    mov	ip, r3
    cmp	r1, r0
    beq	.L_skip_4
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_skip_5
    movs	r5, #0
    ldr	r7, =card_type_category_lut
    mov	r1, r9
    lsl	r6, r1, #4
    b	.L_skip_6
    .ltorg
.L_skip_4:
    add	r1, r4, #0
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r4, r6
    asr	r1, r4, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, ip
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_5:
    add	r1, r4, #0
    and	r1, r7
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_8
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r4, r6
    asr	r1, r4, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, ip
    b	.L_skip_9
.L_skip_8:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r4, r6
    asr	r1, r4, #7
    mul	r1, r5
    add	r0, r0, r1
    mov	r1, ip
    add	r3, r0, r1
    ldrh	r1, [r3, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =CARD_UFOROID
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_10
    movs	r0, #2
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r3, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_skip_7
.L_skip_11:
    movs	r0, #2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r0, r3, #0
.L_skip_9:
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    bne	.L_skip_2
.L_skip_7:
    movs	r0, #1
    b	.L_return
.L_loop:
    add	r0, r3, #0
    b	.L_return
.L_loop_2:
    movs	r0, #1
    lsl	r0, r5
    b	.L_return
.L_skip_6:
    movs	r3, #1
    lsl	r3, r5
    mov	r0, r8
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r2, r2, #16
    add	r2, sl
    lsl	r0, r5, #2
    add	r0, r0, r6
    add	r1, r7, #4
    add	r0, r0, r1
    ldrh	r2, [r2, #0]
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    beq	.L_loop
.L_skip_12:
    add	r5, #1
    cmp	r5, #2
    ble	.L_skip_6
    movs	r5, #0
    ldr	r0, =card_number_to_id
    mov	r8, r0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r7, =card_type_category_lut + 4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
.L_loop_3:
    lsr	r1, r2, #16
    add	r1, r8
    lsl	r0, r5, #2
    add	r0, r0, r6
    add	r0, r0, r7
    ldrh	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    beq	.L_loop_2
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop_3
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
    .ltorg
