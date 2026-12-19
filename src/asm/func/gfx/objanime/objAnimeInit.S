.file "objAnimeInit.S"
.thumb
ObjAnimeInit:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    add	r4, r1, #0
    add	r5, r2, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    ldr	r6, [r4, #8]
    add	r6, r4, r6
    movs	r1, #20
    bl	CallsFastClearMemory
    str	r4, [r7, #0]
    lsr	r0, r5, #16
    strh	r0, [r7, #16]
    movs	r0, #15
    and	r5, r0
    movs	r2, #16
    neg	r2, r2
    ldrb	r0, [r7, #18]
    and	r2, r0
    orr	r2, r5
    strb	r2, [r7, #18]
    movs	r1, #0
    ldrh	r6, [r6, #0]
    cmp	r6, #16
    bls	.L_skip
    movs	r1, #1
.L_skip:
    lsl	r1, r1, #7
    movs	r0, #127
    and	r2, r0
    orr	r2, r1
    movs	r0, #1
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #6
    movs	r0, #65
    neg	r0, r0
    and	r2, r0
    orr	r2, r1
    strb	r2, [r7, #18]
    movs	r0, #1
    strb	r0, [r7, #14]
    add	r0, r7, #0
    movs	r1, #0
    bl	ObjAnimeGetPattern
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
