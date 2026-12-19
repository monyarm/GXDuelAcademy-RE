.file "_F_080303D8.S"
.thumb
F_080303D8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    mov	r8, r0
    str	r1, [sp, #8]
    ldr	r7, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    mov	sl, r3
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    add	r0, r4, #0
    bl	F_0806162C
    str	r0, [sp, #12]
    cmp	r0, #0
    bge	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =card_stats
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    mov	r9, r2
    cmp	r0, #21
    beq	.L_skip_3
    cmp	r0, #22
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_JINZO
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    mov	r1, r8
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #6
    bne	.L_skip_8
    ldr	r3, =card_number_to_id
    ldrh	r2, [r1, #4]
    mov	r0, sl
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CREEPING_DOOM_MANTA
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_2
.L_skip_8:
    ldr	r6, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #27
    lsr	r0, r0, #29
    cmp	r0, #3
    beq	.L_skip_9
    b	.L_skip_6
.L_skip_9:
    ldr	r0, =0x00001833
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r4, #1
    sub	r1, r4, r1
    add	r2, r4, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r5, #14
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =0x00001834
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    sub	r1, r4, r1
    add	r2, r4, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00005630
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    cmp	r0, #5
    ble	.L_skip_10
    b	.L_skip_6
.L_skip_10:
    cmp	r0, #3
    bge	.L_skip_11
    b	.L_skip_6
.L_skip_11:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #30
    lsr	r0, r0, #31
    sub	r0, r4, r0
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_6
.L_skip_12:
    ldr	r3, =card_number_to_id
    ldr	r0, =UnkRam_02020C20
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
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
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ANCIENT_GEAR_SOLDIER
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_6
.L_skip_2:
    movs	r0, #0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_SPELL_CANCELLER
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #1
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =0x00001910
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    sub	r1, r4, r1
    add	r2, r4, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_14
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r4, r0
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_14:
    ldr	r0, =card_stats
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    bne	.L_skip_6
    ldr	r0, =0x00001722
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r3, #1
    sub	r1, r3, r1
    add	r2, r3, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_6:
    ldr	r3, [sp, #12]
    cmp	r3, #0
    bge	.L_skip_15
    b	.L_skip_13
.L_skip_15:
    ldr	r2, =card_effect_table
    lsl	r4, r3, #3
    sub	r1, r4, r3
    lsl	r1, r1, #2
    add	r0, r2, #0
    add	r0, #12
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    mov	r9, r0
    add	r0, r2, #0
    add	r0, #16
    add	r0, r1, r0
    ldr	r7, [r0, #0]
    add	r0, r2, #0
    add	r0, #8
    add	r1, r1, r0
    ldr	r6, [r1, #0]
    mov	r1, r8
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    movs	r2, #1
    mov	sl, r2
    mov	r5, sl
    lsl	r5, r0
    ldrh	r3, [r1, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #24
    bl	F_0800F6E0
    add	r2, r0, #0
    mov	r1, r8
    ldr	r0, [r1, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r5, #1
    neg	r5, r5
.L_skip_16:
    mov	r0, sl
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_17
    ldr	r1, =BaseMemoryAddr
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_17
    movs	r0, #1
    neg	r0, r0
    cmp	r6, r0
    bne	.L_skip_17
    add	r6, r2, #0
.L_skip_17:
    ldr	r1, =card_effect_table
    ldr	r2, [sp, #12]
    sub	r0, r4, r2
    lsl	r0, r0, #2
    add	r1, #8
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_18
    mov	r3, r8
    ldr	r0, [r3, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    and	r5, r6
    cmp	r5, #0
    bne	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_20
    cmp	r7, #0
    bne	.L_skip_21
.L_loop:
    movs	r0, #1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    cmp	r7, #0
    beq	.L_skip_22
.L_skip_21:
    mov	r0, r8
    ldr	r1, [sp, #8]
    bl	CallFunctionBxR7
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_22
    b	.L_skip_2
.L_skip_22:
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_23
    movs	r7, #0
    ldr	r2, =PlayerDuelData
    mov	sl, r2
    movs	r3, #0
    str	r3, [sp, #16]
.L_loop_5:
    movs	r4, #0
    ldr	r6, [sp, #16]
.L_loop_2:
    add	r0, r4, r6
    ldr	r1, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r5, r1, r2
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_24
    mov	r0, r8
    bl	CallFunctionBxR9
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_24:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
    movs	r4, #0
    mov	r1, sl
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r2
    add	r0, sl
    b	.L_skip_25
    .ltorg
.L_loop_3:
    add	r0, r7, #0
    mul	r0, r2
    add	r0, r4, r0
    ldr	r3, =UnkRam_02024B74 - PlayerDuelData
    add	r5, r1, r3
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_26
    mov	r0, r8
    bl	CallFunctionBxR9
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_26:
    add	r4, #1
    ldr	r0, =0xFFFFD6DC
    add	r1, r5, r0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r2
    add	r0, r0, r1
.L_skip_25:
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_3
    movs	r4, #0
    mov	r3, sl
    b	.L_skip_27
    .ltorg
.L_loop_4:
    add	r0, r7, #0
    mul	r0, r5
    add	r0, r4, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r5, r3, r2
    add	r0, r0, r5
.L_loop_6:
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_28
    mov	r0, r8
    bl	CallFunctionBxR9
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_28:
    add	r4, #1
    ldr	r0, =0xFFFFD7DC
    add	r3, r5, r0
.L_skip_27:
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r5
    add	r0, r0, r3
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r4, r1
    blt	.L_loop_4
    ldr	r2, [sp, #16]
    add	r2, #11
    str	r2, [sp, #16]
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_5
    b	.L_skip_2
    .ltorg
.L_skip_23:
    movs	r0, #1
.L_skip_13:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
