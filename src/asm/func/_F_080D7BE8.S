.file "_F_080D7BE8.S"
.thumb
F_080D7BE8:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #240
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #239
    bhi	.L_return
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #4
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =ShopState
    add	r0, #118
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #2
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    add	r0, r4, #0
    add	r0, #8
    movs	r1, #139
    lsl	r1, r1, #16
    orr	r0, r1
    add	r2, #184
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AddOamEntry
    b	.L_skip_3
.L_skip_2:
    add	r0, r4, #0
    add	r0, #11
    movs	r1, #139
    lsl	r1, r1, #16
    orr	r0, r1
    add	r2, #184
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	F_080E347C
.L_skip_3:
    movs	r0, #128
    lsl	r5, r0, #16
    add	r0, r4, #0
    orr	r0, r5
    ldr	r6, =0x000040C0
    add	r1, r6, #0
    movs	r2, #128
    bl	AddOamEntry
    add	r0, r4, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #239
    bhi	.L_return
    add	r0, r4, #0
    orr	r0, r5
    ldr	r1, =0x00008080
    movs	r2, #136
    bl	AddOamEntry
    add	r0, r4, #0
    add	r0, #16
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #239
    bhi	.L_return
    orr	r4, r5
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #138
    bl	AddOamEntry
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
