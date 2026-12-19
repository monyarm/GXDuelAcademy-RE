.file "_F_08099C84.S"
.thumb
F_08099C84:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldr	r4, =DuelFieldState
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_5
.L_skip_4:
    bl	ClearScreenFade
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #29
    lsr	r2, r0, #30
    cmp	r2, #1
    beq	.L_skip_10
    cmp	r2, #1
    bgt	.L_skip_11
    cmp	r2, #0
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_11:
    cmp	r2, #2
    beq	.L_skip_14
    b	.L_skip_13
.L_skip_12:
    ldr	r1, =REG_WINOUT
    ldr	r3, =0x00003F1F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
    ldr	r0, =REG_WIN0H
    strh	r2, [r0, #0]
    add	r0, #4
    strh	r2, [r0, #0]
    b	.L_skip_13
    .ltorg
.L_skip_10:
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x00004ABE
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x00002860
    add	r0, r3, #0
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =REG_WIN0H
    ldr	r2, =0x000039C7
    add	r1, r2, #0
    strh	r1, [r0, #0]
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #2
    bgt	.L_skip_17
    cmp	r0, #1
    beq	.L_skip_18
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    cmp	r0, #3
    beq	.L_skip_20
    b	.L_skip_19
.L_skip_18:
    ldr	r1, =REG_WIN0V
    movs	r0, #71
    b	.L_skip_15
    .ltorg
.L_skip_16:
    ldr	r1, =REG_WIN0V
    ldr	r3, =0x00001167
    add	r0, r3, #0
    b	.L_skip_15
    .ltorg
.L_skip_20:
    ldr	r1, =REG_WIN0V
    ldr	r2, =0x00004188
    add	r0, r2, #0
.L_skip_15:
    strh	r0, [r1, #0]
.L_skip_19:
    ldr	r1, =REG_WININ
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
.L_skip_13:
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
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #6
    ldrb	r3, [r4, #3]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_shadow
    movs	r2, #8
    movs	r3, #8
    bl	F_080E3D74
    bl	F_080992FC
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #8
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_21:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #6
    ldrb	r1, [r4, #3]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_22
    bl	F_080992FC
.L_skip_22:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #132
    bl	F_080E23E4
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_23
    cmp	r0, #1
    bgt	.L_skip_24
    cmp	r0, #0
    beq	.L_skip_25
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    cmp	r0, #2
    beq	.L_skip_27
    b	.L_skip_26
.L_skip_25:
    movs	r6, #159
    b	.L_skip_26
.L_skip_23:
    movs	r6, #111
    b	.L_skip_26
.L_skip_27:
    movs	r6, #206
.L_skip_26:
    ldr	r0, =VRAM + 0x4040
    ldr	r2, =duel_field_designs
    lsl	r4, r7, #2
    add	r2, r4, r2
    ldr	r5, =DuelFieldState
    ldrb	r3, [r5, #3]
    lsl	r1, r3, #29
    lsr	r1, r1, #30
    ldr	r2, [r2, #0]
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    lsl	r2, r6, #5
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x100
    ldr	r1, =duel_field_palettes
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r2, #32
    bl	LoadDataInWordChuncks
    strh	r7, [r5, #8]
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #6
    ldrb	r1, [r4, #3]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_28
    bl	F_080992FC
.L_skip_28:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #132
    bl	F_080E2378
    cmp	r0, #0
    beq	.L_skip_5
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00005FFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r4, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
