.file "_F_08085234.S"
.thumb
F_08085234:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =CardListParams
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r3, r1, #22
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    cmp	r0, #9
    bgt	.L_skip
    cmp	r0, #7
    blt	.L_skip
    ldr	r0, =CardListData
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
.L_skip:
    movs	r2, #0
    cmp	r2, r3
    bge	.L_return
    ldr	r7, =CardListParams
    mov	ip, r7
    movs	r5, #255
    lsl	r5, r5, #11
    ldr	r6, =0xFFFFF800
    movs	r4, #25
    neg	r4, r4
.L_loop:
    lsl	r0, r2, #2
    mov	r7, ip
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    orr	r0, r5
    str	r0, [r1, #0]
    add	r0, r6, #0
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    add	r0, r4, #0
    ldrb	r7, [r1, #2]
    and	r0, r7
    strb	r0, [r1, #2]
    add	r2, #1
    cmp	r2, r3
    blt	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
