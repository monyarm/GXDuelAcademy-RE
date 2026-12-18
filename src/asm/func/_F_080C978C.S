.file "_F_080C978C.S"
.thumb
F_080C978C:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    ldr	r3, =VRAM + 0x800
    movs	r4, #128
    lsl	r4, r4, #9
    add	r2, r0, r4
    lsr	r6, r2, #16
    movs	r2, #192
    lsl	r2, r2, #10
    and	r2, r1
    lsr	r2, r2, #16
    lsr	r4, r1, #18
    ldr	r1, =BaseMemoryAddr
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, =0x00005E44
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    movs	r1, #3
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #4
.L_skip:
    lsl	r0, r4, #1
    add	r0, r0, r4
    add	r0, #6
    lsl	r0, r0, #6
    add	r3, r0, r3
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, #2
    add	r3, r3, r0
    lsl	r2, r1, #12
    movs	r1, #12
    add	r0, r2, #0
    orr	r0, r1
    strh	r0, [r3, #2]
    movs	r1, #13
    add	r0, r2, #0
    orr	r0, r1
    strh	r0, [r3, #4]
    add	r7, r2, #0
    add	r4, r3, #0
    add	r4, #10
    movs	r5, #2
.L_loop:
    add	r0, r6, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #2
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    sub	r4, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
