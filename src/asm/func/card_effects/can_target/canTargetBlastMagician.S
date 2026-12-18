.file "canTargetBlastMagician.S"
.thumb
CanTargetBlastMagician:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r4, #127
    add	r0, r1, #0
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    mov	ip, r0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r7
    add	r2, r2, r0
    add	r1, r2, r5
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r3, r5, #0
    add	r3, #40
    add	r3, r2, r3
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #59
    movs	r0, #175
    lsl	r0, r0, #2
    ldrb	r1, [r1, #0]
    mul	r1, r0
    ldr	r0, [r3, #0]
    cmp	r0, r1
    bhi	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
