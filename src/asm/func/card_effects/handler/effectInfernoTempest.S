.file "effectInfernoTempest.S"
.thumb
EffectInfernoTempest:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    bl	CleanupCardActions
    movs	r7, #0
.L_loop_3:
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r2
    mov	r2, r9
    mul	r2, r7
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    mov	sl, r1
    cmp	r4, r0
    bge	.L_skip_20
    mov	r8, sl
    mov	r9, r2
    add	r5, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r4, r1
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_21
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_21:
    add	r4, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_20:
    movs	r4, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r1, r7, #0
    mul	r1, r2
    mov	r3, sl
    add	r0, r1, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_22
    ldr	r5, =PlayerDuelData
    mov	r8, r1
    ldr	r0, =card_stats
    mov	sl, r0
    add	r1, r1, r5
    mov	r9, r1
.L_loop_2:
    mov	r2, r8
    add	r0, r4, r2
    ldr	r3, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r5, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_23
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_23:
    add	r4, #1
    mov	r1, r9
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_22:
    add	r7, #1
    cmp	r7, #1
    bgt	.L_skip_24
    b	.L_loop_3
.L_skip_24:
    bl	ProcessCardActions
    movs	r7, #0
.L_loop_4:
    movs	r0, #36
    cmp	r7, #0
    beq	.L_skip_25
    ldr	r0, =0x00008024
.L_skip_25:
    bl	F_080220D4
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_4
.L_skip_19:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
