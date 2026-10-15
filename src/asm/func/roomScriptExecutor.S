.file "roomScriptExecutor.S"
.thumb
RoomScriptExecutor:
    push	{r4, r5, r6, lr}
    ldr	r3, =RoomState
    ldr	r4, [r3, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
    movs	r0, #128
    lsl	r0, r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r6, =table_17D6F98
    add	r5, r3, #0
.L_loop:
    lsl	r1, r2, #21
    lsr	r1, r1, #19
    add	r1, r1, r6
    add	r0, r4, #2
    ldr	r1, [r1, #0]
    bl	CallFunctionBxR1
    ldrb	r4, [r4, #1]
    lsr	r1, r4, #4
    lsl	r1, r1, #1
    ldr	r0, [r5, #12]
    add	r0, r0, r1
    str	r0, [r5, #12]
    add	r4, r0, #0
    ldr	r2, [r4, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
