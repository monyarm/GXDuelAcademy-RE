.file "_F_08009CC4.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r5, =DuelState + 0x43B
    add	r0, r5, #0
    bl	F_080E1E08
    ldr	r0, =0x00000101
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    lsr	r5, r5, #16
    add	r1, r4, #0
    add	r3, r5, #0
    bl	DrawDialogueText
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
