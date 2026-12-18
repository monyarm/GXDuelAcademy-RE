.file "_F_0807A098.S"
.thumb
F_0807A098:
    ldr	r2, =deck_pool_table
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r2, #4
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    bx	lr
    .ltorg
