.file "_F_0808BCD4.S"
.thumb
F_0808BCD4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    movs	r0, #0
    add	r1, r5, #0
    bl	F_08099668
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #1
    mov	r8, r0
    movs	r1, #225
    lsl	r1, r1, #4
    add	r0, r5, #0
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r5, #0
    movs	r1, #60
    bl	F_080F2574
    lsl	r1, r7, #4
    sub	r1, r1, r7
    lsl	r1, r1, #2
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    add	r0, r5, #0
    movs	r1, #60
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    cmp	r4, #0
    beq	.L_skip
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    mov	r8, r0
.L_skip:
    ldr	r6, =0x007400CF
    mov	r1, r8
    lsl	r5, r1, #12
    add	r0, r7, #0
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    movs	r0, #227
    lsl	r0, r0, #2
    add	r4, r0, #0
    add	r2, r2, r4
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    movs	r1, #0
    bl	F_080E2DF4
    movs	r6, #0
    mov	r8, r5
    movs	r7, #0
.L_loop:
    lsl	r5, r6, #2
    movs	r4, #219
    sub	r4, r4, r7
    movs	r1, #232
    lsl	r1, r1, #15
    orr	r4, r1
    mov	r0, sl
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    movs	r0, #227
    lsl	r0, r0, #2
    add	r2, r2, r0
    mov	r1, r8
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E2DF4
    mov	r0, sl
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    movs	r4, #231
    sub	r4, r4, r7
    movs	r0, #232
    lsl	r0, r0, #15
    orr	r4, r0
    mov	r0, r9
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    movs	r1, #227
    lsl	r1, r1, #2
    add	r2, r2, r1
    mov	r0, r8
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E2DF4
    mov	r0, r9
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r0, r6, #5
    add	r0, #176
    movs	r1, #224
    lsl	r1, r1, #15
    orr	r0, r1
    movs	r1, #211
    lsl	r1, r1, #2
    add	r5, r5, r1
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    movs	r1, #129
    lsl	r1, r1, #7
    add	r2, r5, #0
    bl	F_080E2DF4
    add	r7, #5
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
