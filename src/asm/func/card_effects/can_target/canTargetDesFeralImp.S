.file "canTargetDesFeralImp.S"
.thumb
CanTargetDesFeralImp:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r2, #127
    and	r2, r1
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r3, r5
    ldr	r2, [r3, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    and	r0, r4
    movs	r1, #13
    orr	r0, r1
    cmp	r2, r0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
