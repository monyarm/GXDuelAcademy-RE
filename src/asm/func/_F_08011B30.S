.file "_F_08011B30.S"
.thumb
F_08011B30:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r1
    movs	r6, #0
    movs	r5, #1
    mov	r8, r6
    movs	r7, #0
    ldr	r1, =PlayerDuelData
    mov	ip, r1
    movs	r1, #11
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, ip
    movs	r2, #127
    mov	r9, r2
    add	r4, r1, r0
.L_loop:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip
    add	r1, r3, #0
    mov	r0, r9
    and	r1, r0
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, ip
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #27
    cmp	r0, #0
    bge	.L_skip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_skip
    cmp	r5, #0
    beq	.L_skip_2
    cmp	r6, #0
    bne	.L_skip_2
    lsl	r0, r2, #26
    lsr	r0, r0, #31
    mov	r8, r0
.L_skip_2:
    add	r1, r3, #0
    mov	r2, r9
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, ip
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    cmp	r0, r8
    beq	.L_skip_3
    movs	r5, #0
    movs	r6, #0
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r6, #1
.L_skip:
    add	r4, #1
    add	r7, #1
    cmp	r7, #4
    bgt	.L_skip_4
    cmp	r5, #0
    bne	.L_loop
.L_skip_4:
    cmp	r5, #0
    beq	.L_skip_5
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_6
    neg	r0, r6
    b	.L_return
.L_skip_6:
    add	r0, r6, #0
    b	.L_return
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
