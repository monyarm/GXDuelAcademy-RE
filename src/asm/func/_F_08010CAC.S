.file "_F_08010CAC.S"
.thumb
    push	{r4, lr}
    sub	sp, #8
    add	r4, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #128
    lsl	r2, r2, #9
    lsl	r2, r0
    lsr	r2, r2, #16
    ldr	r3, =0x00000421
    movs	r0, #14
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    add	r0, r1, #0
    add	r1, r4, #0
    bl	ShowConfirmationPrompt
    add	sp, #8
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
