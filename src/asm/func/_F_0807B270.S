.file "_F_0807B270.S"
.thumb
F_0807B270:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, =DuelState
    ldrb	r2, [r3, #16]
    lsl	r1, r2, #31
    lsr	r5, r1, #31
    lsr	r6, r2, #1
    ldrb	r3, [r3, #17]
    lsl	r1, r3, #26
    lsr	r1, r1, #26
    movs	r4, #5
    cmp	r0, #1
    bne	.L_skip
    movs	r4, #4
.L_skip:
    add	r7, r4, #0
    ldr	r2, =field_positions_0
    add	r1, r6, r1
    lsl	r0, r5, #4
    sub	r0, r0, r5
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    cmp	r5, #0
    beq	.L_skip_2
    add	r0, r2, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r1, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    ldr	r5, =DuelFieldState
    ldr	r0, [r5, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_a_tiles_table
    lsl	r4, r7, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #4
    bl	F_080E3D74
    add	r3, r5, #0
    add	r3, #76
    ldr	r0, =sprites_field_cards_a_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldrh	r4, [r5, #10]
    cmp	r4, #7
    beq	.L_skip_5
    movs	r0, #15
    and	r0, r4
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_6:
    add	r0, r3, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldr	r0, =DuelFieldState + 0x4C
    movs	r1, #1
    ldrb	r2, [r0, #19]
    orr	r1, r2
    movs	r2, #16
    orr	r1, r2
    strb	r1, [r0, #19]
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #4
    sub	r1, r1, r2
    strb	r1, [r0, #14]
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    cmp	r7, #4
    beq	.L_skip_7
    cmp	r7, #5
    beq	.L_skip_8
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #7
    bl	PlaySfx
    b	.L_skip_9
.L_skip_8:
    movs	r0, #6
    bl	PlaySfx
.L_skip_9:
    ldr	r3, =DuelFieldState
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_10
    .ltorg
.L_skip_4:
    add	r4, r5, #0
    add	r4, #76
    lsl	r0, r2, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
.L_skip_10:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
