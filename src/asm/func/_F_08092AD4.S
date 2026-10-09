.file "_F_08092AD4.S"
.thumb
    movs	r7, #1
    str	r7, [sp, #32]
    ldr	r6, =0x02028160
    bl	F_08093548
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
