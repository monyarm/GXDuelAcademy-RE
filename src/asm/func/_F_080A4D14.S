.file "_F_080A4D14.S"
.thumb
F_080A4D14:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    add	r2, r7, #0
    add	r2, #88
    ldr	r1, =TextState
    ldr	r0, [r1, #0]
    ldr	r3, =0x0000FDFE
    add	r4, r0, r3
    add	r3, r4, #0
    ldrb	r0, [r2, #0]
    add	r6, r1, #0
    ldr	r5, =font_desc_glyphs
    cmp	r0, #0
    beq	.L_skip
.L_loop:
    cmp	r0, #64
    bne	.L_skip_2
    ldrb	r0, [r2, #1]
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_2
    add	r2, #2
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldrb	r0, [r2, #0]
    strb	r0, [r3, #0]
    add	r2, #1
    add	r3, #1
.L_skip_3:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    movs	r0, #0
    strb	r0, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #2
    ldrb	r0, [r6, #8]
    orr	r1, r0
    strb	r1, [r6, #8]
    movs	r0, #1
    ldrb	r2, [r6, #16]
    orr	r0, r2
    strb	r0, [r6, #16]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    str	r0, [r6, #4]
    movs	r0, #20
    movs	r1, #20
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasClip
    movs	r0, #1
    cmp	r0, #1
    bne	.L_skip_4
    movs	r2, #132
    lsl	r2, r2, #1
    movs	r1, #1
    add	r3, r4, #0
    bl	DrawText
    ldrh	r2, [r6, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    sub	r1, #1
    ldr	r3, =0x000003FF
    add	r5, r3, #0
    and	r1, r5
    lsl	r1, r1, #2
    ldr	r4, =0xFFFFF003
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #10]
    ldr	r2, =0x00000107
    add	r3, r7, #0
    add	r3, #88
    movs	r0, #0
    movs	r1, #0
    bl	DrawText
    ldrh	r1, [r6, #10]
    lsl	r0, r1, #20
    lsr	r0, r0, #22
    add	r0, #1
    and	r0, r5
    lsl	r0, r0, #2
    and	r4, r1
    orr	r4, r0
    strh	r4, [r6, #10]
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r2, =0x00000107
    add	r3, r7, #0
    add	r3, #88
    movs	r0, #0
    movs	r1, #0
    bl	DrawText
.L_skip_5:
    ldr	r0, =VRAM + 0x20
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r0, =TextState
    ldrh	r0, [r0, #14]
    lsl	r0, r0, #22
    lsr	r0, r0, #22
    add	r1, r7, #0
    add	r1, #76
    strh	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
