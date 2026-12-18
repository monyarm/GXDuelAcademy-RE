.file "canTargetThrowstoneUnit.S"
.thumb
CanTargetThrowstoneUnit:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r2, #255
    beq	.L_skip_6
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #23
    lsr	r0, r4, #24
    cmp	r2, r0
    beq	.L_skip_6
    ldr	r6, =PlayerDuelData
    movs	r5, #127
    add	r0, r2, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	ip, r0
    add	r0, r2, #0
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r2, r1, r0
    add	r3, r2, r6
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    add	r3, r6, #0
    add	r3, #44
    add	r3, r2, r3
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r0, r6, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bhi	.L_skip_6
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
