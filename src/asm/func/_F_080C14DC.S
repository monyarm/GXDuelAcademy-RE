.file "_F_080C14DC.S"
.thumb
    push	{lr}
    ldr	r0, =0x050002A0
    ldr	r1, =0x09517980
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06012400
    ldr	r1, =0x09516180
    movs	r2, #24
    movs	r3, #8
    bl	F_080E3D74
    pop	{r0}
    bx	r0
    .ltorg
