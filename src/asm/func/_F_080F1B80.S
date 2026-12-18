.file "_F_080F1B80.S"
.thumb
F_080F1B80:
    push	{lr}
    ldr	r1, =UnkRam_03001054
    str	r0, [r1, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r2, r0, r3
F_080F1B8C:
    str	r2, [r1, #40]
    str	r2, [r1, #20]
    movs	r1, #0
    movs	r3, #0
    ldr	r2, =0x00003FFF
.L_loop:
    strb	r3, [r0, #0]
    add	r0, #1
    add	r1, #1
    cmp	r1, r2
    ble	.L_loop
    pop	{r0}
    bx	r0
    .ltorg
