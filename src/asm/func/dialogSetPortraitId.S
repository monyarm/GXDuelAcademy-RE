.file "dialogSetPortraitId.S"
.thumb
DialogSetPortraitId:
    add	r1, r0, #0
    ldr	r0, =0x03000040
    movs	r2, #228
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    cmp	r1, #1
    bcs	.L_skip
    movs	r1, #1
.L_skip:
    cmp	r1, #255
    bls	.L_skip_2
    movs	r1, #255
.L_skip_2:
    movs	r3, #168
    lsl	r3, r3, #1
    add	r0, r0, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrh	r3, [r0, #2]
    lsl	r2, r3, #16
    orr	r1, r2
    str	r1, [r0, #0]
.L_return:
    bx	lr
    .ltorg
