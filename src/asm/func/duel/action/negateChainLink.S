.file "negateChainLink.S"
.thumb
NegateChainLink:
    push	{r4, lr}
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =Duelist
    ldr	r1, =UnkRam_0202787E - Duelist
    add	r0, r0, r1
    movs	r1, #2
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r3, =UnkRam_020214E0
    cmp	r1, #0
    bne	.L_skip_2
.L_skip:
    ldr	r2, =EffectContext
    ldr	r4, =EffectContext_unk_544_0
    add	r0, r2, r4
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #24
    lsr	r0, r1, #25
    ldr	r3, =UnkRam_020214E0
    cmp	r0, #1
    bls	.L_skip_2
    add	r1, r0, #0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r4, #181
    lsl	r4, r4, #2
    add	r1, r2, r4
    add	r1, r0, r1
    movs	r0, #8
    ldrb	r2, [r1, #2]
    orr	r2, r0
    strb	r2, [r1, #2]
    ldrh	r0, [r3, #2]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #16
    orr	r2, r0
    strb	r2, [r1, #2]
.L_skip_2:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
