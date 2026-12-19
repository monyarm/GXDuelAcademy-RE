.file "_F_080CD23C.S"
.thumb
F_080CD23C:
    push	{r4, lr}
    ldr	r1, =SysState
    ldr	r2, =SysState_unk_212
    add	r0, r1, r2
    movs	r2, #0
    strh	r2, [r0, #0]
    movs	r3, #133
    lsl	r3, r3, #2
    add	r0, r1, r3
    strh	r2, [r0, #0]
    add	r3, r1, #0
    movs	r1, #0
    ldr	r4, =0x00000216
    add	r0, r3, r4
.L_loop:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop
    ldr	r0, =0x00000222
    add	r2, r3, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #7
    neg	r1, r1
    and	r0, r1
    sub	r1, #2
    and	r0, r1
    sub	r1, #8
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #136
    lsl	r2, r2, #2
    add	r1, r3, r2
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
