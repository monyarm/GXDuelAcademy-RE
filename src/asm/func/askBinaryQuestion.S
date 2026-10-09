.file "askBinaryQuestion.S"
.thumb
AskBinaryQuestion:
    push	{lr}
    bl	CreateBinaryQuestion
    bl	F_08095080
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
