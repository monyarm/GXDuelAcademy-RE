.file "_F_080EC48C.S"
.thumb
F_080EC48C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =UnkRam_03002F40
    ldrh	r1, [r0, #32]
    mov	r9, r1
    ldrh	r1, [r0, #30]
    add	r6, r0, #0
    cmp	r1, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #1
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    b	.L_return
    .ltorg
.L_skip_3:
    cmp	r1, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r1, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_return
.L_skip_4:
    movs	r2, #0
    mov	r8, r2
    ldr	r3, =UnkRam_03002ED0
    ldr	r4, =TextState
    mov	r9, r4
    ldr	r2, =table_17D7A7C
    movs	r7, #0
    mov	sl, r7
.L_loop_2:
    ldrh	r0, [r2, #0]
    lsl	r1, r0, #4
    ldr	r0, [r3, #4]
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldrh	r4, [r2, #2]
    lsl	r1, r4, #4
    ldr	r0, [r3, #8]
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    ldr	r0, =MapScreen
    mov	r7, r8
    lsl	r1, r7, #1
    add	r0, #16
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip_10
.L_skip_12:
    ldr	r0, =island_map_sprites_c
    ldr	r4, [r0, #4]
    ldr	r5, =OBJ_VRAM + 0x7A80
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #2
    bl	F_080E3D74
    add	r4, r5, #0
    ldr	r5, =OBJ_VRAM + 0x7800
    movs	r6, #0
    movs	r7, #128
    lsl	r7, r7, #3
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r0, r5, #0
    add	r0, #32
    add	r1, r5, #0
    movs	r2, #152
    lsl	r2, r2, #2
    bl	F_080E1CBC
    add	r4, r4, r7
    add	r5, r5, r7
    add	r6, #1
    cmp	r6, #1
    bls	.L_loop
    ldr	r5, =OBJ_VRAM + 0x7800
    ldr	r0, =island_map_sprites_c + 16
    ldr	r1, [r0, #0]
    ldr	r0, =OBJ_PLTT + 0x1A0
    movs	r2, #32
    bl	F_080E1CBC
    movs	r0, #22
    movs	r1, #2
    bl	F_080DEE70
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    mov	r2, r9
    ldrb	r2, [r2, #16]
    and	r0, r2
    mov	r3, r9
    strb	r0, [r3, #16]
    movs	r1, #2
    ldrb	r4, [r3, #8]
    orr	r1, r4
    strb	r1, [r3, #8]
    movs	r7, #125
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r2, [r3, #15]
    and	r0, r2
    strb	r0, [r3, #15]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r3, =font_desc_glyphs
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    mov	r4, r9
    str	r0, [r4, #4]
    ldr	r4, =table_17D7A7C
    add	r4, sl
    ldrh	r0, [r4, #4]
    bl	LoadAreaName
    add	r3, r0, #0
    movs	r0, #9
    movs	r1, #3
    movs	r2, #129
    lsl	r2, r2, #1
    bl	F_080E03B8
    ldrh	r0, [r4, #4]
    bl	LoadAreaName
    add	r3, r0, #0
    movs	r0, #8
    movs	r1, #2
    ldr	r2, =0x00000101
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #0
    bl	F_080E0FC8
    ldr	r1, =UnkRam_03002F40
    mov	r7, r8
    strh	r7, [r1, #32]
    movs	r0, #1
    strh	r0, [r1, #30]
    movs	r0, #10
    strh	r0, [r1, #28]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r2, #16
    movs	r0, #16
    add	sl, r0
    movs	r1, #1
    add	r8, r1
    mov	r4, r8
    cmp	r4, #7
    bhi	.L_skip_13
    b	.L_loop_2
.L_skip_13:
    movs	r7, #0
    mov	r8, r7
    movs	r0, #128
    lsl	r0, r0, #2
    add	r3, r0, #0
    ldr	r2, =UnkRam_03002F40
.L_loop_3:
    ldmia	r2!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    movs	r1, #1
    add	r8, r1
    mov	r7, r8
    cmp	r7, #5
    bls	.L_loop_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r0, [r6, #28]
    sub	r0, #1
    strh	r0, [r6, #28]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_14
    movs	r1, #0
.L_skip_14:
    strh	r1, [r6, #28]
    movs	r0, #28
    ldrsh	r1, [r6, r0]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #6
    movs	r1, #10
    bl	BiosDiv
    movs	r1, #0
    mov	r8, r1
    movs	r4, #0
    ldr	r5, =0x0000FCFF
    add	r3, r6, #0
    neg	r2, r0
.L_loop_4:
    ldr	r0, [r3, #0]
    strh	r2, [r0, #0]
    ldr	r0, [r3, #0]
    strh	r4, [r0, #2]
    ldmia	r3!, {r1}
    add	r0, r5, #0
    ldrh	r7, [r1, #12]
    and	r0, r7
    strh	r0, [r1, #12]
    add	r2, #32
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    cmp	r1, #5
    bls	.L_loop_4
    ldrh	r4, [r6, #28]
    movs	r2, #28
    ldrsh	r0, [r6, r2]
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #2
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, =table_17D7A7C
    mov	r3, r9
    lsl	r0, r3, #4
    add	r2, r0, r1
    ldrh	r7, [r2, #0]
    lsl	r1, r7, #4
    ldr	r3, =UnkRam_03002ED0
    ldr	r0, [r3, #4]
    cmp	r1, r0
    bne	.L_skip_17
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #4
    ldr	r0, [r3, #8]
    cmp	r1, r0
    beq	.L_return
.L_skip_17:
    movs	r0, #10
    sub	r0, r0, r4
    strh	r0, [r6, #28]
    movs	r0, #3
    b	.L_skip_16
    .ltorg
.L_skip_6:
    ldr	r1, =table_17D7A7C
    mov	r2, r9
    lsl	r0, r2, #4
    add	r2, r0, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #4
    ldr	r3, =UnkRam_03002ED0
    ldr	r0, [r3, #4]
    cmp	r1, r0
    bne	.L_skip_18
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #4
    ldr	r0, [r3, #8]
    cmp	r1, r0
    beq	.L_return
.L_skip_18:
    movs	r0, #3
    strh	r0, [r6, #30]
    movs	r0, #10
    strh	r0, [r6, #28]
    b	.L_return
    .ltorg
.L_skip_8:
    ldrh	r0, [r6, #28]
    sub	r0, #1
    strh	r0, [r6, #28]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_19
    movs	r1, #0
.L_skip_19:
    strh	r1, [r6, #28]
    movs	r4, #28
    ldrsh	r0, [r6, r4]
    movs	r1, #10
    sub	r1, r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #6
    movs	r1, #10
    bl	BiosDiv
    movs	r7, #0
    mov	r8, r7
    movs	r3, #0
    add	r2, r6, #0
    neg	r1, r0
.L_loop_5:
    ldr	r0, [r2, #0]
    strh	r1, [r0, #0]
    ldmia	r2!, {r0}
    strh	r3, [r0, #2]
    add	r1, #32
    movs	r0, #1
    add	r8, r0
    mov	r4, r8
    cmp	r4, #5
    bls	.L_loop_5
    movs	r7, #28
    ldrsh	r0, [r6, r7]
    cmp	r0, #0
    bne	.L_return
    movs	r0, #0
    mov	r8, r0
    movs	r1, #128
    lsl	r1, r1, #2
    add	r3, r1, #0
    add	r2, r6, #0
.L_loop_6:
    ldmia	r2!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    movs	r7, #1
    add	r8, r7
    mov	r0, r8
    cmp	r0, #5
    bls	.L_loop_6
    ldr	r0, =0x0000FFFF
    strh	r0, [r6, #32]
    movs	r0, #0
.L_skip_16:
    strh	r0, [r6, #30]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
