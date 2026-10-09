.file "_F_080F15CC.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #0
    strb	r0, [r4, #14]
    add	r0, r4, #0
    bl	SoundNoteInit
    strb	r0, [r4, #14]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
