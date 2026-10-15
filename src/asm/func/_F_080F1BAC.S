.file "_F_080F1BAC.S"
.thumb
    push	{lr}
    ldr	r1, =UnkRam_03001054
    str	r0, [r1, #0]
    movs	r2, #0
    str	r2, [r1, #40]
    str	r2, [r1, #20]
    movs	r1, #0
    movs	r3, #0
    ldr	r2, =0x00001FFF
.L_loop:
    strb	r3, [r0, #0]
    add	r0, #1
    add	r1, #1
    cmp	r1, r2
    ble	.L_loop
    pop	{r0}
    bx	r0
    .ltorg
