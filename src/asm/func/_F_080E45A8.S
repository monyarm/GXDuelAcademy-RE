.file "_F_080E45A8.S"
.thumb
F_080E45A8:
    push	{lr}
    lsl	r1, r1, #16
    ldr	r2, [r0, #12]
    add	r0, r0, r2
    lsr	r1, r1, #11
    ldr	r2, =OBJ_VRAM
    add	r1, r1, r2
    add	r3, r0, #4
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #5
    add	r0, r1, #0
    add	r1, r3, #0
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .ltorg
