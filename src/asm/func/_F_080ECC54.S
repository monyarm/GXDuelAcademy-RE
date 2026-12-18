.file "_F_080ECC54.S"
.thumb
F_080ECC54:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =UnkRam_03002E70
    movs	r0, #128
    lsl	r0, r0, #1
    movs	r2, #132
    lsl	r2, r2, #1
    movs	r1, #48
    bl	F_080A80D4
    str	r0, [r4, #0]
    movs	r0, #160
    lsl	r0, r0, #1
    movs	r2, #198
    lsl	r2, r2, #1
    movs	r1, #48
    bl	F_080A80D4
    str	r0, [r4, #4]
    ldr	r1, [r4, #0]
    ldr	r2, =table_17D7178
    ldrh	r0, [r2, #30]
    strh	r0, [r1, #10]
    ldr	r1, [r4, #4]
    ldrh	r0, [r2, #28]
    strh	r0, [r1, #10]
    movs	r5, #0
    movs	r7, #0
    add	r3, r4, #0
    movs	r0, #128
    lsl	r0, r0, #6
    add	r6, r0, #0
.L_loop:
    ldr	r1, [r3, #0]
    ldrh	r0, [r1, #12]
    orr	r0, r6
    strh	r0, [r1, #12]
    ldr	r2, [r3, #0]
    movs	r0, #31
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strh	r0, [r2, #20]
    ldmia	r3!, {r2}
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r4, #12]
    movs	r1, #240
    strh	r1, [r4, #8]
    movs	r1, #48
    strh	r1, [r4, #10]
    strh	r0, [r4, #14]
    strh	r0, [r4, #16]
    strh	r0, [r4, #18]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
