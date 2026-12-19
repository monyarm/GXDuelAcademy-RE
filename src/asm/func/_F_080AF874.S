.file "_F_080AF874.S"
.thumb
F_080AF874:
    push	{r4, r5, r6, lr}
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_18D8_0
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #128
    lsl	r1, r1, #5
    add	r4, r2, r1
    movs	r1, #192
    lsl	r1, r1, #4
    add	r0, r2, r1
    movs	r1, #128
    bl	FastClearMemory
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #4
    add	r4, r2, r0
    movs	r1, #160
    lsl	r1, r1, #5
    add	r0, r2, r1
    movs	r1, #128
    bl	FastClearMemory
.L_skip_2:
    movs	r3, #0
    ldr	r6, =SysState
    movs	r0, #129
    lsl	r0, r0, #1
    add	r5, r0, #0
    ldr	r1, =0x0000044C
    add	r2, r4, r1
    ldr	r0, =0x0000040C
    add	r1, r4, r0
.L_loop:
    add	r0, r3, #0
    add	r0, #194
    strh	r0, [r1, #0]
    add	r0, r3, r5
    strh	r0, [r2, #0]
    add	r2, #2
    add	r1, #2
    add	r3, #1
    cmp	r3, #24
    ble	.L_loop
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r6, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
