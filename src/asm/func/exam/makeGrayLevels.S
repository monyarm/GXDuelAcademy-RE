.file "makeGrayLevels.S"
.thumb
MakeGrayLevels:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    add	r5, r1, #0
    add	r7, r2, #0
    mov	r8, r3
    movs	r6, #0
    cmp	r6, r7
    bcs	.L_return
    movs	r0, #31
    mov	ip, r0
.L_loop:
    ldrh	r2, [r5, #0]
    movs	r0, #31
    and	r0, r2
    movs	r1, #76
    add	r3, r0, #0
    mul	r3, r1
    lsl	r2, r2, #16
    lsr	r0, r2, #21
    mov	r1, ip
    and	r0, r1
    movs	r1, #150
    mul	r0, r1
    add	r3, r3, r0
    lsr	r2, r2, #26
    mov	r0, ip
    and	r2, r0
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    add	r3, r3, r0
    asr	r3, r3, #8
    mov	r0, r8
    mul	r0, r3
    lsr	r0, r0, #4
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
    add	r6, #1
    cmp	r6, r7
    bcc	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
