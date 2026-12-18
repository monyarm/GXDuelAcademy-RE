.file "_F_080DE640.S"
.thumb
F_080DE640:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r5, #0
    ldr	r0, =font_glyph_count
    ldrh	r3, [r0, #0]
    sub	r3, #1
    ldr	r0, =0x0000EFFF
    cmp	r4, r0
    bls	.L_skip
    movs	r0, #127
    and	r0, r4
    movs	r1, #240
    lsl	r1, r1, #4
    and	r1, r4
    lsr	r1, r1, #1
    orr	r0, r1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r6, =font_codes
.L_loop:
    add	r0, r5, r3
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r2, r0, #1
    lsl	r0, r2, #1
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    add	r1, r0, #0
    cmp	r0, r4
    bne	.L_skip_2
    add	r0, r2, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, r3
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return
.L_skip_3:
    cmp	r4, r0
    bls	.L_skip_4
    add	r5, r2, #0
.L_skip_4:
    cmp	r4, r1
    bcs	.L_skip_5
    add	r3, r2, #0
.L_skip_5:
    add	r0, r5, r3
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r2
    bne	.L_loop
    add	r5, r3, #0
    b	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
