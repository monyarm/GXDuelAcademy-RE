.file "_F_08010C4C.S"
.thumb
    push	{lr}
    sub	sp, #8
    add	r3, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #128
    lsl	r2, r2, #9
    lsl	r2, r0
    lsr	r2, r2, #16
    movs	r0, #14
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    add	r0, r1, #0
    add	r1, r3, #0
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	sp, #8
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
