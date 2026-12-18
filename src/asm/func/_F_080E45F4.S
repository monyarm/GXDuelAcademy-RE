.file "_F_080E45F4.S"
.thumb
F_080E45F4:
    push	{lr}
    lsl	r1, r1, #24
    ldr	r2, [r0, #8]
    add	r0, r0, r2
    lsr	r1, r1, #19
    ldr	r2, =OBJ_PLTT
    add	r1, r1, r2
    add	r3, r0, #4
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #1
    add	r0, r1, #0
    add	r1, r3, #0
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .ltorg
