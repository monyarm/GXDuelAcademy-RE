.file "_F_080E77D8.S"
.thumb
F_080E77D8:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #250
    lsl	r1, r1, #1
    add	r5, r0, r1
    ldrh	r3, [r5, #0]
    lsl	r0, r3, #18
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #136
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #4
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    bl	FadeScreenToBlack
    ldr	r0, =ScreenWork + 0x10
    bl	F_080E137C
    movs	r3, #192
    lsl	r3, r3, #19
    movs	r0, #32
    movs	r2, #128
    lsl	r2, r2, #3
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    ldr	r0, =VRAM + 0x4400
    movs	r1, #160
    lsl	r1, r1, #7
    bl	FastClearMemory
    ldr	r2, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #32
    movs	r1, #20
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =str_item_8
    movs	r0, #33
    movs	r1, #9
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #32
    movs	r1, #8
    movs	r2, #5
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r3, =str_item_7
    movs	r0, #16
    movs	r1, #32
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, =str_item_6
    movs	r0, #16
    movs	r1, #48
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, =str_item_5
    movs	r0, #16
    movs	r1, #64
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, =str_item_4
    movs	r0, #16
    movs	r1, #80
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, =str_item_3
    movs	r0, #16
    movs	r1, #96
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, =str_duel
    movs	r0, #16
    movs	r1, #112
    movs	r2, #7
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x4400
    movs	r1, #0
    bl	F_080E0A84
    ldr	r4, =UnkRam_0200A200
    ldrh	r0, [r4, #2]
    bl	F_080E75E0
    ldrh	r0, [r4, #16]
    bl	F_080E7640
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
