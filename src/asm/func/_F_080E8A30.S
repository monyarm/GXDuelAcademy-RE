.file "_F_080E8A30.S"
.thumb
F_080E8A30:
    push	{r4, r5, r6, lr}
    ldr	r3, =VRAM + 0xD000
    movs	r0, #1
    movs	r1, #0
    ldr	r5, =TextState
    movs	r6, #0
.L_loop_4:
    add	r4, r1, #1
    movs	r2, #1
.L_loop:
    strh	r6, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    movs	r2, #25
.L_loop_2:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_2
    movs	r2, #28
    add	r0, #6
    movs	r1, #0
.L_loop_3:
    strh	r1, [r3, #0]
    add	r3, #2
    add	r2, #1
    cmp	r2, #31
    ble	.L_loop_3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r4, #0
    cmp	r1, #31
    ble	.L_loop_4
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    movs	r0, #26
    movs	r1, #32
    bl	F_080DEE70
    movs	r0, #1
    ldrb	r1, [r5, #16]
    orr	r0, r1
    strb	r0, [r5, #16]
    movs	r0, #125
    neg	r0, r0
    ldrb	r1, [r5, #15]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r5, #15]
    ldr	r2, =font_desc_glyphs
    ldrb	r0, [r5, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r5, #4]
    ldr	r4, =str_warning
    add	r0, r4, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #104
    sub	r0, r5, r0
    ldr	r2, =0x0000220A
    movs	r1, #32
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r4, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    sub	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #32
    movs	r2, #3
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r2, =0x00002208
.ifdef REGION_JP
    sub	r4, #156
.else
    sub	r4, #136
.endif
    movs	r0, #0
    movs	r1, #48
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #0
    movs	r1, #48
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x20
    movs	r1, #0
    bl	F_080E0EA4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
