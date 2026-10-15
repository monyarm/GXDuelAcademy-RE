.file "_F_08085404.S"
.thumb
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =CardListParams
    ldr	r0, =0x00000FFF
    ldrh	r3, [r1, #8]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, [r1, #8]
    movs	r0, #248
    lsl	r0, r0, #9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #9
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #128
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_3:
    movs	r0, #14
    b	.L_return
.L_skip_2:
    movs	r0, #15
.L_return:
    bx	lr
