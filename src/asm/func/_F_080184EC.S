.file "_F_080184EC.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    lsl	r5, r2, #16
    lsr	r5, r5, #16
    bl	CleanupCardActions
    movs	r0, #1
    and	r4, r0
    lsl	r4, r4, #15
    movs	r0, #129
    orr	r4, r0
    add	r0, r6, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
