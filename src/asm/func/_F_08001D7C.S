.file "_F_08001D7C.S"
.thumb
    push	{lr}
    bl	F_080E5740
    movs	r1, #180
    bl	BiosMod
    add	r0, #240
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
