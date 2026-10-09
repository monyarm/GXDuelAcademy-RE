.file "_F_080BA76C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =0x00200008
    ldr	r2, =0x00005530
    movs	r1, #192
    bl	F_080E2DF4
    ldr	r0, =0x00600008
    movs	r4, #129
    lsl	r4, r4, #7
    ldr	r2, =0x00005610
    add	r1, r4, #0
    bl	F_080E2DF4
    ldr	r0, =0x00600028
    ldr	r2, =0x00005611
    add	r1, r4, #0
    bl	F_080E2DF4
    movs	r6, #72
    movs	r4, #2
.L_loop:
    movs	r5, #128
    lsl	r5, r5, #14
    add	r0, r6, #0
    orr	r0, r5
    ldr	r1, =0x000080C0
    ldr	r2, =0x00005531
    bl	F_080E2DF4
    movs	r7, #192
    lsl	r7, r7, #15
    add	r0, r6, #0
    orr	r0, r7
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00005611
    bl	F_080E2DF4
    add	r6, #32
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r0, r6, #0
    orr	r0, r5
    ldr	r2, =0x00005530
    movs	r5, #128
    lsl	r5, r5, #5
    movs	r1, #192
    add	r3, r5, #0
    bl	F_080E347C
    add	r0, r6, #0
    orr	r0, r7
    movs	r4, #129
    lsl	r4, r4, #7
    ldr	r2, =0x00005611
    add	r1, r4, #0
    bl	F_080E2DF4
    add	r0, r6, #0
    add	r0, #32
    orr	r0, r7
    ldr	r2, =0x00005610
    add	r1, r4, #0
    add	r3, r5, #0
    bl	F_080E347C
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
