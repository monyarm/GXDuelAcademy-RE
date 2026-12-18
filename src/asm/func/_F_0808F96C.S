.file "_F_0808F96C.S"
.thumb
F_0808F96C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    asr	r1, r1, #31
    mov	sl, r1
    movs	r0, #128
    lsl	r0, r0, #3
    and	r1, r0
    mov	sl, r1
    movs	r5, #0
.L_loop_2:
    movs	r3, #128
    cmp	r5, #4
    bne	.L_skip
    movs	r3, #129
    lsl	r3, r3, #7
.L_skip:
    movs	r6, #0
    lsl	r2, r5, #21
    mov	r8, r2
    lsl	r0, r5, #6
    add	r1, r5, #1
    mov	r9, r1
    add	r4, r0, #0
    add	r4, #225
    movs	r7, #64
.L_loop:
    cmp	r6, #3
    bne	.L_skip_2
    ldr	r3, =0x00008080
    cmp	r5, #4
    bne	.L_skip_2
    movs	r3, #64
.L_skip_2:
    add	r0, r7, #0
    mov	r2, r8
    orr	r0, r2
    add	r1, r3, #0
    mov	r2, sl
    orr	r1, r2
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    str	r3, [sp, #0]
    bl	F_080E30D8
    add	r4, #4
    add	r7, #32
    add	r6, #1
    ldr	r3, [sp, #0]
    cmp	r6, #3
    ble	.L_loop
    mov	r5, r9
    cmp	r5, #4
    ble	.L_loop_2
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
