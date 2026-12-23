.file "_F_080ED030.S"
.thumb
F_080ED030:
    push	{r4, lr}
    ldr	r3, =MapCharacterIcons
    ldr	r2, =MapMenu
    movs	r4, #0
.L_loop:
    ldr	r1, [r3, #0]
    ldr	r0, [r2, #0]
    ldrh	r0, [r0, #0]
    add	r0, #128
    strh	r0, [r1, #0]
    ldr	r1, [r3, #0]
    ldr	r0, [r2, #0]
    ldrh	r0, [r0, #2]
    strh	r0, [r1, #2]
    add	r3, #8
    add	r2, #28
    add	r4, #1
    cmp	r4, #6
    bls	.L_loop
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
