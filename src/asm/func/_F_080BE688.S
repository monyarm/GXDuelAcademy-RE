.file "_F_080BE688.S"
.thumb
    push	{r4, r5, lr}
    movs	r2, #13
    add	r5, r0, #0
    mul	r5, r2
    add	r5, #14
    lsl	r4, r1, #2
    add	r4, r4, r1
    lsl	r4, r4, #2
    sub	r4, r4, r1
    add	r0, r4, #0
    add	r0, #38
    lsl	r0, r0, #16
    orr	r0, r5
    ldr	r2, =0x0000A682
    movs	r1, #64
    bl	F_080E2E6C
    add	r4, #54
    lsl	r4, r4, #16
    orr	r5, r4
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x0000A6C2
    add	r0, r5, #0
    bl	F_080E2E6C
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
