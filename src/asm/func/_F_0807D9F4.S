.file "_F_0807D9F4.S"
.thumb
F_0807D9F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    ldr	r0, =DuelState
    mov	r8, r0
    ldrb	r6, [r0, #14]
    cmp	r6, #1
    beq	.L_skip
    cmp	r6, #1
    bgt	.L_skip_2
    cmp	r6, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r6, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    add	r0, r5, #0
    movs	r1, #12
    movs	r2, #0
    movs	r3, #0
    bl	F_08009FE4
    ldr	r0, =OBJ_VRAM + 0x5000
    ldr	r1, =sprites_field_cards_b_tiles_table
    movs	r4, #22
    sub	r4, r4, r5
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    lsl	r2, r5, #1
    movs	r3, #4
    sub	r3, r3, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    movs	r2, #16
    bl	F_080E3D74
    ldr	r5, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_b_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldr	r2, =0x02800001
    add	r0, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r0, r1
    strb	r0, [r5, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    sub	r5, #76
    strh	r6, [r5, #6]
    mov	r2, r8
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r7, =DuelFieldState
    ldrh	r4, [r7, #6]
    ldr	r0, =BaseMemoryAddr
    mov	r9, r0
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    movs	r1, #4
    sub	r1, r1, r0
    add	r0, r4, #0
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    cmp	r4, #0
    bne	.L_skip_7
    movs	r0, #5
    bl	PlaySfx
.L_skip_7:
    add	r4, r7, #0
    add	r4, #76
    add	r0, r4, #0
    add	r1, r6, #0
    bl	ObjAnimeGetPattern
    lsl	r0, r5, #4
    add	r0, r0, r5
    lsl	r0, r0, #3
    movs	r1, #184
    sub	r1, r1, r0
    lsl	r2, r5, #1
    add	r2, r2, r5
    lsl	r2, r2, #4
    movs	r0, #80
    sub	r0, r0, r2
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldrh	r4, [r7, #6]
    add	r4, #1
    strh	r4, [r7, #6]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r2, r9
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    add	r1, #1
    movs	r0, #16
    bl	__divsi3
    cmp	r4, r0
    blt	.L_loop
    movs	r0, #0
    strh	r0, [r7, #6]
    mov	r1, r8
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bls	.L_loop
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r0, r5, #0
    movs	r1, #12
    movs	r2, #1
    movs	r3, #0
    bl	F_08009FE4
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #6]
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
