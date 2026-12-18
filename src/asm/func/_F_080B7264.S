.file "_F_080B7264.S"
.thumb
F_080B7264:
    push	{r4, r5, lr}
    add	r5, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    lsl	r5, r5, #2
    ldr	r1, =CardListData
    add	r5, r5, r1
    add	r5, r0, r5
    lsl	r2, r2, #2
    add	r2, r2, r1
    add	r0, r0, r2
    bl	F_080B7050
    add	r4, r0, #0
    add	r0, r5, #0
    bl	F_080B7050
    sub	r4, r4, r0
    add	r0, r4, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
