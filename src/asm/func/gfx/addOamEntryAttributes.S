.file "addOamEntryAttributes.S"
.thumb
AddOamEntryAttributes:
    push	{r4, lr}
    add	r2, r0, #0
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldr	r3, [r4, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r3, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #128
    beq	.L_return
    lsl	r1, r1, #3
    add	r1, r1, r3
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #0]
    add	r2, #2
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #2]
    ldrh	r0, [r2, #2]
    strh	r0, [r1, #4]
    ldr	r0, [r4, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
