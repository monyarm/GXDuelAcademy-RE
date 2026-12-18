.file "_F_080B22E8.S"
.thumb
F_080B22E8:
    ldr	r2, =CardListScreen
    ldr	r0, =0x00001821
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r2, r1
    ldr	r1, =0x0000401F
    ldrh	r0, [r0, #0]
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #7
    cmp	r1, r0
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    bx	lr
