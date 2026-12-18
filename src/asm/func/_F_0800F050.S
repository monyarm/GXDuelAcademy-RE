.file "_F_0800F050.S"
.thumb
F_0800F050:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    movs	r0, #0
    str	r0, [sp, #8]
    ldr	r1, =PlayerDuelData
    str	r1, [sp, #12]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    ldr	r2, [sp, #8]
    lsl	r5, r2, #1
    add	r0, r5, r4
    mov	r8, r0
    add	r0, r0, r6
    ldr	r1, [sp, #12]
    add	r1, #64
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    lsr	r2, r1, #8
    movs	r0, #15
    mov	sl, r0
    movs	r0, #15
    and	r2, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	ip, r1
    ldr	r1, [sp, #4]
    cmp	r2, r1
    bne	.L_skip_2
    lsr	r0, r3, #28
    sub	r0, #1
    mov	r2, sl
    and	r0, r2
    movs	r1, #16
    neg	r1, r1
    mov	r2, r9
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #0]
    ldr	r3, [sp, #8]
    add	r0, r5, #2
    add	r5, r0, r4
    mov	r4, r8
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    cmp	r3, r1
    bge	.L_skip_3
.L_loop:
    add	r2, r4, r6
    ldr	r1, [sp, #12]
    add	r1, #64
    add	r2, r2, r1
    add	r0, r5, r6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    add	r5, #2
    add	r4, #2
    add	r3, #1
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r3, r0
    blt	.L_loop
.L_skip_3:
    mov	r2, ip
    cmp	r2, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, [sp, #12]
    add	r1, r2, r0
    add	r3, r1, #0
    add	r3, #60
    ldrb	r0, [r3, #0]
    ldr	r2, [sp, #0]
    cmp	r0, r2
    bne	.L_skip
    movs	r0, #255
    strb	r0, [r3, #0]
    add	r1, #61
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip
    .ltorg
.L_skip_2:
    ldr	r0, [sp, #8]
    add	r0, #1
    str	r0, [sp, #8]
.L_skip:
    movs	r1, #127
    ldr	r2, [sp, #0]
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r4, r0, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r6, r0, #0
    mul	r6, r1
    add	r0, r4, r6
    ldr	r1, [sp, #12]
    add	r0, r0, r1
    add	r7, r0, #0
    add	r7, #62
    ldrb	r2, [r7, #0]
    mov	r9, r2
    mov	r0, r9
    lsl	r3, r0, #28
    lsr	r0, r3, #28
    ldr	r1, [sp, #8]
    cmp	r1, r0
    blt	.L_loop_2
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
