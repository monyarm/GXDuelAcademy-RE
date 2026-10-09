.file "_F_0809DEA8.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #16
    lsr	r2, r3, #31
    lsr	r3, r3, #30
    movs	r0, #1
    and	r3, r0
    ldr	r0, =0x00003FFF
    and	r0, r1
    ldrh	r1, [r4, #2]
    bl	F_080E6CF8
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, lr}
    ldrh	r3, [r0, #2]
    ldr	r2, =BaseMemoryAddr
    ldrh	r4, [r0, #0]
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r0, =0x00004CEC
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip
    add	r0, r3, #0
    bl	F_0809FEE8
    ldr	r1, =0x03001820
    str	r0, [r1, #12]
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    ldrh	r2, [r0, #2]
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bls	.L_skip_2
    add	r0, r2, #0
    bl	F_0809FEE8
    ldr	r1, =0x03001820
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
