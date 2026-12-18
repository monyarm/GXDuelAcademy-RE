.file "_F_080E45CC.S"
.thumb
F_080E45CC:
    push	{r4, lr}
    add	r4, r0, #0
    add	r0, r1, #0
    add	r3, r2, #0
    lsl	r0, r0, #16
    lsl	r3, r3, #16
    lsr	r0, r0, #11
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    lsl	r2, r3, #8
    lsr	r2, r2, #24
    lsr	r3, r3, #24
    add	r1, r4, #0
    bl	F_080E3D74
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
