.file "_F_080D67C8.S"
.thumb
F_080D67C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r1, =card_stats
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip
    cmp	r0, #21
    blt	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r2, r0
    lsr	r4, r2, #17
    cmp	r4, #0
    beq	.L_return
    ldr	r1, =ui_duel_subtype_marks_pal_main
    ldr	r0, =ui_duel_subtype_marks
    mov	r8, r0
    sub	r0, r4, #1
    lsl	r0, r0, #5
    add	r8, r0
    ldr	r0, =PLTT + 0xC0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x00150058
    ldr	r3, =0x040E0002
    movs	r1, #96
    mov	r2, r8
    bl	DrawTile4bppOn8bpp
    b	.L_return
    .ltorg
.L_skip:
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r4, r0, #25
    ldr	r0, =ui_system_debug_font + 0x20
    mov	r8, r0
    movs	r5, #0
    cmp	r5, r4
    bge	.L_return
    movs	r7, #176
    lsl	r7, r7, #13
    movs	r6, #0
.L_loop:
    lsl	r1, r5, #3
    movs	r0, #92
    sub	r0, r0, r1
    orr	r0, r7
    cmp	r4, #9
    bls	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    bl	__divsi3
    add	r0, #20
    orr	r0, r7
.L_skip_2:
    movs	r1, #0
    mov	r2, r8
    ldr	r3, =0x040E0002
    bl	DrawTile4bppOn8bpp
    add	r6, #80
    add	r5, #1
    cmp	r5, r4
    blt	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
