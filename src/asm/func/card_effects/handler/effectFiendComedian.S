.file "effectFiendComedian.S"
.thumb
EffectFiendComedian:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    lsr	r0, r3, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r7, =PlayerDuelData
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r0, r8
    mul	r0, r1
    add	r0, r0, r7
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r6, r0, #25
    bl	CleanupCardActions
    ldr	r1, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    movs	r4, #0
    cmp	r4, r6
    bge	.L_skip_8
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r7, r7, r2
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #2
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r4, #0
    cmp	r4, r6
    bge	.L_skip_8
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_8
    add	r3, r7, #0
    mov	r7, r8
.L_loop_2:
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r4, r0
    ldr	r2, =0x000028A4
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #1
    str	r3, [sp, #0]
    bl	SendCardToGraveyard
    add	r4, #1
    ldr	r3, [sp, #0]
    cmp	r4, r6
    bge	.L_skip_8
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_8:
    bl	ProcessCardActions
    movs	r0, #10
    b	.L_skip_6
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_6:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
