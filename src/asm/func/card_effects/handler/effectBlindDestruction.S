.file "effectBlindDestruction.S"
.thumb
EffectBlindDestruction:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r6, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_3
    bl	F_080E5740
    movs	r1, #6
    bl	__modsi3
    add	r5, r0, #1
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000800B
.L_skip_4:
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	F_08022084
    bl	CleanupCardActions
    movs	r3, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_2:
    movs	r7, #0
    add	r1, r3, #1
    mov	r8, r1
.L_loop:
    movs	r0, #11
    mul	r0, r3
    add	r0, r7, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_5
    add	r0, r6, #0
    add	r1, r4, #0
    str	r3, [sp, #0]
    bl	CanTargetChaosEnd
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_5
    movs	r2, #0
    cmp	r5, #1
    blt	.L_skip_6
    cmp	r5, #5
    ble	.L_skip_7
    cmp	r5, #6
    beq	.L_skip_8
    b	.L_skip_6
    .ltorg
.L_skip_7:
    add	r0, r1, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, r5
    bne	.L_skip_6
    b	.L_skip_9
.L_skip_8:
    add	r0, r1, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #5
    bls	.L_skip_6
    movs	r2, #1
.L_skip_6:
    cmp	r2, #0
    beq	.L_skip_5
.L_skip_9:
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    str	r3, [sp, #0]
    bl	SendCardToGraveyard
    ldr	r3, [sp, #0]
.L_skip_5:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    mov	r3, r8
    cmp	r3, #1
    ble	.L_loop_2
    bl	ProcessCardActions
    b	.L_skip_2
.L_skip_3:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    ldr	r3, =0x0000FFFF
    movs	r0, #91
    add	r2, r3, #0
    bl	DrawDialogueText
.L_skip_2:
    movs	r0, #0
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
