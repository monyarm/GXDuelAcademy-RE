.file "costFireSorcerer.S"
.thumb
CostFireSorcerer:
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r4, r0, r2
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	F_08026B28
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
