.file "_F_0809E468.S"
.thumb
    push	{lr}
    ldr	r2, =0x03000040
    ldr	r0, =0x00000222
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_0809C8FC
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip_2:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
    .hword 0xB500
    bl	F_0809C92C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
