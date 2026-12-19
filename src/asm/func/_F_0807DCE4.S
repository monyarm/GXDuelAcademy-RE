.file "_F_0807DCE4.S"
.thumb
F_0807DCE4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r3, =DuelState
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
    lsr	r6, r1, #1
    ldrb	r1, [r3, #21]
    lsl	r0, r1, #26
    lsr	r5, r0, #26
    ldr	r1, =field_positions_3
    add	r2, r6, r5
    lsl	r0, r4, #4
    sub	r0, r0, r4
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r2, r0, r1
    add	r1, #4
    add	r0, r0, r1
    ldrh	r7, [r0, #0]
    ldrh	r0, [r2, #0]
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldrb	r0, [r3, #15]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    lsl	r0, r4, #7
    orr	r0, r6
    lsl	r1, r5, #8
    orr	r0, r1
    bl	F_08008C6C
    bl	F_08091FCC
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_b_tiles_table
    ldr	r1, [r1, #104]
    movs	r2, #16
    movs	r3, #4
    bl	F_080E3D74
    ldr	r3, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_b_layouts_table
    ldr	r1, [r0, #104]
    cmp	r4, #7
    beq	.L_skip_4
    movs	r0, #15
    and	r0, r4
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_5:
    add	r0, r3, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldr	r4, =DuelFieldState + 0x4C
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #16
    orr	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #19]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    movs	r1, #4
    sub	r1, r1, r0
    movs	r5, #0
    strb	r1, [r4, #14]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    sub	r4, #76
    strh	r5, [r4, #6]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    movs	r0, #13
    bl	PlaySfx
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r4, =DuelFieldState
    ldrh	r0, [r4, #6]
    add	r1, r0, #1
    strh	r1, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #4
    sub	r1, r1, r2
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r2, r0, #1
    add	r2, r2, r0
    ldr	r0, =0x0000FFF4
    add	r2, r2, r0
    lsl	r1, r7, #16
    asr	r1, r1, #16
    add	r1, r1, r2
    add	r4, #76
    lsl	r1, r1, #16
    mov	r0, r8
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
