.file "_F_080AC9EC.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r4, #3
    add	r0, r0, r4
    lsl	r0, r0, #2
    ldr	r1, =UnkRam_02004AE8
    add	r0, r0, r1
    movs	r1, #32
    bl	FastClearMemory
    add	r0, r4, #0
    bl	F_080AC4BC
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
