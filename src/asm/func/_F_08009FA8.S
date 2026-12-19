.file "_F_08009FA8.S"
.thumb
F_08009FA8:
    push	{r4, lr}
    add	r3, r1, #0
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    cmp	r3, #4
    bgt	.L_return
    ldr	r2, =field_zone_cells
    lsl	r1, r0, #4
    sub	r1, r1, r0
    add	r1, r1, r3
    lsl	r1, r1, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    add	r2, #4
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #1
    and	r2, r4
    lsl	r2, r2, #7
    movs	r3, #96
    orr	r2, r3
    movs	r3, #3
    orr	r2, r3
    bl	F_08091DC8
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
