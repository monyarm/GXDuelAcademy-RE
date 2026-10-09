.file "_F_080E6AA8.S"
.thumb
    push	{lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #1
    bne	.L_skip
    bl	F_080E6A4C
    b	.L_skip_2
.L_skip:
    bl	F_080E6A78
.L_skip_2:
    bl	F_080E6EF8
    pop	{r0}
    bx	r0
