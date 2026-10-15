.file "_F_080A14C4.S"
.thumb
    ldr	r1, =UnkRam_03002EC0
    movs	r0, #20
    strh	r0, [r1, #38]
    bx	lr
    .ltorg
