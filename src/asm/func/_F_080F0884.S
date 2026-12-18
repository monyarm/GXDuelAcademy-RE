.file "_F_080F0884.S"
.thumb
F_080F0884:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    bne	.L_return
    add	r0, r2, #0
    bl	F_080EFA64
    ldr	r4, =UnkRam_0300100C
    movs	r0, #66
    add	r0, r0, r4
    mov	r8, r0
    ldrh	r1, [r0, #0]
    add	r7, r4, #0
    add	r7, #64
    ldrh	r6, [r7, #0]
    movs	r2, #0
    cmp	r1, #0
    beq	.L_skip
    add	r0, r6, #0
    bl	BiosDiv
    add	r2, r0, #0
.L_skip:
    strh	r5, [r7, #0]
    mov	r1, r8
    strh	r5, [r1, #0]
    add	r0, r4, #0
    add	r0, #68
    strh	r6, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
