.file "_F_080C20DC.S"
.thumb
F_080C20DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r1, =UnkRam_0203B710
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #2
    movs	r1, #192
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r7, #24
    movs	r6, #0
    add	r4, #1
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #1
    cmp	r6, r0
    bge	.L_return
    mov	r8, r0
.L_loop:
    add	r0, r6, #0
    movs	r1, #3
    bl	F_080F24A4
    add	r4, r0, #0
    lsl	r0, r4, #5
    add	r0, #134
    lsl	r1, r7, #16
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    add	r2, r5, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x00004040
    bl	F_080E2DF4
    add	r0, r5, #4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r5, #0
    movs	r1, #192
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r4, #2
    bne	.L_skip
    add	r7, #8
.L_skip:
    add	r6, #1
    cmp	r6, r8
    blt	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
