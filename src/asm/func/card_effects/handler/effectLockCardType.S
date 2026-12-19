.file "effectLockCardType.S"
.thumb
EffectLockCardType:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r0, [sp, #4]
    movs	r0, #8
    ldr	r1, [sp, #4]
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r2, #0
    str	r2, [sp, #8]
    ldr	r5, =EffectContext
    ldr	r3, =PlayerDuelData
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r4, r3, r6
    movs	r3, #1
.L_loop_2:
    ldr	r1, [sp, #8]
    lsl	r0, r1, #1
    mov	r2, sp
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    mov	r9, r0
    ldr	r6, [sp, #8]
    add	r6, #1
    str	r6, [sp, #12]
    movs	r0, #11
    ldr	r2, [sp, #8]
    mul	r0, r2
    add	r2, r0, r4
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    beq	.L_skip_3
    add	r0, r3, #0
    mov	r6, r9
    lsl	r0, r6
    ldrh	r6, [r1, #0]
    orr	r0, r6
    strh	r0, [r1, #0]
.L_skip_3:
    add	r2, #1
    movs	r0, #1
    add	r9, r0
    mov	r6, r9
    cmp	r6, #9
    ble	.L_loop
    ldr	r0, [sp, #12]
    str	r0, [sp, #8]
    cmp	r0, #1
    ble	.L_loop_2
    ldr	r1, =0x000007C6
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_4
    cmp	r0, #128
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    movs	r0, #1
    ldr	r2, [sp, #4]
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x0000803B
.L_skip_7:
    ldr	r3, [sp, #4]
    ldrh	r3, [r3, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #32
    bl	DrawDialogueNumber
    movs	r0, #127
    b	.L_skip_8
    .ltorg
.L_skip_4:
    movs	r6, #0
    str	r6, [sp, #8]
    movs	r0, #128
    mov	r8, r0
.L_loop_4:
    movs	r1, #5
    mov	r9, r1
    ldr	r2, [sp, #8]
    add	r2, #1
    str	r2, [sp, #12]
.L_loop_3:
    movs	r0, #11
    ldr	r3, [sp, #8]
    mul	r0, r3
    add	r0, r9
    ldr	r6, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r3, #127
    mov	ip, r3
    add	r1, r6, #0
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    ldr	r0, [sp, #4]
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #23
    lsr	r0, r4, #24
    cmp	r6, r0
    bne	.L_skip_12
    b	.L_skip_10
.L_skip_12:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r3, #128
    lsr	r1, r6, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r7
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_13
    b	.L_skip_10
.L_skip_13:
    movs	r2, #0
    mov	sl, r2
    ldr	r2, =card_number_to_id
    lsr	r1, r4, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r4, #24
    and	r3, r0
    lsr	r0, r3, #7
    mul	r0, r7
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #155
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #202
    cmp	r1, r0
    beq	.L_skip_16
    add	r0, #108
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_17
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_ORD_5269
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    ldr	r0, =CARD_SPELL_CANCELLER
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_17
    .ltorg
.L_skip_16:
    add	r0, r6, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r2, r8
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_20
    b	.L_skip_17
.L_skip_20:
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r7, #127
    add	r0, r6, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r3, r8
    and	r0, r3
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r3, r1, #17
    lsr	r0, r3, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_22
    movs	r0, #1
    mov	sl, r0
.L_skip_22:
    lsr	r0, r3, #16
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_BLAST_SPHERE
    cmp	r2, r0
    beq	.L_skip_23
    add	r0, #234
    cmp	r2, r0
    bne	.L_skip_24
.L_skip_23:
    add	r1, r4, #0
    add	r1, #60
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_24
    add	r2, r0, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r3, r8
    and	r2, r3
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_24
    add	r0, r4, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_24
    movs	r1, #1
    mov	sl, r1
.L_skip_24:
    movs	r7, #127
    add	r0, r6, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r2, r8
    and	r0, r2
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    bne	.L_skip_25
    b	.L_skip_17
.L_skip_25:
    add	r0, r4, #0
    add	r0, #60
    ldrb	r2, [r0, #0]
    add	r0, r2, #0
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r5
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_26
    b	.L_skip_17
.L_skip_26:
    add	r0, r4, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    beq	.L_skip_27
    b	.L_skip_17
.L_skip_27:
    b	.L_skip_21
    .ltorg
.L_skip_19:
    ldr	r4, =card_stats
    ldrh	r5, [r5, #36]
    lsl	r3, r5, #17
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_28
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #3
    bne	.L_skip_28
    movs	r3, #1
    mov	sl, r3
.L_skip_28:
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r3, r8
    and	r0, r3
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r3, r1, r0
    ldrh	r1, [r3, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_BLAST_SPHERE
    cmp	r2, r0
    beq	.L_skip_29
    add	r0, #234
    cmp	r2, r0
    bne	.L_skip_30
.L_skip_29:
    add	r1, r3, #0
    add	r1, #60
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_30
    add	r2, r0, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r4
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_30
    add	r0, r3, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_30
    movs	r3, #1
    mov	sl, r3
.L_skip_30:
    movs	r7, #127
    add	r0, r6, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r2, r8
    and	r0, r2
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip_17
    add	r0, r4, #0
    add	r0, #60
    ldrb	r2, [r0, #0]
    add	r0, r2, #0
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r5
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_17
    add	r0, r4, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bne	.L_skip_17
    movs	r3, #1
    mov	sl, r3
.L_skip_17:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_10
.L_skip_21:
    add	r0, r6, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    movs	r5, #1
    add	r0, r5, #0
    ldr	r1, [sp, #4]
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r1, =0x00008001
.L_skip_31:
    add	r4, r6, #0
    add	r0, r1, #0
    add	r1, r4, #0
    bl	F_08022084
    add	r0, r5, #0
    ldr	r2, [sp, #4]
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r1, #59
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r1, =0x0000803B
.L_skip_32:
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #31
    bl	DrawDialogueNumber
    add	r0, r6, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r6, #0
    movs	r1, #1
    mov	r2, sp
    bl	F_0802F73C
.L_skip_10:
    movs	r3, #1
    add	r9, r3
    mov	r6, r9
    cmp	r6, #10
    bgt	.L_skip_33
    b	.L_loop_3
.L_skip_33:
    ldr	r0, [sp, #12]
    str	r0, [sp, #8]
    cmp	r0, #1
    bgt	.L_skip_34
    b	.L_loop_4
.L_skip_34:
    movs	r0, #10
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    bl	F_0802F9C4
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
