.file "_F_0807A084.S"
.thumb
    ldr	r2, =deck_pool_table
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r0, [r0, #20]
    bx	lr
    .ltorg
