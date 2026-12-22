.file "_F_080A843C.S"
.thumb
F_080A843C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r7, #0
    .ifdef REGION_JP
    movs	r6, #0
    .else
    movs	r6, #1
    .endif
    ldr	r1, =D_097EDB44
    mov	sl, r1
    ldr	r2, =pack_bitmap_table - 0x2
    mov	r9, r2
    ldr	r1, =ScreenWork + 0x4
    add	r0, r0, r1
    mov	r8, r0
.L_loop:
    add	r0, r7, r6
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r5, r0, #1
    lsl	r0, r5, #2
    add	r0, sl
    ldr	r0, [r0, #0]
    mov	r2, r9
    add	r1, r0, r2
    mov	r0, r8
    bl	F_080A83F8
    add	r4, r0, #0
    cmp	r4, #0
    beq	.L_skip
    lsl	r0, r7, #2
    add	r0, sl
    ldr	r0, [r0, #0]
    mov	r2, r9
    add	r1, r0, r2
    mov	r0, r8
    bl	F_080A83F8
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r6, #2
    add	r0, sl
    ldr	r0, [r0, #0]
    mov	r2, r9
    add	r1, r0, r2
    mov	r0, r8
    bl	F_080A83F8
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r7, r6
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return
.L_skip_3:
    cmp	r4, #0
    ble	.L_skip_4
    add	r7, r5, #0
.L_skip_4:
    cmp	r4, #0
    bge	.L_skip_5
    add	r6, r5, #0
.L_skip_5:
    add	r0, r7, r6
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r5
    bne	.L_loop
    add	r7, r6, #0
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
