.file "_F_080955A8.S"
.thumb
    push	{r4, r5, lr}
    movs	r5, #15
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x097D7B9C
    ldr	r1, =0x020278D0
    ldr	r2, =0x00000814
    add	r1, r1, r2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =type_ptr_table_main
    ldr	r1, =0x020278D0
    ldr	r3, =0x00000814
    add	r1, r1, r3
.L_skip_2:
    ldrh	r1, [r1, #0]
    add	r1, #1
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r4, [r1, #0]
    ldr	r0, =0x05000380
    ldr	r1, =ui_duel_cursor_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x020278D0
    ldr	r2, =0x00000812
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    ldr	r3, =0x00000814
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_3
    movs	r5, #3
.L_skip_3:
    movs	r0, #26
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, =0x02006190
    ldr	r0, =0x080000AE
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    ldr	r2, =0x0000200B
    movs	r0, #2
    movs	r1, #2
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #2
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =0x06016800
    movs	r1, #0
    bl	F_080E0EA4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
