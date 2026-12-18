.file "_F_080AE0C0.S"
.thumb
F_080AE0C0:
    push	{r4, lr}
    add	r4, r0, #0
    add	r0, r2, #0
    lsl	r4, r4, #16
    lsl	r1, r1, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r4, r4, #11
    ldr	r2, =OBJ_PLTT
    add	r4, r4, r2
    lsr	r1, r1, #15
    add	r4, r4, r1
    movs	r1, #14
    bl	FastModulo
    lsl	r0, r0, #16
    ldr	r1, =table_17EDD54
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
