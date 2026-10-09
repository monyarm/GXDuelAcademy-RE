.file "_F_08032270.S"
.thumb
    push	{lr}
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #0
    bl	F_08010C10
    movs	r1, #0
    cmp	r0, #0
    ble	.L_skip
    movs	r1, #1
.L_skip:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
