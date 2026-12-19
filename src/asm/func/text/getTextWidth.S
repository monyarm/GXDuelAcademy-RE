.file "getTextWidth.S"
.thumb
GetTextWidth:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r5, #0
    b	.L_check
.L_loop:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_negative
    bl	F_080DE6B8
    add	r5, r5, r0
    b	.L_advance
.L_negative:
    bl	F_080DE6C8
    add	r5, r5, r0
    add	r4, #1
.L_advance:
    add	r4, #1
.L_check:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary at 0x0DE75C
