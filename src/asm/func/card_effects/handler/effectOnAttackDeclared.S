.file "effectOnAttackDeclared.S"
.thumb
EffectOnAttackDeclared:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    ldrh	r0, [r6, #4]
    mov	r9, r0
    movs	r1, #128
    mov	sl, r1
    mov	r2, r9
    and	r2, r1
    asr	r2, r2, #7
    movs	r7, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r2, #0
    mul	r0, r3
    add	r1, r1, r0
    str	r1, [sp, #0]
    ldr	r0, =PlayerDuelData
    add	r3, r1, r0
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r2, r1, #24
    mov	r0, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r8, r0
    add	r1, r2, #0
    add	r4, r7, #0
    and	r4, r1
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #27
    lsr	r0, r0, #31
    mov	ip, r0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldrh	r2, [r6, #0]
    lsl	r5, r2, #23
    lsr	r1, r5, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MASK_OF_WEAKNESS
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #215
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #105
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_2
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_SAKURETSU_ARMOR
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #59
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r7, =PlayerDuelData
    movs	r1, #1
    mov	r8, r1
.L_loop:
    ldrb	r2, [r6, #0]
    lsl	r4, r2, #31
    lsr	r0, r4, #31
    mov	r3, r8
    sub	r0, r3, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_10
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_10
    lsr	r0, r4, #31
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_10:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r4, #0
    bne	.L_skip_2
    ldrb	r6, [r6, #0]
    lsl	r2, r6, #31
    lsr	r1, r2, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r8, r0
    bne	.L_skip_2
    mov	r1, ip
    cmp	r1, #0
    beq	.L_skip_2
    lsr	r0, r2, #31
    ldr	r1, =PlayerDuelData
    add	r1, #40
    ldr	r2, [sp, #0]
    add	r1, r2, r1
    ldr	r1, [r1, #0]
    bl	F_0801AD6C
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r4, #0
    bne	.L_skip_2
    ldrb	r3, [r6, #0]
    lsl	r1, r3, #31
    lsr	r0, r1, #31
    movs	r4, #1
    sub	r0, r4, r0
    cmp	r8, r0
    bne	.L_skip_2
    mov	r0, ip
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r1, #31
    lsr	r1, r5, #24
    mov	r2, r9
    movs	r3, #4
    bl	F_0801A5BC
    add	r0, r4, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =0x00008003
.L_skip_12:
    ldrh	r1, [r6, #4]
    add	r0, r2, #0
    bl	F_08022084
    b	.L_skip_2
    .ltorg
.L_skip_7:
    cmp	r4, #0
    bne	.L_skip_2
    ldrb	r6, [r6, #0]
    lsl	r2, r6, #31
    lsr	r1, r2, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r8, r0
    bne	.L_skip_2
    mov	r3, ip
    cmp	r3, #0
    beq	.L_skip_2
    add	r0, r1, #0
    lsr	r2, r5, #24
    mov	r1, r9
    bl	F_080184C0
    b	.L_skip_2
.L_skip_9:
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r7, =PlayerDuelData
    movs	r0, #1
    mov	r8, r0
.L_loop_2:
    ldrb	r1, [r6, #0]
    lsl	r4, r1, #31
    lsr	r0, r4, #31
    mov	r2, r8
    sub	r0, r2, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_13
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_13
    lsr	r0, r4, #31
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_13:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_skip_11:
    bl	ProcessCardActions
.L_skip_2:
    movs	r0, #0
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
