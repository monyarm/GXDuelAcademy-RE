.file "_F_08011074.S"
.thumb
F_08011074:
    push	{r4, r5, r6, lr}
    add	r6, r1, #0
    movs	r5, #1
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r3, r0, #0
    mul	r3, r1
    add	r3, r3, r2
    movs	r1, #11
    mul	r0, r1
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r2, r2, r1
    add	r2, r0, r2
    ldr	r0, =0x00002AEA
    add	r3, r3, r0
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    bne	.L_skip
    add	r0, r6, #0
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    asr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r5, r5, #1
    add	r2, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
