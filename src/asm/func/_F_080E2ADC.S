.file "_F_080E2ADC.S"
.thumb
    push	{r4, lr}
    add	r3, r0, #0
    add	r0, r1, #0
    add	r4, r2, #1
    lsr	r1, r4, #31
    add	r4, r4, r1
    asr	r4, r4, #1
    lsl	r2, r4, #1
    add	r1, r3, #0
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
