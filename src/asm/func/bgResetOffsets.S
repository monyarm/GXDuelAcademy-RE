.file "bgResetOffsets.S"
.thumb
BgResetOffsets:
    push	{lr}
    bl	BgResetHorizontalOffsets
    bl	BgResetVerticalOffsets
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
