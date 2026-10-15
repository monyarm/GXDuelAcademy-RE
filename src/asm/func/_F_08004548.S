.file "_F_08004548.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    ldr	r0, =blue_box_set + 4
    lsr	r1, r1, #14
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #5
    movs	r1, #0
    bl	F_080E1388
    strh	r0, [r4, #4]
    movs	r0, #1
    movs	r1, #0
    bl	F_080E1388
    strh	r0, [r4, #8]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
