.file "_F_0806FA18.S"
.thumb
F_0806FA18:
    add	r1, r0, #0
    cmp	r1, #2
    ble	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =ai_group_magnet_warriors
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
.L_return:
    bx	lr
    .ltorg
