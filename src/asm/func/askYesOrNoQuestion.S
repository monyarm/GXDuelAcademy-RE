.file "askYesOrNoQuestion.S"
.thumb
AskYesOrNoQuestion:
    push	{lr}
    movs	r1, #0
    movs	r2, #0
    bl	CreateBinaryQuestion
    bl	F_08095080
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
