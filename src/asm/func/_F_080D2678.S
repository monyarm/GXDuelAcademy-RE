.file "_F_080D2678.S"
.thumb
    push	{r4, r5, r6, lr}
    movs	r5, #0
    ldr	r0, =UnkRam_0203B630
    ldr	r2, =0x00001734
    add	r1, r0, r2
    ldrh	r2, [r1, #0]
    cmp	r5, r2
    bge	.L_skip
    add	r6, r1, #0
    add	r4, r0, #0
.L_loop:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #19
    ldrh	r2, [r4, #2]
    lsr	r1, r2, #6
    bl	F_080E58B8
    add	r4, #4
    add	r5, #1
    ldrh	r0, [r6, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    bl	F_080E6EF8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
