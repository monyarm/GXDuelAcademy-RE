.file "_F_08094E64.S"
.thumb
F_08094E64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	sl, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    str	r1, [sp, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    ldr	r0, =OBJ_VRAM + 0x1680
    ldr	r4, =ui_duel_small_icons
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2740
    movs	r1, #224
    lsl	r1, r1, #3
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	LoadTiles2D
    movs	r5, #0
    ldr	r2, [sp, #0]
    cmp	r5, r2
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [sp, #4]
    lsl	r0, r0, #5
    str	r0, [sp, #12]
.L_loop_2:
    movs	r7, #0
    add	r1, r5, #1
    str	r1, [sp, #8]
    cmp	r7, sl
    bge	.L_skip_3
    lsl	r0, r5, #5
    ldr	r2, [sp, #4]
    add	r0, r2, r0
    lsl	r0, r0, #5
    mov	r9, r0
    ldr	r0, [sp, #12]
    ldr	r1, =OBJ_VRAM
    add	r6, r0, r1
    ldr	r2, [sp, #0]
    sub	r2, #1
    mov	r8, r2
    add	r4, r1, #0
    add	r4, r9
.L_loop:
    cmp	r7, #0
    bne	.L_skip_4
    cmp	r5, #0
    bne	.L_skip_5
    ldr	r1, [sp, #12]
    ldr	r2, =OBJ_VRAM
    add	r0, r1, r2
    ldr	r1, =ui_duel_lp_bar_a
    b	.L_skip_6
    .ltorg
.L_skip_5:
    cmp	r5, r8
    bne	.L_skip_7
    ldr	r0, =OBJ_VRAM
    add	r0, r9
    ldr	r1, =ui_duel_lp_bar_b + 0x40
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r0, =OBJ_VRAM
    add	r0, r9
    ldr	r1, =ui_duel_lp_bar_a + 0x80
    b	.L_skip_6
    .ltorg
.L_skip_4:
    mov	r0, sl
    sub	r0, #1
    cmp	r7, r0
    bne	.L_skip_8
    cmp	r5, #0
    bne	.L_skip_9
    add	r0, r6, #0
    ldr	r1, =ui_duel_lp_bar_a + 0x40
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r5, r8
    bne	.L_skip_10
    add	r0, r4, #0
    ldr	r1, =ui_duel_lp_bar_b + 0x80
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r0, r4, #0
    ldr	r1, =ui_duel_lp_bar_b
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r5, #0
    bne	.L_skip_11
    add	r0, r6, #0
    ldr	r1, =ui_duel_lp_bar_a + 0x20
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    cmp	r5, r8
    bne	.L_skip_12
    add	r0, r4, #0
    ldr	r1, =ui_duel_lp_bar_b + 0x60
.L_skip_6:
    movs	r2, #1
    movs	r3, #1
    bl	LoadTiles2D
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    add	r0, r4, #0
    ldr	r1, =ui_duel_bar_tile
    movs	r2, #1
    movs	r3, #1
    bl	LoadTiles2D
.L_skip_13:
    add	r4, #32
    add	r6, #32
    add	r7, #1
    cmp	r7, sl
    blt	.L_loop
.L_skip_3:
    ldr	r5, [sp, #8]
    ldr	r0, [sp, #0]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
