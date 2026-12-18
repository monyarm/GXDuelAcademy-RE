.file "_F_0807BA34.S"
.thumb
F_0807BA34:
    push	{r4, r5, lr}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r5, =DuelState
    ldrb	r0, [r5, #14]
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #10
    bl	F_080E6D88
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x4000
    lsl	r1, r4, #1
    add	r1, r1, r4
    add	r1, #17
    lsl	r1, r1, #9
    ldrb	r3, [r5, #14]
    lsr	r2, r3, #3
    lsl	r2, r2, #7
    ldr	r3, =sprites_field_hands_a
    add	r2, r2, r3
    add	r1, r1, r2
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3DA8
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #96
    sub	r0, r0, r1
    lsl	r0, r0, #16
    movs	r1, #120
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    movs	r1, #128
    bl	F_080E2DF4
    ldrb	r1, [r5, #14]
    add	r1, #1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strb	r0, [r5, #14]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #31
    bhi	.L_skip_2
    movs	r0, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_skip_3:
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
