.file "_F_0803CA6C.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #64
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x00008040
.L_skip:
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008001
.L_skip_2:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
