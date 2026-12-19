.file "conditionTokenFeastevil.S"
.thumb
ConditionTokenFeastevil:
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip
    movs	r0, #127
    ldrh	r2, [r2, #4]
    and	r0, r2
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    b	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r6, r0, r1
    movs	r5, #127
    movs	r3, #0
.L_loop_3:
    movs	r2, #0
    add	r1, r3, r6
.L_loop_2:
    add	r0, r5, #0
    ldrb	r7, [r1, #0]
    and	r0, r7
    sub	r0, #100
    cmp	r0, #26
    bls	.L_loop
    add	r1, #1
    add	r2, #1
    cmp	r2, #9
    ble	.L_loop_2
    add	r3, #11
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
