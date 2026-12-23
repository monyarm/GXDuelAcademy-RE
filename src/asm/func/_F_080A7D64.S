.file "_F_080A7D64.S"
.thumb
F_080A7D64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    movs	r0, #161
    lsl	r0, r0, #3
    add	r4, r6, r0
    ldr	r5, =SysState
    movs	r1, #234
    lsl	r1, r1, #1
    add	r0, r5, r1
    str	r6, [r0, #0]
    ldr	r1, =0x00001508
    add	r0, r6, #0
    bl	CallsFastClearMemory
    movs	r2, #186
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #1
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r3, #0
    movs	r0, #0
    mov	r8, r0
    movs	r2, #0
    ldr	r1, =0xFFFFF000
    mov	ip, r1
    movs	r7, #96
    movs	r5, #128
    lsl	r5, r5, #1
.L_loop:
    strh	r2, [r4, #0]
    strh	r2, [r4, #2]
    mov	r0, ip
    ldrh	r1, [r4, #8]
    and	r0, r1
    strh	r0, [r4, #8]
    movs	r0, #15
    ldrb	r1, [r4, #9]
    and	r0, r1
    strb	r0, [r4, #9]
    strh	r2, [r4, #10]
    strh	r2, [r4, #12]
    strh	r5, [r4, #14]
    strh	r5, [r4, #16]
    strh	r2, [r4, #18]
    movs	r0, #96
    ldrh	r1, [r4, #20]
    and	r0, r1
    movs	r1, #31
    orr	r0, r1
    mov	r1, r8
    orr	r0, r1
    movs	r1, #31
    and	r0, r1
    orr	r0, r7
    strh	r0, [r4, #20]
    str	r2, [r4, #24]
    add	r4, #28
    add	r3, #1
    cmp	r3, #127
    bls	.L_loop
    movs	r2, #130
    lsl	r2, r2, #1
    add	r0, r6, r2
    bl	ClearSprites
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
