.file "_F_08001C78.S"
.thumb
F_08001C78:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r6, r1, #0
    add	r4, r2, #0
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    beq	.L_return
    ldrh	r2, [r5, #4]
    cmp	r7, r2
    bcs	.L_return
    movs	r0, #172
    mul	r0, r7
    add	r0, #12
    add	r7, r5, r0
    cmp	r3, #0
    bne	.L_skip
    add	r0, r6, #0
    bl	ReturnsTwo
    add	r3, r0, #0
.L_skip:
    cmp	r3, #1
    bne	.L_skip_2
    add	r4, #6
.L_skip_2:
    ldr	r3, [sp, #20]
    cmp	r3, #0
    bne	.L_skip_3
    ldr	r1, =dialog_sprite_tiles_table
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r1, r7, #0
    add	r1, #164
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r6, =OBJ_VRAM + 0x2400
    add	r1, r1, r6
    add	r2, r7, #0
    add	r2, #166
    ldrh	r2, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #5
    bl	F_08001AA4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldr	r1, [sp, #20]
    movs	r6, #144
    lsl	r6, r6, #6
    add	r0, r1, r6
    str	r0, [r2, #0]
    movs	r1, #182
    lsl	r1, r1, #1
    add	r0, r5, r1
    add	r0, r0, r4
    str	r3, [r0, #0]
    movs	r2, #184
    lsl	r2, r2, #1
    add	r1, r5, r2
    add	r1, r1, r4
    add	r0, r7, #0
    add	r0, #164
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #5
    ldr	r6, =OBJ_VRAM + 0x2400
    add	r0, r0, r6
    str	r0, [r1, #0]
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r5, r1
    add	r0, r0, r4
    str	r3, [r0, #0]
    add	r0, r5, r4
    sub	r2, #12
    add	r0, r0, r2
    movs	r1, #192
    lsl	r1, r1, #5
    strh	r1, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =dialog_sprite_tiles_table
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r3, [sp, #20]
    movs	r6, #144
    lsl	r6, r6, #6
    add	r1, r3, r6
    add	r2, r7, #0
    add	r2, #166
    ldrh	r2, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #5
    bl	CopyPixelsWithColorOffset
    movs	r0, #0
    movs	r1, #180
    lsl	r1, r1, #1
    add	r2, r5, r1
    movs	r4, #0
.L_loop_2:
    ldr	r3, [r2, #0]
    cmp	r3, #0
    beq	.L_loop
    add	r2, #20
    add	r4, #20
    add	r0, #1
    cmp	r0, #3
    bls	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
