.file "_F_0801F3B4.S"
.thumb
    add	r2, r1, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =UnkRam_02019EE0
    movs	r3, #12
    ldrsh	r0, [r1, r3]
    sub	r0, r0, r2
    ldr	r3, =0xFFFFE0C0
    cmp	r0, r3
    ble	.L_skip_2
    ldrh	r3, [r1, #12]
    sub	r0, r3, r2
    strh	r0, [r1, #12]
    b	.L_return
    .ltorg
.L_skip_2:
    strh	r3, [r1, #12]
    b	.L_return
.L_skip:
    ldr	r3, =UnkRam_02019EE0
    movs	r1, #12
    ldrsh	r0, [r3, r1]
    add	r0, r0, r2
    ldr	r1, =0x00001F3F
    cmp	r0, r1
    bgt	.L_skip_3
    ldrh	r1, [r3, #12]
    add	r0, r1, r2
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #250
    lsl	r0, r0, #5
.L_skip_4:
    strh	r0, [r3, #12]
.L_return:
    bx	lr
