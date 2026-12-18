.file "_F_08010724.S"
.thumb
F_08010724:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    and	r4, r3
    add	r1, #51
    ldrb	r0, [r1, #0]
    lsl	r1, r0, #27
    lsr	r7, r1, #31
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	r8, r0
    cmp	r5, #255
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    mov	r0, r9
    asr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r6, #0
    asr	r0, r7
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #4
    mov	r1, r8
    lsl	r0, r1
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #128
    and	r1, r5
    asr	r1, r1, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    beq	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
