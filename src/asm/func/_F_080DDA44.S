.file "_F_080DDA44.S"
.thumb
F_080DDA44:
    ldr	r1, =UnkRam_03000270
    ldr	r2, =0x0000033F
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    add	r2, #5
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =REG_SIOCNT
    ldr	r0, =0x0000FEFE
    strh	r0, [r2, #2]
    ldrh	r0, [r2, #0]
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_TM3CNT_H
    movs	r0, #192
    strh	r0, [r1, #0]
.L_return:
    bx	lr
    .ltorg
