.file "_F_080BA2C4.S"
.thumb
F_080BA2C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    movs	r6, #0
    movs	r5, #85
    ldr	r0, =help_text_table
    mov	sl, r0
    mov	r9, sl
    movs	r2, #4
    add	r2, sl
    mov	ip, r2
    ldr	r7, =help_texts
    mov	r8, r7
.L_loop:
    add	r0, r6, r5
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r3, r0, #1
    lsl	r1, r3, #3
    mov	r2, sl
    add	r0, r1, r2
    ldr	r2, [r0, #0]
    cmp	r4, r2
    bne	.L_skip
    mov	r7, ip
    add	r0, r1, r7
    ldr	r0, [r0, #0]
    add	r0, r8
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r1, r6, #3
    mov	r7, r9
    add	r0, r1, r7
    ldr	r0, [r0, #0]
    cmp	r4, r0
    bne	.L_skip_2
    mov	r2, ip
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    add	r0, r8
    b	.L_return
.L_skip_2:
    lsl	r1, r5, #3
    mov	r7, sl
    add	r0, r1, r7
    ldr	r0, [r0, #0]
    cmp	r4, r0
    bne	.L_skip_3
    mov	r2, ip
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    add	r0, r8
    b	.L_return
.L_skip_3:
    cmp	r6, r5
    bne	.L_skip_4
    movs	r0, #0
    b	.L_return
.L_skip_4:
    cmp	r4, r2
    ble	.L_skip_5
    add	r6, r3, #0
.L_skip_5:
    cmp	r4, r2
    bge	.L_skip_6
    add	r5, r3, #0
.L_skip_6:
    add	r0, r6, r5
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r3
    bne	.L_loop
    add	r6, r5, #0
    b	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
