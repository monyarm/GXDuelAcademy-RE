.file "_F_080BE55C.S"
.thumb
F_080BE55C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r0
    add	r6, r2, #0
    lsl	r3, r3, #16
    movs	r7, #162
    lsl	r7, r7, #2
    movs	r0, #7
    cmp	r3, #0
    beq	.L_skip
    movs	r0, #4
.L_skip:
    str	r0, [sp, #0]
    movs	r0, #13
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r0, #17
    mov	sl, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    sub	r0, r0, r1
    add	r0, #40
    mov	r8, r0
    cmp	r6, #19
    bgt	.L_skip_2
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r4, r0, #0
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F240C
    b	.L_skip_3
.L_skip_2:
    add	r5, r6, #0
    sub	r5, #20
    add	r0, r5, #0
    movs	r1, #5
    bl	F_080F24A4
    add	r4, r0, #0
    lsl	r4, r4, #1
    add	r0, r5, #0
    movs	r1, #5
    bl	F_080F240C
    add	r0, #2
.L_skip_3:
    lsl	r0, r0, #5
    add	r4, r4, r0
    add	r4, r4, r7
    lsl	r4, r4, #16
    lsr	r7, r4, #16
    mov	r0, r8
    lsl	r3, r0, #16
    mov	r1, sl
    orr	r3, r1
    movs	r4, #0
    cmp	r6, #19
    ble	.L_skip_4
    movs	r4, #128
    lsl	r4, r4, #7
.L_skip_4:
    ldr	r1, =D_097F2D84
    mov	r2, r9
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r1, [sp, #0]
    add	r2, r0, r1
    lsl	r2, r2, #12
    add	r2, r7, r2
    movs	r0, #128
    lsl	r0, r0, #3
    add	r2, r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_080E2DF4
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
