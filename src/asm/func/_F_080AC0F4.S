.file "_F_080AC0F4.S"
.thumb
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    lsl	r4, r4, #20
    movs	r0, #128
    lsl	r0, r0, #14
    add	r4, r4, r0
    movs	r5, #129
    lsl	r5, r5, #7
    movs	r2, #187
    lsl	r2, r2, #5
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080E2DF4
    movs	r0, #32
    orr	r0, r4
    ldr	r2, =0x00001761
    add	r1, r5, #0
    bl	F_080E2DF4
    movs	r0, #64
    orr	r4, r0
    ldr	r2, =0x00001764
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
