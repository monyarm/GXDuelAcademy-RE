.file "_F_080D65DC.S"
.thumb
F_080D65DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r0, =VRAM + 0x4040
    mov	r9, r0
    mov	r0, r8
    bl	GetCardFrameScene
    add	r2, r0, #0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r2, r1
    add	r0, #16
    add	r2, r2, r0
    mov	sl, r2
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    add	r6, r2, r0
    add	r4, r6, #0
    add	r4, #8
    movs	r5, #0
    ldrh	r3, [r6, #0]
    cmp	r5, r3
    bcs	.L_skip
.L_loop:
    ldrh	r3, [r4, #0]
    add	r4, #2
    ldrh	r1, [r4, #0]
    add	r4, #2
    movs	r0, #63
    and	r0, r3
    lsr	r3, r3, #8
    lsl	r2, r3, #3
    sub	r2, r2, r3
    lsl	r2, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #21
    movs	r7, #192
    lsl	r7, r7, #4
    add	r2, r7, #0
    add	r3, r1, #0
    and	r3, r2
    ldr	r7, =0x000003FF
    add	r2, r7, #0
    and	r1, r2
    lsr	r0, r0, #15
    add	r0, r9
    lsl	r1, r1, #5
    add	r1, sl
    movs	r2, #4
    bl	F_080D650C
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldrh	r0, [r6, #0]
    cmp	r5, r0
    bcc	.L_loop
.L_skip:
    mov	r0, r8
    bl	GetCardFramePalette
    add	r2, r0, #0
    ldr	r0, =PLTT + 0x80
    add	r1, r2, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
