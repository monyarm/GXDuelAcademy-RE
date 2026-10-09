.file "_F_080AD6D4.S"
.thumb
    push	{lr}
    ldr	r0, =0x05000120
    ldr	r1, =0x09458958
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06009340
    ldr	r1, =0x094586D8
    movs	r2, #160
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000140
    ldr	r1, =0x09458438
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06008EC0
    ldr	r1, =0x09458138
    movs	r2, #192
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
