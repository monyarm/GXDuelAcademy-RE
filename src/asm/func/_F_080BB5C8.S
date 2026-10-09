.file "_F_080BB5C8.S"
.thumb
    push	{r4, lr}
    ldr	r1, =D_097F0BB4
    ldr	r0, =0x03000040
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r0, r2
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #24
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    .hword 0x2001
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
