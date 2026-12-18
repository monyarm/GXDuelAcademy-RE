.file "_F_08077414.S"
.thumb
F_08077414:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r6, r0, #0
    mov	r0, sp
    add	r1, r6, #0
    ldmia	r1!, {r2, r3, r4}
    stmia	r0!, {r2, r3, r4}
    ldmia	r1!, {r2, r3, r4}
    stmia	r0!, {r2, r3, r4}
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r7, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r3, r8
    mov	sl, r3
    ldr	r4, =card_number_to_id
    mov	r9, r4
    movs	r5, #0
.L_loop:
    movs	r4, #1
    ldr	r0, =ai_group_chain_responses
    add	r0, r5, r0
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SEVEN_TOOLS_OF_THE_BANDIT
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #46
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r4, #0
    mov	r0, sl
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bls	.L_skip_5
    b	.L_skip_6
.L_skip_4:
    movs	r4, #0
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BURNING_LAND
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #13
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x00001102
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #160
    lsl	r0, r0, #5
    b	.L_skip_10
.L_skip_8:
    ldr	r0, =CARD_THE_FIRST_SARCOPHAGUS
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =0x00001468
.L_skip_10:
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_5
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_PYRAMID_OF_LIGHT
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_7:
    movs	r4, #1
.L_skip_5:
    cmp	r4, #0
    beq	.L_skip_12
.L_skip_6:
    ldr	r2, =ai_group_chain_responses
    add	r0, r5, r2
    ldrh	r2, [r0, #0]
    mov	r0, sp
    add	r1, r6, #0
    bl	F_08077078
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    movs	r0, #1
    b	.L_skip_13
    .ltorg
.L_skip_12:
    add	r5, #2
    add	r7, #1
    cmp	r7, #13
    bls	.L_loop
.L_skip_2:
    movs	r0, #0
.L_skip_13:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
