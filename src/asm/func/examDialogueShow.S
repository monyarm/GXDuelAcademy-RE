.file "examDialogueShow.S"
.thumb
ExamDialogueShow:
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r4, =DuelState + 0x43B
    add	r0, r4, #0
    bl	F_080E1E08
    ldr	r0, =0x00000101
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    lsr	r4, r4, #16
    movs	r1, #26
    add	r3, r4, #0
    bl	DrawDialogueText
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
