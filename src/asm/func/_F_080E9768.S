.file "_F_080E9768.S"
.thumb
F_080E9768:
    push	{r4, r5, r6, lr}
    ldr	r4, =TimedDuelScreen
    add	r0, r4, #0
    movs	r1, #22
    bl	FastClearMemory
    movs	r5, #0
    add	r6, r4, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00005FD4
    add	r4, r0, r1
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    bl	F_080E9738
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
.L_skip:
    add	r4, #4
    add	r5, #1
    cmp	r5, #67
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
