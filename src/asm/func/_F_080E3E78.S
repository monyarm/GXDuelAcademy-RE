.file "_F_080E3E78.S"
.thumb
F_080E3E78:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r0, r2, #16
    movs	r5, #0
    lsr	r2, r2, #24
    cmp	r5, r2
    bge	.L_return
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    mov	sl, r2
.L_loop_2:
    movs	r4, #0
    add	r7, r5, #1
    cmp	r4, r6
    bge	.L_skip
.L_loop:
    lsl	r1, r5, #5
    add	r1, r4, r1
    mov	r2, r9
    add	r0, r2, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    bl	CopyObjTile
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop
.L_skip:
    add	r5, r7, #0
    cmp	r5, sl
    blt	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
