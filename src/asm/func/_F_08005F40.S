.file "_F_08005F40.S"
.thumb
    push	{lr}
    ldr	r1, =PlayerDuelData
    movs	r0, #0
    str	r0, [r1, #0]
    movs	r0, #40
    movs	r1, #1
    movs	r2, #0
    bl	DrawDialogueNumber
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
