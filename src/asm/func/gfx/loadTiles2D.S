.file "loadTiles2D.S"
.thumb
LoadTiles2D:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r6, r1, #0
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r4, r3, #16
    lsr	r5, r2, #11
    cmp	r4, #0
    beq	.L_return
.L_loop:
    add	r0, r7, #0
    add	r1, r6, #0
    add	r2, r5, #0
    bl	LoadDataInWordChuncks
    movs	r0, #128
    lsl	r0, r0, #3
    add	r7, r7, r0
    add	r6, r6, r5
    sub	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
