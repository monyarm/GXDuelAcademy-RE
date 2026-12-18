.file "_F_0809E254.S"
.thumb
F_0809E254:
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r3, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    movs	r1, #0
    add	r3, #20
.L_loop:
    strh	r1, [r3, #0]
    add	r3, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop
    bx	lr
    .ltorg
