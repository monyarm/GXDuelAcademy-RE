.file "_F_080159B8.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r1, #0
    add	r6, r2, #0
    lsl	r3, r3, #16
    lsr	r5, r3, #16
    movs	r1, #0
    add	r2, r4, #0
    bl	F_0800E6A0
    cmp	r0, #255
    beq	.L_return
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, r6, #0
    add	r2, r5, #0
    bl	F_08012460
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
