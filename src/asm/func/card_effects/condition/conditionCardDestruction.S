.file "conditionCardDestruction.S"
.thumb
ConditionCardDestruction:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    lsr	r1, r5, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    mov	ip, r0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    cmp	r0, #0
    beq	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r4, #0
    lsr	r0, r5, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    mov	r0, ip
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_2
    add	r3, r5, #0
    add	r5, r6, #0
    ldr	r1, =0x00002824
    add	r1, r1, r7
    mov	ip, r1
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r6, r0, #23
.L_loop_2:
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, ip
    lsr	r1, r6, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_loop
    add	r4, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
