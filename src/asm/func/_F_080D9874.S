.file "_F_080D9874.S"
.thumb
F_080D9874:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r3, =0x000010AA
    lsr	r0, r0, #15
    ldr	r1, =VRAM + 0x1000
    add	r2, r0, r1
    strh	r3, [r2, #0]
    add	r1, r2, #0
    add	r1, #64
    add	r0, r3, #3
    strh	r0, [r1, #0]
    add	r2, #2
    sub	r0, r4, #2
    cmp	r0, #0
    ble	.L_skip
    add	r6, r3, #1
    add	r5, r3, #4
    add	r1, r0, #0
.L_loop:
    strh	r6, [r2, #0]
    add	r0, r2, #0
    add	r0, #64
    strh	r5, [r0, #0]
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
.L_skip:
    add	r0, r3, #2
    strh	r0, [r2, #0]
    add	r1, r2, #0
    add	r1, #64
    add	r0, r3, #5
    strh	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
