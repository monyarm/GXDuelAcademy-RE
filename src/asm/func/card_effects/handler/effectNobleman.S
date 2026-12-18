.file "effectNobleman.S"
.thumb
EffectNobleman:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #126
    bgt	.L_skip_5
    cmp	r6, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r6, #127
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r6, #128
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    movs	r0, #15
    ldrb	r1, [r7, #8]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_NOBLEMAN_OF_CROSSOUT
    cmp	r2, r0
    beq	.L_skip_12
    add	r0, #1
    cmp	r2, r0
    beq	.L_skip_13
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrb	r1, [r7, #9]
    add	r0, r7, #0
    bl	CanTargetNoblemanOfCrossout
.L_loop:
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_13:
    ldrb	r1, [r7, #9]
    add	r0, r7, #0
    bl	CanTargetNoblemanOfExtermination
    b	.L_loop
.L_skip_14:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r2, #58
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r2, =0x0000803A
.L_skip_15:
    ldrb	r1, [r7, #9]
    add	r0, r2, #0
    bl	F_08022084
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r1, [r7, #9]
    bl	F_0801AAD4
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r7, #9]
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldrh	r2, [r7, #0]
    lsl	r4, r2, #23
    lsr	r3, r4, #24
    movs	r5, #127
    add	r2, r5, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r6, #128
    add	r2, r6, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_08018544
    ldr	r3, =card_number_to_id
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NOBLEMAN_OF_CROSSOUT
    cmp	r1, r0
    beq	.L_skip_16
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_2
    .ltorg
.L_skip_16:
    ldrb	r2, [r7, #9]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_2
.L_skip_17:
    ldr	r3, =card_stats
    ldrb	r2, [r7, #9]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r1, [r7, #0]
    movs	r0, #1
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r2, =0x00008003
.L_skip_19:
    ldr	r5, =PlayerDuelData
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r5
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    bl	F_08022084
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r3, [r7, #9]
    add	r1, r3, #0
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	F_080195D8
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldrb	r1, [r7, #0]
    movs	r6, #1
    add	r0, r6, #0
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r2, =0x00008003
.L_skip_20:
    ldr	r5, =PlayerDuelData
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r5
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    bl	F_08022084
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    ldrb	r3, [r7, #9]
    movs	r1, #127
    and	r1, r3
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	F_080195D8
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r6, =PlayerDuelData
    ldrb	r1, [r7, #0]
    lsl	r2, r1, #31
    lsr	r0, r2, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r6
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_21
    movs	r5, #1
    add	r0, r5, #0
    and	r0, r1
    movs	r3, #3
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r3, =0x00008003
.L_skip_22:
    lsr	r0, r2, #31
    mul	r0, r4
    add	r0, r0, r6
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r3, #0
    bl	F_08022084
    add	r0, r5, #0
    ldrb	r2, [r7, #0]
    and	r0, r2
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r1, =0x00008024
.L_skip_23:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_21:
    ldr	r6, =PlayerDuelData
    ldrb	r1, [r7, #0]
    lsl	r2, r1, #31
    lsr	r0, r2, #31
    movs	r4, #1
    sub	r0, r4, r0
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_24
    add	r0, r4, #0
    and	r0, r1
    movs	r3, #3
    cmp	r0, #0
    bne	.L_skip_25
    ldr	r3, =0x00008003
.L_skip_25:
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r5
    add	r0, r0, r6
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r3, #0
    bl	F_08022084
    add	r0, r4, #0
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    bne	.L_skip_26
    ldr	r1, =0x00008024
.L_skip_26:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_24:
    movs	r0, #123
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
