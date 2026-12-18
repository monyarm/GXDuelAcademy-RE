.file "_F_08010C10.S"
.thumb
F_08010C10:
    push	{r4, lr}
    sub	sp, #8
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #6
    cmp	r1, #0
    bne	.L_skip
    movs	r3, #7
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    movs	r0, #8
    orr	r3, r0
.L_skip_2:
    movs	r2, #128
    lsl	r2, r2, #9
    lsl	r2, r4
    lsr	r2, r2, #16
    str	r3, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	sp, #8
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
