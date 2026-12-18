.file "_F_0801DDB4.S"
.thumb
F_0801DDB4:
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
.L_skip:
    add	r1, r1, r2
    ldr	r2, =0x00002AEE
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bx	lr
    .ltorg
