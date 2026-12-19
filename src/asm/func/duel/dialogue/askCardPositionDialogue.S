.file "askCardPositionDialogue.S"
.thumb
AskCardPositionDialogue:
    push	{lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	CreateCardPositionDialogue
    bl	DrawQuestion
    pop	{r0}
    bx	r0
    .hword 0x0000
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
