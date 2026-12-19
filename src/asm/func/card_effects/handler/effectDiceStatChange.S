.file "effectDiceStatChange.S"
.thumb
EffectDiceStatChange:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    bl	F_080E5740
    movs	r1, #6
    bl	__modsi3
    add	r0, #1
    mov	r9, r0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r7, [r5, #0]
    lsl	r2, r7, #23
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GRACEFUL_DICE
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_3
    ldrb	r1, [r5, #0]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r8, r0
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r2, #1
    sub	r2, r2, r1
    mov	r8, r2
    add	r1, r0, #0
.L_skip_4:
    movs	r0, #1
    and	r0, r1
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000800B
.L_skip_5:
    mov	r0, r9
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    mov	sl, r1
    mov	r2, r9
    lsl	r2, r2, #4
    mov	r9, r2
.L_loop:
    movs	r0, #11
    mov	r7, r8
    mul	r7, r0
    add	r0, r7, #0
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_6
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, sl
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r3, #4
    add	r2, r4, #0
    mov	r7, r9
    orr	r3, r7
    bl	F_0801A5BC
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x00008003
.L_skip_7:
    add	r1, r4, #0
    add	r0, r2, #0
    bl	F_08022084
.L_skip_6:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
