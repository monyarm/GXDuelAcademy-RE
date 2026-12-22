.file "_F_080D7584.S"
.thumb
F_080D7584:
    push	{r4, lr}
    sub	sp, #8
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =ShopState
    add	r0, #116
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #22
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    cmp	r4, #PACK_DOROTHY_S_GIFT
    beq	.L_skip
    cmp	r0, #99
    bls	.L_skip_2
    ldr	r0, =0x00500007
    movs	r4, #129
    lsl	r4, r4, #7
    ldr	r2, =0x00001078
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, =0x00500027
    ldr	r2, =0x0000107C
    add	r1, r4, #0
    bl	AddOamEntry
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #1
    str	r0, [sp, #4]
    add	r0, r1, #0
    movs	r1, #49
    movs	r2, #86
    movs	r3, #2
    bl	F_080D72D0
    ldr	r0, =0x00500017
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00001092
    bl	AddOamEntry
    ldr	r0, =0x00500037
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x00001096
    bl	AddOamEntry
.L_skip:
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
