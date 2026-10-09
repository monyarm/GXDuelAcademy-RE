.file "showConfirmationPrompt.S"
.thumb
ShowConfirmationPrompt:
    push	{r4, r5, lr}
    sub	sp, #16
    ldr	r4, [sp, #28]
    ldr	r5, [sp, #32]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    str	r4, [sp, #0]
    str	r5, [sp, #4]
    add	r4, sp, #12
    str	r4, [sp, #8]
    bl	F_08010A30
    add	sp, #16
    pop	{r4, r5}
    pop	{r1}
    bx	r1
