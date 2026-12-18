.file "_F_080DA3E4.S"
.thumb
F_080DA3E4:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r2, #0
    add	r0, r3, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r1, r1, #16
    ldrh	r2, [r5, #0]
    lsl	r3, r2, #1
    add	r6, r3, #0
    add	r6, #8
    add	r6, r5, r6
    add	r3, #16
    add	r3, r5, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #10
    lsr	r1, r1, #11
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #5
    add	r1, r3, #0
    bl	LoadDataInWordChuncks
    lsl	r4, r4, #1
    movs	r0, #160
    lsl	r0, r0, #19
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
    .hword 0x0000   @ pad to 4-byte boundary
