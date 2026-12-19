.file "effectChainDisappearance.S"
.thumb
EffectChainDisappearance:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r2, [r5, #4]
    movs	r3, #127
    and	r3, r2
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    mov	r8, r0
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    movs	r0, #8
    ldrb	r7, [r5, #2]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    bl	CleanupCardActions
    ldrh	r0, [r5, #4]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #66
    orr	r1, r2
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    movs	r6, #0
    ldr	r7, [sp, #0]
    add	r3, r7, #0
    mul	r3, r4
    mov	r0, r9
    add	r2, r3, r0
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_4
    mov	sl, r3
    add	r7, r2, #0
.L_loop:
    mov	r1, sl
    add	r0, r6, r1
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    mov	r1, r8
    bl	F_080DD6D0
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
.L_skip_5:
    add	r6, #1
    ldrb	r2, [r7, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip_4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    ldr	r7, [sp, #0]
    add	r2, r7, #0
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r7, [r3, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_6
    add	r7, r1, #0
    mov	sl, r2
    mov	r9, r3
.L_loop_2:
    mov	r1, sl
    add	r0, r6, r1
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    mov	r1, r8
    bl	F_080DD6D0
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
.L_skip_7:
    add	r6, #1
    mov	r4, r9
    ldrh	r4, [r4, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_6:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    ldr	r7, [sp, #0]
    add	r1, r7, #0
    mul	r1, r3
    ldr	r0, =PlayerDuelData
    add	r2, r1, r0
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_8
    ldr	r7, =PlayerDuelData
    mov	sl, r1
    mov	r9, r2
.L_loop_3:
    mov	r1, sl
    add	r0, r6, r1
    ldr	r2, =PlayerDuelData_unk_29A4_0
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    mov	r1, r8
    bl	F_080DD6D0
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
.L_skip_9:
    add	r6, #1
    mov	r4, r9
    ldrh	r4, [r4, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_8:
    bl	ProcessCardActions
    mov	r0, r8
    bl	F_080DD52C
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #36
    ldr	r7, [sp, #0]
    cmp	r7, #0
    beq	.L_skip_10
    ldr	r0, =0x00008024
.L_skip_10:
    bl	F_080220D4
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
