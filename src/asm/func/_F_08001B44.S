.file "_F_08001B44.S"
.thumb
F_08001B44:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    add	r4, r1, #0
    mov	r8, r3
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    add	r0, r2, #0
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    bl	ReturnsTwo
.L_skip:
    movs	r2, #0
    cmp	r0, #1
    bne	.L_skip_2
    movs	r2, #6
.L_skip_2:
    cmp	r6, #0
    beq	.L_return
    ldrh	r0, [r6, #4]
    cmp	r5, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r5
    add	r0, #12
    add	r7, r6, r0
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_3
    ldr	r0, =dialog_sprite_tiles_table
    lsl	r4, r4, #2
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r1, r7, #0
    add	r1, #164
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =OBJ_VRAM
    add	r1, r1, r2
    add	r5, r7, #0
    add	r5, #166
    ldrh	r2, [r5, #0]
    movs	r3, #144
    lsl	r3, r3, #6
    bl	F_08001AA4
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #1
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    ldr	r1, =dialog_sprite_palettes_table
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r2, #224
    bl	CopyData
    b	.L_return
    .ltorg
.L_loop:
    mov	r2, r8
    str	r2, [r1, #0]
    movs	r0, #182
    lsl	r0, r0, #1
    add	r1, r6, r0
    add	r1, r1, r3
    ldr	r0, =dialog_sprite_palettes_table
    add	r0, r5, r0
    ldr	r0, [r0, #0]
    str	r0, [r1, #0]
    movs	r2, #184
    lsl	r2, r2, #1
    add	r1, r6, r2
    add	r1, r1, r3
    add	r0, r7, #0
    add	r0, #164
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    str	r0, [r1, #0]
    movs	r0, #186
    lsl	r0, r0, #1
    add	r1, r6, r0
    add	r1, r1, r3
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #1
    ldr	r2, =OBJ_PLTT
    add	r0, r0, r2
    str	r0, [r1, #0]
    add	r0, r6, r3
    movs	r1, #178
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #144
    lsl	r1, r1, #6
    strh	r1, [r0, #0]
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r0, =dialog_sprite_tiles_table
    lsl	r5, r4, #2
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r4, r7, #0
    add	r4, #166
    ldrh	r2, [r4, #0]
    movs	r3, #144
    lsl	r3, r3, #6
    mov	r1, r8
    bl	CopyPixelsWithColorOffset
    movs	r2, #0
    movs	r0, #180
    lsl	r0, r0, #1
    add	r1, r6, r0
    movs	r3, #0
.L_loop_2:
    ldr	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_loop
    add	r1, #20
    add	r3, #20
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
