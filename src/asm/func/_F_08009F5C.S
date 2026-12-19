.file "_F_08009F5C.S"
.thumb
F_08009F5C:
    push	{r4, r5, lr}
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    cmp	r4, #10
    bhi	.L_return
    neg	r2, r3
    orr	r2, r3
    ldr	r3, =field_zone_cells
    lsl	r1, r0, #4
    sub	r1, r1, r0
    add	r1, r1, r4
    lsl	r1, r1, #3
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    add	r3, #4
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    movs	r4, #1
    lsr	r2, r2, #31
    lsl	r2, r2, #7
    movs	r3, #112
    orr	r2, r3
    add	r3, r5, #0
    and	r3, r4
    lsl	r3, r3, #1
    orr	r2, r3
    orr	r2, r4
    bl	F_08091DC8
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
