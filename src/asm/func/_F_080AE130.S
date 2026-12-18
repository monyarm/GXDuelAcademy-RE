.file "_F_080AE130.S"
.thumb
F_080AE130:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r5, r0, #0
    add	r7, r1, #0
    cmp	r5, #0
    blt	.L_skip
    cmp	r5, #0
    bne	.L_skip_2
    cmp	r7, #0
    bgt	.L_skip_3
    movs	r0, #127
    b	.L_skip_4
.L_skip_3:
    movs	r0, #64
    b	.L_skip_4
.L_skip_2:
    movs	r4, #1
    ldr	r2, =sine_table
    movs	r6, #127
.L_loop:
    add	r0, r4, #0
    add	r0, #96
    and	r0, r6
    lsl	r0, r0, #1
    add	r0, r0, r2
    add	r1, r4, #0
    and	r1, r6
    lsl	r1, r1, #1
    add	r1, r1, r2
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    mul	r0, r5
    movs	r3, #0
    ldrsh	r1, [r1, r3]
    str	r2, [sp, #0]
    bl	F_080F240C
    ldr	r2, [sp, #0]
    cmp	r7, r0
    blt	.L_skip_5
    add	r4, #1
    cmp	r4, #63
    ble	.L_loop
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r4, #65
    ldr	r2, =sine_table
    movs	r6, #127
.L_loop_2:
    add	r0, r4, #0
    add	r0, #96
    and	r0, r6
    lsl	r0, r0, #1
    add	r0, r0, r2
    add	r1, r4, #0
    and	r1, r6
    lsl	r1, r1, #1
    add	r1, r1, r2
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    mul	r0, r5
    movs	r3, #0
    ldrsh	r1, [r1, r3]
    str	r2, [sp, #0]
    bl	F_080F240C
    ldr	r2, [sp, #0]
    cmp	r7, r0
    bgt	.L_skip_5
    add	r4, #1
    cmp	r4, #127
    ble	.L_loop_2
.L_skip_5:
    sub	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_4:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
