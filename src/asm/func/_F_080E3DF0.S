.file "_F_080E3DF0.S"
.thumb
F_080E3DF0:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r0, r1, #0
    add	r5, r2, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r0, #16
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #1
    add	r6, r1, #0
    add	r6, #8
    add	r6, r5, r6
    add	r1, #16
    add	r1, r5, r1
    lsr	r0, r0, #11
    ldr	r3, =OBJ_VRAM
    add	r0, r0, r3
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #5
    bl	LoadDataInWordChuncks
    lsl	r4, r4, #1
    ldr	r0, =OBJ_PLTT
    add	r4, r4, r0
    add	r1, r5, #0
    add	r1, #8
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #1
    add	r0, r4, #0
    bl	LoadDataInWordChuncks
    ldrh	r0, [r6, #0]
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
