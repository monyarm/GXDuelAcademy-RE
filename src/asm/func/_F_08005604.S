.file "_F_08005604.S"
.thumb
F_08005604:
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_20A
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    blt	.L_skip
    cmp	r0, #27
    ble	.L_skip_2
    cmp	r0, #DUEL_FONTAINE_DROPOUT
    bne	.L_skip
.L_skip_2:
    ldr	r0, =Duelist
    ldr	r1, =0x0000562F
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
