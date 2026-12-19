.file "_F_0809C8FC.S"
.thumb
F_0809C8FC:
    push	{r4, lr}
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #2
    ldr	r4, =UnkRam_03001844
    movs	r2, #15
    add	r3, r4, #0
    bl	F_080CBAEC
    sub	r4, #36
    strh	r0, [r4, #20]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
