.file "_F_080DEAA4.S"
.thumb
F_080DEAA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r2, [sp, #4]
    mov	sl, r3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    ldr	r2, =font_desc_height
    ldr	r7, =TextState
    ldrb	r0, [r7, #8]
    lsl	r4, r0, #30
    lsr	r0, r4, #31
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    mov	ip, r0
    ldr	r2, =font_desc_width
    lsr	r0, r4, #31
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [sp, #8]
    lsl	r0, r1, #8
    lsr	r0, r0, #24
    mov	r8, r0
    lsr	r5, r1, #24
    mov	r1, r8
    asr	r1, r1, #3
    mov	r9, r1
    add	r0, r5, #0
    cmp	r5, #0
    bge	.L_skip
    add	r0, r5, #7
.L_skip:
    asr	r6, r0, #3
    add	r3, r9
    ldrh	r7, [r7, #8]
    lsl	r2, r7, #22
    ldr	r0, =font_desc_glyphs
    lsr	r1, r4, #31
    lsl	r1, r1, #2
    add	r1, r1, r0
    mov	r4, ip
    mov	r0, sl
    mul	r0, r4
    lsl	r0, r0, #1
    ldr	r1, [r1, #0]
    add	r1, r1, r0
    str	r1, [sp, #12]
    lsr	r2, r2, #24
    add	r0, r6, #0
    mul	r0, r2
    add	r0, r3, r0
    lsl	r0, r0, #5
    ldr	r7, =VRAM + 0x4000
    add	r0, r0, r7
    mov	r2, r9
    lsl	r1, r2, #3
    mov	r4, r8
    sub	r4, r4, r1
    mov	r8, r4
    lsl	r1, r6, #3
    sub	r5, r5, r1
    lsl	r1, r5, #2
    add	r4, r0, r1
    mov	sl, r3
    mov	r7, ip
    cmp	r7, #0
    ble	.L_skip_2
    add	r6, #1
    mov	r9, r6
    mov	r6, ip
.L_loop:
    ldr	r0, [sp, #4]
    str	r0, [sp, #0]
    add	r0, r4, #0
    mov	r1, r8
    movs	r3, #16
    ldr	r7, [sp, #8]
    sub	r2, r3, r7
    ldr	r3, [sp, #12]
    bl	F_080DEA2C
    add	r5, #1
    cmp	r5, #7
    ble	.L_skip_3
    ldr	r0, =TextState
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r0, sl
    lsl	r0, r0, #5
    ldr	r2, =VRAM + 0x4000
    add	r4, r0, r2
    movs	r5, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r4, #4
.L_skip_4:
    ldr	r3, [sp, #12]
    add	r3, #2
    str	r3, [sp, #12]
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
