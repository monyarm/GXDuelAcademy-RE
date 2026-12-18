.file "_F_080A6460.S"
.thumb
F_080A6460:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    cmp	r0, #1
    bne	.L_skip
    ldr	r0, =exam_ui_tiles_table
    ldr	r5, [r0, #28]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =exam_ui_tiles_table
    ldr	r5, [r0, #32]
.L_skip_2:
    mov	r4, sl
    movs	r6, #0
    movs	r7, #160
    lsl	r7, r7, #1
.L_loop:
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r7, #0
    bl	F_080E1CBC
    add	r5, r5, r7
    mov	r0, r8
    cmp	r0, #1
    bne	.L_skip_3
    movs	r1, #128
    lsl	r1, r1, #3
    add	r4, r4, r1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #160
    lsl	r0, r0, #1
    add	r4, r4, r0
.L_skip_4:
    add	r6, #1
    cmp	r6, #4
    bls	.L_loop
    mov	r1, r9
    cmp	r1, #0
    beq	.L_return
    mov	r4, sl
    movs	r6, #0
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    lsl	r2, r0, #8
    orr	r2, r0
    movs	r5, #176
    lsl	r5, r5, #2
.L_loop_3:
    movs	r1, #0
    add	r3, r6, #1
.L_loop_2:
    ldrh	r6, [r4, #0]
    add	r0, r6, r2
    strh	r0, [r4, #0]
    add	r4, #2
    add	r1, #1
    cmp	r1, #159
    bls	.L_loop_2
    mov	r0, r8
    cmp	r0, #1
    bne	.L_skip_5
    add	r4, r4, r5
.L_skip_5:
    add	r6, r3, #0
    cmp	r6, #4
    bls	.L_loop_3
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
