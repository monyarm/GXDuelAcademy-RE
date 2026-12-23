.file "_F_08009EE8.S"
.thumb
F_08009EE8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r1, [sp, #24]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    cmp	r5, #10
    bhi	.L_return
    movs	r0, #255
    eor	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    add	r0, r1, #0
    bl	GetCardFrame
    lsl	r0, r0, #16
    ldr	r3, =field_zone_cells
    lsl	r1, r6, #4
    sub	r1, r1, r6
    add	r1, r1, r5
    lsl	r1, r1, #3
    add	r2, r1, r3
    ldr	r5, [r2, #0]
    add	r3, #4
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    movs	r3, #1
    lsl	r4, r4, #7
    movs	r2, #224
    lsl	r2, r2, #11
    and	r2, r0
    lsr	r2, r2, #12
    orr	r4, r2
    add	r0, r7, #0
    and	r0, r3
    lsl	r0, r0, #1
    orr	r4, r0
    mov	r0, r8
    and	r3, r0
    orr	r4, r3
    add	r0, r5, #0
    add	r2, r4, #0
    bl	F_08091DC8
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
