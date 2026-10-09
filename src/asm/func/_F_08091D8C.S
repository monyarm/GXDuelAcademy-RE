.file "_F_08091D8C.S"
.thumb
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =BaseMemoryAddr
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_080910D8
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_08091B90
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
