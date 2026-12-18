.file "_F_080E592C.S"
.thumb
F_080E592C:
    push	{r4, lr}
    add	r4, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =BaseMemoryAddr
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r3, r1, r2
    ldrh	r2, [r3, #4]
    lsl	r1, r2, #21
    lsr	r0, r1, #24
    cmp	r0, r4
    ble	.L_skip
    sub	r0, r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #21
    ldr	r1, =0xFFFFF807
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #4]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0xFFFFF807
    and	r0, r2
    strh	r0, [r3, #4]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
