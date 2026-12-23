.file "_F_080818F8.S"
.thumb
F_080818F8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    ldr	r4, [sp, #32]
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    lsl	r1, r1, #24
    lsr	r6, r1, #24
    lsl	r2, r2, #24
    lsr	r7, r2, #24
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    mov	r8, r3
    lsl	r4, r4, #16
    lsr	r1, r4, #16
    cmp	r5, #0
.L_loop:
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    b	.L_skip_3
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x11C0
    lsl	r1, r1, #7
    ldr	r2, =sprites_field_hands_c + 0x1000
    add	r1, r1, r2
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3DA8
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =OBJ_VRAM + 0x11C0
    lsl	r1, r1, #7
    ldr	r2, =sprites_field_hands_c + 0x1800
    add	r1, r1, r2
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3DA8
.L_skip_3:
    movs	r0, #1
    mov	r9, r0
    add	r0, r6, #0
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r7
    orr	r0, r1
    mov	r2, r8
    lsl	r1, r2, #8
    orr	r0, r1
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_4
    ldr	r0, =UnkRam_02028240
    strb	r1, [r0, #6]
.L_skip_4:
    add	r0, r4, #0
    bl	F_08080BE8
    lsl	r1, r0, #16
    lsr	r2, r1, #16
    lsr	r3, r0, #16
    cmp	r5, #0
    beq	.L_skip_5
    add	r0, r2, #0
    sub	r0, #24
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    sub	r0, #24
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_5:
    ldr	r1, =UnkRam_02028240
    mov	r0, r9
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    lsl	r0, r3, #16
    orr	r2, r0
    add	r0, r2, #0
    movs	r1, #128
    movs	r2, #142
    bl	AddOamEntry
.L_skip_6:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
