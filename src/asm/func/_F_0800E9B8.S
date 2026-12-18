.file "_F_0800E9B8.S"
.thumb
F_0800E9B8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    lsl	r3, r3, #16
    lsr	r2, r3, #16
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r1, #127
    mov	sl, r1
    add	r1, r5, #0
    mov	r7, sl
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    str	r0, [sp, #0]
    movs	r0, #128
    mov	r9, r0
    add	r0, r5, #0
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r4, r0, #0
    mul	r4, r3
    ldr	r7, [sp, #0]
    add	r0, r7, r4
    add	r0, r8
    mov	ip, r0
    add	r0, #60
    strb	r2, [r0, #0]
    add	r0, #1
    strb	r6, [r0, #0]
    mov	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    mov	r3, ip
    add	r3, #62
    ldrb	r0, [r3, #0]
    lsl	r1, r0, #28
    lsr	r0, r1, #28
    cmp	r0, #15
    bhi	.L_skip_3
    lsr	r1, r1, #27
    ldr	r7, [sp, #0]
    add	r1, r1, r7
    add	r1, r1, r4
    mov	r0, r8
    add	r0, #64
    add	r1, r1, r0
    lsl	r2, r2, #24
    b	.L_skip_4
    .ltorg
.L_skip_2:
    add	r1, r2, #0
    mov	r0, sl
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r4, r0, #4
    add	r0, r2, #0
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r2, r0, #0
    mul	r2, r3
    add	r0, r4, r2
    add	r0, r8
    add	r3, r0, #0
    add	r3, #62
    ldrb	r7, [r3, #0]
    lsl	r1, r7, #28
    lsr	r0, r1, #28
    cmp	r0, #15
    bhi	.L_skip_3
    lsr	r1, r1, #27
    add	r1, r1, r4
    add	r1, r1, r2
    mov	r0, r8
    add	r0, #64
    add	r1, r1, r0
    lsl	r2, r5, #24
.L_skip_4:
    lsr	r2, r2, #24
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    orr	r2, r0
    strh	r2, [r1, #0]
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
