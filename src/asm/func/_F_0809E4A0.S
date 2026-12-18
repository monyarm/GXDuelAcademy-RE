.file "_F_0809E4A0.S"
.thumb
F_0809E4A0:
    .hword 0xB500
    bl	F_0809C92C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
