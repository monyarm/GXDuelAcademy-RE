.file "_F_0800E918.S"
.thumb
F_0800E918:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r7, =PlayerDuelData
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    add	r0, r6, #0
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    add	r0, r1, #0
    add	r0, #60
    strb	r3, [r0, #0]
    add	r1, #61
    mov	r0, ip
    strb	r0, [r1, #0]
    add	r1, r3, #0
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r5, r0, #4
    and	r3, r4
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    mul	r3, r2
    add	r0, r5, r3
    add	r0, r0, r7
    add	r4, r0, #0
    add	r4, #62
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #28
    lsr	r0, r1, #28
    cmp	r0, #15
    bhi	.L_return
    lsr	r1, r1, #27
    add	r1, r1, r5
    add	r1, r1, r3
    add	r0, r7, #0
    add	r0, #64
    add	r1, r1, r0
    lsl	r2, r6, #24
    lsr	r2, r2, #24
    mov	r3, ip
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r2, r0
    strh	r2, [r1, #0]
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
