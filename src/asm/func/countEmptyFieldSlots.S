.file "countEmptyFieldSlots.S"
.thumb
CountEmptyFieldSlots:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    movs	r5, #0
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
    movs	r6, #1
    ldr	r7, =0x00002AEA
    add	r3, r3, r7
.L_loop:
    add	r1, r6, #0
    lsl	r1, r4
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    bne	.L_skip
    ldrb	r7, [r3, #0]
    lsl	r0, r7, #27
    lsr	r0, r0, #27
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r5, #1
.L_skip:
    add	r2, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r0, r5, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
