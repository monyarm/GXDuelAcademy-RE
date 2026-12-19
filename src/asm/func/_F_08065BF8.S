.file "_F_08065BF8.S"
.thumb
F_08065BF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r4, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r6, r4, r0
    ldrb	r3, [r6, #0]
    ldr	r1, =0x00005634
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r0, #2
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_8
    .ltorg
.L_skip:
    bl	CleanupCardActions
    movs	r1, #0
    str	r1, [sp, #0]
    mov	r9, r1
.L_loop_2:
    movs	r2, #0
    mov	sl, r2
    mov	r3, r9
    add	r3, #1
    str	r3, [sp, #4]
.L_loop:
    movs	r0, #0
    mov	r8, r0
    movs	r0, #11
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r0, sl
    ldr	r2, =PlayerDuelData
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    add	r6, r0, #0
    add	r6, #51
    ldrb	r2, [r6, #0]
    lsr	r1, r2, #6
    add	r5, r0, #0
    add	r5, #52
    movs	r7, #3
    add	r0, r7, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    add	r1, r4, #0
    sub	r2, r0, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #81
    bl	DrawDialogueNumber
    ldrb	r6, [r6, #0]
    lsr	r1, r6, #6
    add	r0, r7, #0
    ldrb	r5, [r5, #0]
    and	r0, r5
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #1
    bne	.L_skip_11
    movs	r0, #1
    mov	r8, r0
.L_skip_11:
    add	r0, r4, #0
    ldr	r1, =0x00001409
    movs	r2, #1
    movs	r3, #16
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_12
    movs	r1, #1
    mov	r8, r1
.L_skip_12:
    add	r0, r4, #0
    ldr	r1, =0x00001481
    movs	r2, #1
    movs	r3, #16
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_13
    movs	r2, #1
    mov	r8, r2
.L_skip_13:
    add	r0, r4, #0
    ldr	r1, =0x000016CE
    movs	r2, #1
    movs	r3, #16
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_14
    movs	r3, #1
    mov	r8, r3
.L_skip_14:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_15
    add	r0, r4, #0
    movs	r1, #21
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #60
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_17
    ldr	r0, =0x0000803C
.L_skip_17:
    add	r1, r4, #0
    movs	r2, #21
    bl	DrawDialogueNumber
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    bl	F_0801A8A4
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r2, [sp, #0]
    orr	r2, r0
    str	r2, [sp, #0]
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r3, #1
    mov	r8, r3
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r2, r1, r0
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldr	r1, =CARD_MATAZA_THE_ZAPPER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_16
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_16
    movs	r0, #0
    mov	r8, r0
.L_skip_16:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_15
    add	r0, r4, #0
    ldr	r1, =0x00001619
    movs	r2, #1
    movs	r3, #16
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_10
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_10
    add	r0, r4, #0
    movs	r1, #16
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_10:
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_19
.L_skip_15:
    add	r0, r4, #0
    movs	r1, #65
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_19:
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    cmp	r1, #4
    bgt	.L_skip_20
    b	.L_loop
.L_skip_20:
    ldr	r2, [sp, #4]
    mov	r9, r2
    cmp	r2, #1
    bgt	.L_skip_21
    b	.L_loop_2
.L_skip_21:
    bl	ProcessCardActions
    b	.L_skip_22
    .ltorg
.L_skip_3:
    movs	r5, #2
    add	r0, r5, #0
    and	r0, r3
    movs	r1, #13
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r1, =0x0000800D
.L_skip_23:
    add	r0, r1, #0
    bl	F_080220D4
    add	r0, r5, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #14
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r1, =0x0000800E
.L_skip_24:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #0
    mov	r9, r0
.L_loop_3:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r1, r0, r4
    ldr	r3, =0x00002AF0
    add	r2, r1, r3
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #30
    cmp	r0, #0
    bge	.L_skip_25
    ldr	r3, =0x00002AEF
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    movs	r1, #1
    ldrb	r2, [r2, #0]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    movs	r0, #19
    bl	F_08022084
.L_skip_25:
    movs	r0, #1
    add	r9, r0
    mov	r1, r9
    cmp	r1, #1
    ble	.L_loop_3
.L_skip_22:
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005634
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, [pc, #56]
    strb	r3, [r0, #0]
    strb	r3, [r0, #1]
.L_skip_7:
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
.L_skip_5:
    ldr	r0, =0x0000F002
    bl	F_08026E2C
.L_skip_27:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562C
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #1
.L_skip_26:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r6, [sp, #960]
    lsl	r1, r0, #8
    .ltorg
