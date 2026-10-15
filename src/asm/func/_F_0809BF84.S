.file "_F_0809BF84.S"
.thumb
    push	{lr}
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_08001DCC
    movs	r1, #240
    lsl	r1, r1, #1
    movs	r0, #1
    movs	r2, #112
    bl	F_08001DCC
    ldr	r2, =UnkRam_03002EF0
    add	r0, r2, #0
    add	r0, #180
    movs	r1, #1
    strh	r1, [r0, #0]
    movs	r3, #176
    lsl	r3, r3, #1
    add	r0, r2, r3
    strh	r1, [r0, #0]
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
