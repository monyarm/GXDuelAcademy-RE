.file "_F_080A6508.S"
.thumb
F_080A6508:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #128
    mov	r9, r1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    cmp	r1, #1
    bne	.L_skip
    ldr	r0, =exam_ui_tiles_table
    ldr	r5, [r0, #28]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =exam_ui_tiles_table
    ldr	r5, [r0, #32]
.L_skip_2:
    mov	r4, r9
    cmp	r1, #1
    bne	.L_skip_3
    ldr	r0, =exam_ui_palettes_table
    ldr	r1, [r0, #28]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =exam_ui_palettes_table
    ldr	r1, [r0, #32]
.L_skip_4:
    mov	r0, sp
    movs	r2, #64
    movs	r3, #12
    bl	F_080A4B80
    movs	r1, #0
.L_loop_2:
    movs	r2, #0
    add	r6, r1, #1
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #1
    mov	r3, sp
    add	r1, r3, r0
    ldrh	r3, [r5, #0]
    lsr	r0, r3, #8
    lsl	r0, r0, #1
    add	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
    add	r2, #1
    cmp	r2, #159
    bls	.L_loop
    cmp	r7, #1
    bne	.L_skip_5
    movs	r0, #176
    lsl	r0, r0, #2
    add	r4, r4, r0
.L_skip_5:
    add	r1, r6, #0
    cmp	r1, #4
    bls	.L_loop_2
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_6
    mov	r4, r9
    movs	r1, #0
    mov	r2, r8
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    lsl	r3, r0, #8
    orr	r3, r0
    movs	r5, #176
    lsl	r5, r5, #2
.L_loop_4:
    movs	r2, #0
    add	r6, r1, #1
.L_loop_3:
    ldrh	r1, [r4, #0]
    add	r0, r1, r3
    strh	r0, [r4, #0]
    add	r4, #2
    add	r2, #1
    cmp	r2, #159
    bls	.L_loop_3
    cmp	r7, #1
    bne	.L_skip_7
    add	r4, r4, r5
.L_skip_7:
    add	r1, r6, #0
    cmp	r1, #4
    bls	.L_loop_4
.L_skip_6:
    add	sp, #128
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
