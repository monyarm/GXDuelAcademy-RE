.file "_F_080EAB8C.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    movs	r5, #192
    lsl	r5, r5, #10
    and	r5, r4
    lsr	r5, r5, #16
    lsr	r4, r4, #18
    ldr	r6, =UnkRam_0202B038
    add	r0, r6, #0
    movs	r1, #1
    movs	r2, #0
    bl	F_080E46C0
    lsl	r1, r5, #3
    sub	r1, r1, r5
    add	r1, #1
    lsl	r1, r1, #3
    lsl	r0, r4, #1
    add	r0, r0, r4
    add	r0, #6
    lsl	r0, r0, #19
    orr	r1, r0
    add	r0, r6, #0
    movs	r2, #0
    movs	r3, #2
    bl	F_080E487C
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
