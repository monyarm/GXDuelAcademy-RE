.file "_F_080E6CAC.S"
.thumb
F_080E6CAC:
    push	{r4, r5, lr}
    add	r2, r0, #0
    add	r3, r1, #0
    cmp	r2, #40
    bls	.L_skip
    movs	r2, #40
.L_skip:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #2
    add	r1, r1, r0
    ldr	r0, =0x000060E4
    add	r5, r1, r0
    ldrh	r4, [r5, #0]
    lsl	r1, r4, #16
    lsr	r0, r1, #19
    add	r0, r0, r3
    ldr	r2, =0x00001FFF
    cmp	r0, r2
    bls	.L_skip_2
    lsr	r0, r1, #19
    sub	r3, r2, r0
.L_skip_2:
    lsr	r1, r1, #19
    add	r1, r1, r3
    lsl	r1, r1, #3
    movs	r0, #7
    and	r0, r4
    orr	r0, r1
    strh	r0, [r5, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #19
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
