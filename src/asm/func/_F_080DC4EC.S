.file "_F_080DC4EC.S"
.thumb
F_080DC4EC:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    movs	r0, #31
    lsr	r3, r1, #16
    and	r3, r0
    lsr	r1, r1, #21
    lsr	r6, r2, #16
    and	r6, r0
    lsr	r5, r2, #21
    cmp	r5, #0
    beq	.L_return
    lsl	r2, r1, #5
    lsl	r1, r4, #11
    movs	r0, #192
    lsl	r0, r0, #19
    add	r0, r3, r0
    add	r1, r1, r0
    add	r4, r2, r1
.L_loop:
    add	r0, r4, #0
    add	r1, r6, #0
    bl	FastClearMemory
    add	r4, #32
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r0, r0, #11
    ldr	r2, =VRAM + 0x4000
    add	r0, r0, r2
    lsr	r1, r1, #11
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
