.file "_F_0808973C.S"
.thumb
F_0808973C:
    push	{r4, lr}
    ldr	r1, =UnkRam_02028210
    ldrh	r2, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r2, #96
    bgt	.L_skip_2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r2, #128
    ble	.L_return
.L_skip_2:
    ldr	r4, =UnkRam_02028218
    ldr	r1, =0x00900001
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080E487C
    ldr	r1, =0x009000DF
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080E487C
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    bl	F_080E46C0
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
