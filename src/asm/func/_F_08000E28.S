.file "_F_08000E28.S"
.thumb
F_08000E28:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #4
    ldrh	r0, [r0, #0]
    lsl	r5, r0, #1
    add	r2, r4, r5
    add	r1, r2, #4
    movs	r0, #192
    lsl	r0, r0, #19
    ldrh	r6, [r2, #2]
    ldrh	r7, [r2, #0]
    add	r3, r6, #0
    mul	r3, r7
    add	r2, r3, #0
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    add	r1, r4, #0
    add	r2, r5, #0
    bl	LoadDataInWordChuncks
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
