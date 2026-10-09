.file "_F_080BB120.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #4
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =attr_name_fire
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =0x0946C836
.L_return:
    bx	lr
    .ltorg
