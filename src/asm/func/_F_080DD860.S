.file "_F_080DD860.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =card_password_keys
    lsl	r0, r1, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	F_080DD84C
    pop	{r1}
    bx	r1
    .ltorg
