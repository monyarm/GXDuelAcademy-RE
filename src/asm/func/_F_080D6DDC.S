.file "_F_080D6DDC.S"
.thumb
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    add	r4, r0, #0
    lsl	r4, r4, #16
    ldr	r5, =0x00004040
    ldr	r0, =0x00008040
    mov	r8, r0
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r8
    bl	F_080E2DF4
    movs	r0, #32
    orr	r0, r4
    ldr	r6, =0x00008041
    add	r1, r5, #0
    add	r2, r6, #0
    bl	F_080E2DF4
    movs	r0, #64
    orr	r0, r4
    add	r1, r5, #0
    add	r2, r6, #0
    bl	F_080E2DF4
    movs	r0, #96
    orr	r4, r0
    movs	r1, #128
    lsl	r1, r1, #7
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r4, #0
    mov	r2, r8
    bl	F_080E347C
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
