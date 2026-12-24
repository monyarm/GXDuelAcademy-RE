.file "showCardLeaveLayout0.S"
.thumb
ShowCardLeaveLayout0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, =DuelState
    ldrb	r2, [r3, #16]
    lsl	r1, r2, #31
    lsr	r4, r1, #31
    lsr	r7, r2, #1
    ldrb	r3, [r3, #17]
    lsl	r1, r3, #26
    lsr	r3, r1, #26
    movs	r1, #26
    cmp	r0, #1
    bne	.L_skip
    movs	r1, #23
.L_skip:
    mov	r8, r1
    ldr	r2, =field_positions_3
    add	r1, r7, r3
    lsl	r0, r4, #4
    sub	r0, r0, r4
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r6, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r5, [r0, #0]
    cmp	r7, #5
    beq	.L_skip_2
    cmp	r7, #10
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_5
    cmp	r4, #1
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_5:
    cmp	r3, #2
    bne	.L_skip_7
    add	r0, r5, #4
    b	.L_skip_8
.L_skip_7:
    sub	r0, r5, #4
    b	.L_skip_8
.L_skip_6:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r0, r5, #0
    sub	r0, #8
    b	.L_skip_8
.L_skip_3:
    lsl	r1, r4, #1
    add	r2, r1, #4
    lsl	r0, r6, #16
    asr	r0, r0, #16
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r1, #12
    lsl	r0, r5, #16
    asr	r0, r0, #16
    sub	r0, r0, r1
.L_skip_8:
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_4:
    mov	r0, r8
    cmp	r0, #26
    bne	.L_skip_9
    add	r0, r6, #0
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_9:
    ldr	r7, =DuelFieldState
    ldr	r0, [r7, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_10
    cmp	r0, #1
    beq	.L_skip_11
.L_loop:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_10:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_b_tiles_table
    mov	r2, r8
    lsl	r4, r2, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    add	r3, r7, #0
    add	r3, #76
    ldr	r0, =sprites_field_cards_b_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldrh	r4, [r7, #10]
    cmp	r4, #7
    beq	.L_skip_12
    movs	r0, #15
    and	r0, r4
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_13:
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
    ldr	r1, =SaveData
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #4
    sub	r1, r1, r2
    strb	r1, [r0, #14]
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r0, r8
    cmp	r0, #23
    beq	.L_skip_14
    cmp	r0, #26
    beq	.L_skip_15
    b	.L_skip_16
    .ltorg
.L_skip_14:
    movs	r0, #7
    bl	PlaySfx
    b	.L_skip_16
.L_skip_15:
    movs	r0, #6
    bl	PlaySfx
.L_skip_16:
    ldr	r2, =DuelFieldState
    movs	r0, #0
    strh	r0, [r2, #6]
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_17
    .ltorg
.L_skip_11:
    ldrh	r0, [r7, #6]
    add	r1, r0, #1
    strh	r1, [r7, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =SaveData
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #4
    sub	r1, r1, r2
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r1, r8
    cmp	r1, #26
    bne	.L_skip_18
    lsl	r1, r0, #1
    add	r1, r1, r0
    sub	r1, #12
    lsl	r0, r5, #16
    asr	r0, r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_18:
    add	r4, r7, #0
    add	r4, #76
    lsl	r0, r5, #16
    orr	r6, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_loop
.L_skip_17:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
