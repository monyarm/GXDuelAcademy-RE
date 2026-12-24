.file "_F_080D53B8.S"
.thumb
F_080D53B8:
    push	{r4, r5, r6, r7, lr}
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
    add	r7, r2, #0
    ldr	r0, =PackOpening
    ldr	r3, =0x000017A7
    add	r6, r0, r3
    ldrb	r3, [r6, #0]
    lsr	r1, r3, #1
    ldr	r3, =0x000017A8
    add	r4, r0, r3
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r3, [r4, #0]
    and	r0, r3
    lsl	r0, r0, #7
    orr	r0, r1
    cmp	r0, #2
    beq	.L_skip
    ldr	r0, =0x00440001
    movs	r1, #174
    lsl	r1, r1, #2
    add	r2, r2, r1
    movs	r3, #224
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AddOamEntry
.L_skip:
    ldrb	r6, [r6, #0]
    lsr	r1, r6, #1
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #7
    orr	r0, r1
    cmp	r0, #1
    beq	.L_return
    ldr	r0, =0x00440036
    movs	r1, #174
    lsl	r1, r1, #2
    add	r2, r7, r1
    movs	r3, #224
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #128
    lsl	r3, r3, #5
    movs	r1, #0
    bl	AddFlippedOamEntry
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
