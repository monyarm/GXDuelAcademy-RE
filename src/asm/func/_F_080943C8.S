.file "_F_080943C8.S"
.thumb
F_080943C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r0, [sp, #0]
    ldr	r0, =OBJ_VRAM + 0x2800
    str	r0, [sp, #4]
    movs	r0, #96
    movs	r1, #2
    bl	F_080DEE70
    ldr	r4, =TextState
    movs	r1, #2
    ldrb	r3, [r4, #8]
    orr	r1, r3
    strb	r1, [r4, #8]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r4, #4]
    ldr	r2, =0x00002001
    movs	r0, #2
    movs	r1, #2
    ldr	r3, [sp, #0]
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #2
    movs	r2, #15
    ldr	r3, [sp, #0]
    bl	F_080E03B8
    movs	r7, #0
    mov	r8, r7
    movs	r0, #96
    mov	ip, r0
    movs	r0, #0
    ldr	r4, [r4, #0]
    mov	r9, r4
.L_loop_3:
    ldr	r2, [sp, #4]
    movs	r1, #0
    add	r3, r0, #1
    str	r3, [sp, #8]
    movs	r5, #1
    and	r5, r0
.L_loop_2:
    cmp	r5, #0
    beq	.L_skip
    mov	r4, ip
    lsl	r0, r4, #6
    mov	r7, r9
    add	r3, r7, r0
    movs	r0, #1
    add	ip, r0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    mov	r3, r8
    lsl	r0, r3, #6
    mov	r4, r9
    add	r3, r4, r0
    movs	r7, #1
    add	r8, r7
.L_skip_2:
    add	r1, #1
    str	r1, [sp, #12]
    movs	r6, #0
    movs	r4, #15
    ldr	r0, =0x00000FFF
    mov	sl, r0
.L_loop:
    strh	r6, [r2, #0]
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_3
    strh	r0, [r2, #0]
.L_skip_3:
    ldrb	r0, [r3, #1]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x0000FF0F
    ldrh	r7, [r2, #0]
    and	r1, r7
    strh	r1, [r2, #0]
    ldrb	r7, [r3, #1]
    lsl	r0, r7, #4
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_4:
    ldrb	r0, [r3, #2]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x0000F0FF
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldrb	r7, [r3, #2]
    lsl	r0, r7, #8
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_5:
    ldrb	r0, [r3, #3]
    cmp	r0, #0
    beq	.L_skip_6
    mov	r1, sl
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldrb	r7, [r3, #3]
    lsl	r0, r7, #12
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_6:
    add	r3, #4
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    ldr	r1, [sp, #12]
    cmp	r1, #31
    ble	.L_loop_2
    ldr	r0, [sp, #4]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    str	r0, [sp, #4]
    ldr	r0, [sp, #8]
    cmp	r0, #5
    ble	.L_loop_3
    ldr	r0, [sp, #0]
    bl	GetTextWidth
    ldr	r2, =DuelFieldState
    add	r0, #2
    strh	r0, [r2, #10]
    ldrh	r1, [r2, #10]
    movs	r0, #31
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    lsr	r0, r1, #5
    add	r0, #1
    b	.L_skip_8
    .ltorg
.L_skip_7:
    lsr	r0, r1, #5
.L_skip_8:
    strh	r0, [r2, #10]
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
