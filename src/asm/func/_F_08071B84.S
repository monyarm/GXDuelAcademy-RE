.file "_F_08071B84.S"
.thumb
    push	{lr}
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_0201A664
    ldr	r2, =0x0000562C
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .ltorg
