.file "sendLinkRecord.S"
.thumb
SendLinkRecord:
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    ldr	r0, =SysState
    movs	r2, #224
    lsl	r2, r2, #1
    add	r4, r0, r2
    ldr	r0, [r4, #0]
    ldr	r5, =0x0000083C
    add	r0, r0, r5
    movs	r2, #14
    bl	LoadDataInWordChuncks
    ldr	r1, [r4, #0]
    add	r1, r1, r5
    ldr	r0, =0x0000F0FF
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r4, #0]
    add	r1, r0, r5
    ldr	r6, =0x0000049E
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r4, #0]
    add	r0, r0, r5
    movs	r1, #14
    bl	StartLinkTransfer
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, [r4, #0]
    movs	r2, #224
    lsl	r2, r2, #2
    add	r0, r1, r2
    add	r1, r1, r5
    movs	r2, #14
    bl	LoadDataInWordChuncks
    ldr	r0, [r4, #0]
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, [r4, #0]
    add	r1, r1, r6
    movs	r0, #15
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
