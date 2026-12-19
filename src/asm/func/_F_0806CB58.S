.file "_F_0806CB58.S"
.thumb
F_0806CB58:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    str	r2, [sp, #0]
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r3, =card_number_to_id
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r5, r0, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5518
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x000011EA
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #207
    cmp	r1, r0
    ble	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #12
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_7
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_BALLOON_LIZARD
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #226
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #175
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_BIG_CORE
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #23
.L_skip_16:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_B_E_S_CRYSTAL_CORE
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_7
    .ltorg
.L_skip_9:
    movs	r0, #128
    and	r0, r6
    movs	r2, #66
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r2, =0x00008042
.L_skip_20:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	F_08022084
    b	.L_skip_14
    .ltorg
.L_skip_17:
    movs	r0, #63
    cmp	r5, #0
    beq	.L_skip_21
    ldr	r0, =0x0000803F
.L_skip_21:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r1, #59
    cmp	r5, #0
    beq	.L_skip_23
    ldr	r1, =0x0000803B
.L_skip_23:
    lsl	r0, r6, #16
    lsr	r4, r0, #16
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #63
    cmp	r5, #0
    beq	.L_skip_24
    ldr	r0, =0x0000803F
.L_skip_24:
    add	r1, r4, #0
.L_skip_22:
    movs	r2, #3
    bl	DrawDialogueNumber
    b	.L_skip_14
    .ltorg
.L_skip_2:
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #59
    cmp	r3, #0
    beq	.L_skip_25
    ldr	r0, =0x0000803B
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r0, #60
    cmp	r5, #0
    beq	.L_skip_25
    ldr	r0, =0x0000803C
.L_skip_25:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    movs	r2, #14
    bl	DrawDialogueNumber
    b	.L_skip_14
    .ltorg
.L_skip_7:
    add	r0, r6, #0
    bl	F_08018794
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #128
    and	r0, r6
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r2, =0x0000803C
.L_skip_26:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
.L_skip_14:
    movs	r0, #16
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_27
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    mov	r8, r0
    movs	r7, #5
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldr	r1, =card_number_to_id
    mov	sl, r1
.L_loop:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r7, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_28
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, r9
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_28
    add	r0, r4, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_28
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =CARD_CARD_OF_SAFE_RETURN
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_28
    mov	r1, r8
    lsl	r0, r1, #31
    movs	r1, #134
    lsl	r1, r1, #21
    orr	r4, r1
    orr	r0, r4
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    bl	F_080234F4
.L_skip_28:
    add	r7, #1
    cmp	r7, #9
    ble	.L_loop
.L_skip_27:
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r4, r0, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip_29
    movs	r0, #59
    cmp	r4, #0
    beq	.L_skip_30
    ldr	r0, =0x0000803B
.L_skip_30:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    movs	r2, #19
    bl	DrawDialogueNumber
.L_skip_29:
    add	r0, r6, #0
    bl	F_08015C40
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r0, [sp, #0]
    cmp	r0, #2
    beq	.L_skip_31
    movs	r0, #128
    and	r0, r6
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r2, =0x0000803B
.L_skip_32:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #19
    bl	DrawDialogueNumber
.L_skip_31:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
