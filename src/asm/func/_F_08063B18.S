.file "_F_08063B18.S"
.thumb
F_08063B18:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r7, #0
    bl	CleanupCardActions
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r4, #0
    movs	r5, #1
.L_loop:
    ldr	r0, =UnkRam_02020C20
    add	r2, r4, r0
    add	r0, r2, #0
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    bge	.L_skip
    ldrb	r3, [r2, #16]
    movs	r1, #127
    add	r2, r3, #0
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #127
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r7, #1
    add	r0, r3, #0
    movs	r2, #1
    add	r1, r6, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip:
    add	r4, #24
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    cmp	r7, #0
    beq	.L_skip_2
    movs	r5, #0
    ldr	r2, =card_number_to_id
    mov	r8, r2
    ldr	r7, =PlayerDuelData
    ldr	r4, =0x00001392
.L_loop_2:
    add	r0, r6, #0
    movs	r1, #5
    add	r2, r5, #0
    bl	F_0800E6A0
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bne	.L_skip_3
    add	r0, r6, #0
    add	r1, r3, #0
    bl	F_0801AAA4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_skip_2:
    bl	ProcessCardActions
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    mov	r7, r8
    ldr	r2, =card_number_to_id
    mov	r9, r2
.L_loop_3:
    movs	r0, #11
    mul	r0, r6
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GIANT_ORC
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip_5
    ldr	r0, =CARD_TOON_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_GOBLIN_ELITE_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_4
.L_skip_5:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_4
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_4
    add	r0, r4, #0
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_0801AAA4
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    add	r1, r4, #0
    ldr	r0, =0x0000803B
    movs	r2, #9
    bl	DrawDialogueNumber
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    movs	r0, #95
    cmp	r6, #0
    beq	.L_skip_7
    ldr	r0, =0x0000805F
.L_skip_7:
    bl	F_080220D4
    movs	r0, #1
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
