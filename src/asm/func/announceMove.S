.file "announceMove.S"
.thumb
AnnounceMove:
    push	{r4, lr}
    sub	sp, #4
    ldrb	r4, [r0, #0]
    ldrb	r1, [r0, #1]
    ldr	r2, [r0, #4]
    ldrh	r3, [r0, #8]
    ldrh	r0, [r0, #10]
    str	r0, [sp, #0]
    add	r0, r4, #0
    bl	DuelistAnnouncingMove
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
