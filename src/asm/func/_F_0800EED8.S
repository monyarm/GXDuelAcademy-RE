.file "_F_0800EED8.S"
.thumb
F_0800EED8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    mov	r5, sl
    lsl	r0, r5, #1
    add	r0, r0, r3
    add	r0, r0, r1
    mov	r1, r8
    add	r1, #64
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    lsr	r3, r1, #8
    movs	r0, #15
    and	r3, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	ip, r1
    movs	r5, #0
    cmp	r3, #10
    beq	.L_skip_2
    cmp	r3, #10
    bgt	.L_skip_3
    cmp	r3, #4
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_3:
    cmp	r3, #13
    bne	.L_skip_2
    mov	r0, ip
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r2, r0
    bne	.L_skip_2
    movs	r5, #1
.L_skip_2:
    cmp	r5, #0
    beq	.L_skip_5
.L_skip_4:
    movs	r0, #127
    mov	r1, r9
    and	r0, r1
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r5, r0, #0
    mul	r5, r1
    add	r3, r4, r5
    add	r3, r8
    add	r3, #62
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    mov	r6, sl
    lsl	r2, r6, #1
    add	r0, r2, #2
    add	r7, r0, r4
    add	r4, r2, r4
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    cmp	sl, r1
    bge	.L_skip_6
.L_loop:
    add	r2, r4, r5
    mov	r1, r8
    add	r1, #64
    add	r2, r2, r1
    add	r0, r7, r5
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    add	r7, #2
    add	r4, #2
    add	r6, #1
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop
.L_skip_6:
    mov	r5, ip
    cmp	r5, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    mov	r0, r8
    add	r1, r2, r0
    add	r3, r1, #0
    add	r3, #60
    ldrb	r0, [r3, #0]
    cmp	r0, r9
    bne	.L_skip
    movs	r0, #255
    strb	r0, [r3, #0]
    add	r1, #61
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip
    .ltorg
.L_skip_5:
    movs	r1, #1
    add	sl, r1
.L_skip:
    movs	r6, #127
    mov	r1, r9
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #4
    movs	r2, #128
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r0, r3, r1
    add	r0, r8
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	sl, r0
    bge	.L_return
    b	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
