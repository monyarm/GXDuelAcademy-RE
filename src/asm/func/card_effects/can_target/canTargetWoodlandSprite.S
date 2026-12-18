.file "canTargetWoodlandSprite.S"
.thumb
CanTargetWoodlandSprite:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    mov	r0, r8
    lsl	r3, r0, #1
    lsr	r1, r4, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r1, r3, r1
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r2, r9
    add	r2, #64
    add	r1, r1, r2
    ldrb	r6, [r1, #0]
    lsr	r1, r4, #24
    mov	r0, ip
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r3, r3, r0
    lsr	r0, r4, #24
    and	r5, r0
    lsl	r0, r5, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r3, r3, r0
    add	r3, r3, r2
    ldrh	r3, [r3, #0]
    lsr	r1, r3, #8
    movs	r0, #15
    and	r1, r0
    cmp	r1, #2
    bgt	.L_skip_2
    cmp	r1, #1
    blt	.L_skip_2
    cmp	sl, r6
    bne	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
.L_skip_2:
    movs	r1, #1
    add	r8, r1
.L_skip:
    ldr	r0, [sp, #0]
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #23
    lsr	r1, r4, #24
    movs	r0, #127
    mov	ip, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r8, r0
    blt	.L_loop
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
