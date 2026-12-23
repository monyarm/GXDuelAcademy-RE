.file "allocateSprite.S"
.thumb
AllocateSprite:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    ldr	r0, =SysState
    movs	r1, #234
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #161
    lsl	r7, r7, #3
    add	r3, r0, r7
    movs	r2, #0
    movs	r0, #1
    ldrh	r1, [r3, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #1
.L_loop:
    add	r3, #28
    add	r2, #1
    cmp	r2, #127
    bgt	.L_skip_2
    add	r0, r1, #0
    ldrh	r7, [r3, #12]
    and	r0, r7
    cmp	r0, #0
    bne	.L_loop
.L_skip_2:
    cmp	r2, #128
    beq	.L_skip
    movs	r2, #0
    strh	r5, [r3, #0]
    strh	r4, [r3, #2]
    strh	r2, [r3, #4]
    strh	r2, [r3, #6]
    ldr	r1, =0x00000FFF
    and	r1, r6
    ldr	r0, =0xFFFFF000
    ldrh	r4, [r3, #8]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r3, #8]
    movs	r0, #15
    ldrb	r7, [r3, #9]
    and	r0, r7
    strb	r0, [r3, #9]
    strh	r2, [r3, #10]
    movs	r0, #1
    strh	r0, [r3, #12]
    add	r0, #255
    strh	r0, [r3, #14]
    strh	r0, [r3, #16]
    strh	r2, [r3, #18]
    strh	r2, [r3, #20]
    str	r2, [r3, #24]
    add	r0, r3, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
