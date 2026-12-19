.file "_F_080C4DE0.S"
.thumb
F_080C4DE0:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    mov	r9, r0
    mov	r8, r1
    add	r4, r2, #0
    add	r5, r3, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    movs	r0, #5
    add	r0, r9
    mov	sl, r0
    mov	r6, r8
    add	r6, #5
    lsl	r6, r6, #16
    orr	r0, r6
    lsr	r5, r5, #4
    add	r2, r4, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    movs	r1, #21
    add	r9, r1
    mov	r0, r9
    orr	r6, r0
    movs	r1, #128
    lsl	r1, r1, #8
    add	r2, r5, #2
    add	r2, r4, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    bl	AddOamEntry
    movs	r1, #21
    add	r8, r1
    mov	r0, r8
    lsl	r0, r0, #16
    mov	r8, r0
    mov	r1, sl
    orr	r1, r0
    mov	sl, r1
    movs	r1, #128
    lsl	r1, r1, #7
    add	r2, r5, #0
    add	r2, #64
    add	r2, r4, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r0, sl
    bl	AddOamEntry
    mov	r0, r9
    mov	r1, r8
    orr	r0, r1
    mov	r9, r0
    add	r5, #66
    add	r4, r4, r5
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r1, #0
    add	r2, r4, #0
    bl	AddOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
