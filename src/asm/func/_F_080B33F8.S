.file "_F_080B33F8.S"
.thumb
F_080B33F8:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r7, r4, #0
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r6, r3, #0
    mul	r6, r0
    ldr	r0, =CardListData
    mov	ip, r0
    add	r5, r6, r0
    ldr	r1, =CardListScreen
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_return
    lsl	r2, r4, #1
    ldr	r1, =0x000070C0
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r1, =0x000012E8
    add	r0, r5, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, ip
    add	r1, r6, r0
    cmp	r3, #1
    bne	.L_skip
    add	r0, r4, #0
    bl	F_080B30C0
    bl	F_080B2D54
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r7, #0
    bl	F_080B304C
    bl	F_080B2BC0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
