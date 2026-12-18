.file "conditionAbsorb.S"
.thumb
ConditionAbsorb:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    movs	r0, #0
    str	r0, [sp, #0]
    mov	ip, r0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldr	r2, [sp, #0]
    cmp	r2, #0
    bne	.L_skip_2
    mov	r0, ip
    lsl	r3, r0, #1
    lsr	r1, r5, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r1, r3, r1
    lsr	r2, r5, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r4, r9
    add	r4, #64
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    lsr	r2, r1, #8
    movs	r0, #15
    and	r2, r0
    lsr	r0, r5, #24
    add	r1, r6, #0
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r3, r3, r0
    lsr	r1, r5, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r3, r3, r0
    add	r3, r3, r4
    ldrb	r3, [r3, #0]
    cmp	r2, #6
    bne	.L_skip_3
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r2, r8
    and	r3, r2
    lsl	r0, r3, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    cmp	r6, #5
    bne	.L_skip_3
    movs	r0, #1
    str	r0, [sp, #0]
.L_skip_3:
    movs	r1, #1
    add	ip, r1
.L_skip:
    mov	r2, sl
    ldrh	r2, [r2, #0]
    lsl	r5, r2, #23
    lsr	r1, r5, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    mov	r8, r0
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
    cmp	ip, r0
    blt	.L_loop
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bne	.L_skip_2
    mov	r2, sl
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	F_08011120
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    beq	.L_skip_2
    mov	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r2, r1, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r2, #0
    and	r6, r1
    add	r1, r6, #0
    movs	r2, #14
    bl	F_0800E09C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
