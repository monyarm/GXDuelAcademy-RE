.file "blitTilesToVram.S"
.thumb
BlitTilesToVram:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #24
    lsr	r7, r2, #24
    movs	r5, #0
    ldr	r1, =0x02006190
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    mul	r0, r7
    cmp	r5, r0
    bge	.L_skip
    add	r3, r1, #0
    lsl	r4, r4, #6
.L_loop:
    ldr	r1, [r3, #0]
    add	r1, r1, r4
    add	r0, r6, #0
    movs	r2, #32
    str	r3, [sp, #0]
    bl	F_080E1C9C
    add	r6, #32
    add	r4, #64
    add	r5, #1
    ldr	r3, [sp, #0]
    ldrh	r1, [r3, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mul	r0, r7
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
