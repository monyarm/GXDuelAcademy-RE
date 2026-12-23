.file "handleWinCondition.S"
.thumb
HandleWinCondition:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    mov	sl, r2
    ldr	r7, =Duelist
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r7, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    add	r6, r7, #0
    ldr	r3, =0x0000562F
    add	r5, r6, r3
    movs	r0, #31
    mov	r9, r0
    mov	r1, r9
    ldrb	r2, [r5, #0]
    and	r1, r2
    movs	r3, #96
    mov	r8, r3
    mov	r0, r8
    orr	r1, r0
    strb	r1, [r5, #0]
    movs	r0, #29
    neg	r0, r0
    ldr	r2, =SysState + SysState_duel_kind + 0x1
    ldrb	r2, [r2, #0]
    and	r0, r2
    ldr	r3, =SysState + SysState_duel_kind + 0x1
    strb	r0, [r3, #0]
    ldr	r3, [r6, #0]
    cmp	r3, #0
    beq	.L_skip_3
    ldr	r2, =DUELIST_SIZE
    add	r0, r6, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    ldr	r0, =DUELIST_SIZE
    add	r4, r6, r0
    ldr	r0, [r4, #0]
    cmp	r3, r0
    bls	.L_skip_5
    mov	r2, r9
    and	r1, r2
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r5, #0]
.L_skip_5:
    ldr	r2, [r6, #0]
    ldr	r3, [r4, #0]
    cmp	r2, r3
    bcs	.L_skip_6
    mov	r0, r9
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_6:
    cmp	r2, #0
    bne	.L_skip_7
    cmp	r3, #0
    bne	.L_skip_7
    mov	r0, r9
    ldrb	r2, [r5, #0]
    and	r0, r2
    mov	r3, r8
    orr	r0, r3
    strb	r0, [r5, #0]
.L_skip_7:
    ldr	r0, =0x00005628
    add	r1, r7, r0
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =SysState_duel_kind + 0x1
    add	r2, sl
    movs	r0, #29
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
    b	.L_skip_8
    .ltorg
.L_skip_4:
    ldr	r0, =0x00002AA4
    add	r7, r6, r0
    movs	r2, #1
    mov	sl, r2
    mov	r0, sl
    ldrb	r3, [r7, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r0, =0x000055AC
    add	r0, r0, r6
    mov	r8, r0
    mov	r0, sl
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_10
    mov	r3, r9
    and	r1, r3
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r5, #0]
.L_skip_9:
    ldr	r0, =0x000055AC
    add	r1, r6, r0
    mov	r0, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    mov	r0, r9
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_11:
    ldr	r2, =0x00005628
    add	r1, r6, r2
    movs	r0, #64
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #29
    neg	r0, r0
    ldr	r1, =SysState + SysState_duel_kind + 0x1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    ldr	r2, =SysState + SysState_duel_kind + 0x1
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
    bl	CheckExodiaPieces
    movs	r1, #1
    and	r1, r0
    lsl	r1, r1, #1
    movs	r4, #3
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r7, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #0]
    movs	r0, #1
    bl	CheckExodiaPieces
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #1
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r4, r2
    orr	r4, r0
    mov	r3, r8
    strb	r4, [r3, #0]
    movs	r2, #2
    add	r0, r2, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    add	r0, r4, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_14
.L_skip_13:
    and	r4, r2
    cmp	r4, #0
    bne	.L_skip_15
    mov	r0, r9
    ldrb	r3, [r5, #0]
    and	r0, r3
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_15:
    add	r0, r2, #0
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_16
    mov	r0, r9
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_16:
    ldr	r2, =0x00005628
    add	r1, r6, r2
    movs	r0, #64
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #29
    neg	r0, r0
    ldr	r1, =SysState + SysState_duel_kind + 0x1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    ldr	r2, =SysState + SysState_duel_kind + 0x1
    b	.L_skip_12
    .ltorg
.L_skip_14:
    movs	r0, #0
    bl	CheckBoardDestinyFiveCards
    movs	r1, #1
    and	r1, r0
    lsl	r1, r1, #2
    movs	r4, #5
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r7, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #0]
    movs	r0, #1
    bl	CheckBoardDestinyFiveCards
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #2
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r4, r2
    orr	r4, r0
    mov	r3, r8
    strb	r4, [r3, #0]
    movs	r2, #4
    add	r0, r2, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    add	r0, r4, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_18
.L_skip_17:
    and	r4, r2
    cmp	r4, #0
    bne	.L_skip_19
    mov	r0, r9
    ldrb	r3, [r5, #0]
    and	r0, r3
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_19:
    add	r0, r2, #0
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_20
    mov	r0, r9
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_20:
    ldr	r2, =0x00005628
    add	r1, r6, r2
    movs	r0, #64
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #29
    neg	r0, r0
    ldr	r1, =SysState + SysState_duel_kind + 0x1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    ldr	r2, =SysState + SysState_duel_kind + 0x1
    b	.L_skip_12
    .ltorg
.L_skip_18:
    ldr	r3, =0x00002AEF
    add	r4, r6, r3
    ldrb	r0, [r4, #0]
    lsr	r1, r0, #4
    ldr	r2, =0x00002AF0
    add	r3, r6, r2
    mov	r0, sl
    ldrb	r2, [r3, #0]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #20
    beq	.L_skip_21
    ldr	r1, =0x000055F7
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, =0x000055F8
    add	r1, r6, r0
    mov	r0, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #20
    bne	.L_skip_22
.L_skip_21:
    ldr	r1, =0x000055F7
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, =0x000055F8
    add	r1, r6, r0
    mov	r0, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #19
    bhi	.L_skip_23
    mov	r0, r9
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_23:
    ldrb	r4, [r4, #0]
    lsr	r1, r4, #4
    mov	r0, sl
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #19
    bhi	.L_skip_24
    mov	r0, r9
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_24:
    ldr	r3, =0x00005628
    add	r1, r6, r3
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =SysState
    ldr	r3, =SysState_duel_kind + 0x1
    add	r2, r2, r3
    movs	r0, #29
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #20
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    bl	CheckDuelPhaseValid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [r6, #4]
    cmp	r0, #0
    bne	.L_skip_25
    mov	r0, r9
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r3, =0x00005628
    add	r0, r6, r3
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #29
    neg	r0, r0
    ldr	r3, =SysState + SysState_duel_kind + 0x1
    ldrb	r3, [r3, #0]
    and	r0, r3
    movs	r1, #24
    orr	r0, r1
    ldr	r1, =SysState + SysState_duel_kind + 0x1
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_25:
    ldr	r2, =0x00002B0C
    add	r0, r6, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r3, =0x0000562F
    add	r2, r6, r3
    movs	r0, #31
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x00005628
    add	r1, r6, r2
    movs	r0, #64
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_kind + 0x1
    add	r2, r2, r0
    movs	r0, #29
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #24
.L_skip_8:
    orr	r0, r1
.L_skip_12:
    strb	r0, [r2, #0]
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
