.file "_F_080617EC.S"
.thumb
F_080617EC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r9, r0
    mov	r8, r1
    add	r7, r2, #0
    mov	r0, r8
    bl	F_08061730
    add	r4, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r4, r0
    beq	.L_skip
    movs	r6, #127
    mov	r0, r8
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r2, #128
    mov	r0, r8
    and	r0, r2
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r3, r2, #0
    and	r3, r0
    add	r0, r7, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    ldr	r6, =PlayerDuelData
    cmp	r3, r2
    bne	.L_skip
    ldr	r5, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    lsr	r0, r3, #16
    add	r0, r0, r5
    ldr	r2, =union_partners
    lsl	r1, r4, #3
    add	r1, r1, r2
    ldrh	r0, [r0, #0]
    ldrh	r2, [r1, #2]
    cmp	r0, r2
    beq	.L_skip_2
    lsr	r0, r3, #16
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    ldrh	r1, [r1, #4]
    cmp	r0, r1
    bne	.L_skip
.L_skip_2:
    movs	r3, #127
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r7, #0
    bl	F_0806178C
    cmp	r0, #255
    bne	.L_skip
    mov	r0, r9
    bl	F_08011120
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    beq	.L_skip
    mov	r0, r8
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
