.file "_F_080F15E4.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r3, #0
    ldr	r6, [sp, #16]
    ldr	r3, [sp, #20]
    movs	r0, #0
    strb	r0, [r4, #14]
    add	r0, r4, #0
    bl	SoundNoteInit
    strb	r5, [r4, #16]
    strb	r6, [r4, #17]
    strb	r0, [r4, #14]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
