.file "_F_080DBC48.S"
.thumb
F_080DBC48:
    push	{lr}
    sub	sp, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r3, sp
    ldr	r2, =0x00008006
    strh	r2, [r3, #0]
    mov	r2, sp
    strh	r0, [r2, #2]
    mov	r0, sp
    strh	r1, [r0, #4]
    bl	F_080DBBC0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #16
    pop	{r1}
    bx	r1
    .ltorg
