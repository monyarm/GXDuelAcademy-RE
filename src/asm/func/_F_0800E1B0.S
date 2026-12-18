.file "_F_0800E1B0.S"
.thumb
F_0800E1B0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    str	r0, [sp, #0]
    add	r7, r1, #0
    ldr	r2, =PlayerDuelData
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    ldr	r3, [sp, #0]
    mul	r1, r3
    add	r5, r0, r1
    add	r6, r5, r2
    ldrh	r1, [r6, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    mov	sl, r3
    and	r0, r3
    add	r3, r6, #0
    add	r3, #48
    movs	r1, #31
    mov	r8, r1
    lsr	r0, r0, #20
    mov	ip, r0
    movs	r0, #32
    neg	r0, r0
    mov	r9, r0
    mov	r1, r9
    ldrb	r0, [r3, #0]
    and	r1, r0
    mov	r0, ip
    orr	r1, r0
    strb	r1, [r3, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    mov	ip, r2
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    bne	.L_skip_2
    movs	r0, #31
    and	r1, r0
    strb	r1, [r3, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #31
    and	r1, r0
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r3, #0]
    b	.L_skip_3
.L_skip_2:
    mov	r2, ip
    add	r2, #40
    add	r2, r5, r2
    ldr	r1, [r4, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r2, #0]
    mov	r2, ip
    add	r2, #44
    add	r2, r5, r2
    ldr	r1, [r4, #0]
    ldr	r0, =0x000001FF
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r2, #0]
    ldr	r0, [r4, #0]
    mov	r1, sl
    and	r0, r1
    lsr	r0, r0, #20
    mov	r2, r8
    and	r0, r2
    mov	r1, r9
    ldrb	r2, [r3, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #224
    ldrb	r2, [r4, #3]
    and	r0, r2
    movs	r2, #31
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    ldr	r1, [r4, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    add	r2, r6, #0
    add	r2, #49
    lsr	r1, r1, #25
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_3:
    lsl	r1, r7, #2
    add	r1, r1, r7
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, [sp, #0]
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #96
    add	r0, r1, r0
    movs	r2, #0
    str	r2, [r0, #0]
    mov	r0, ip
    add	r0, #100
    add	r0, r1, r0
    str	r2, [r0, #0]
    mov	r0, ip
    add	r0, #104
    add	r0, r1, r0
    str	r2, [r0, #0]
    mov	r0, ip
    add	r0, #108
    add	r1, r1, r0
    str	r2, [r1, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
