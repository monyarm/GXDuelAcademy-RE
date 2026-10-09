.file "_F_0809FEE8.S"
.thumb
    ldr	r1, =0x093EB200
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #1
    ldr	r1, =0x093EBB90
    add	r0, r0, r1
    bx	lr
    .ltorg
