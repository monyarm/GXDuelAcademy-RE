.file "interactionStateAllocInit.S"
.thumb
InteractionStateAllocInit:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r2, #0
    add	r5, r3, #0
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r4, [r0, #0]
    add	r1, #4
    movs	r0, #0
    movs	r2, #128
    bl	F_08001DCC
    movs	r1, #169
    lsl	r1, r1, #3
    add	r0, r4, #0
    bl	CallsFastClearMemory
    movs	r0, #150
    lsl	r0, r0, #1
    strh	r0, [r4, #18]
    strh	r0, [r4, #20]
    strh	r5, [r4, #28]
    movs	r0, #168
    lsl	r0, r0, #3
    add	r4, r4, r0
    str	r6, [r4, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
