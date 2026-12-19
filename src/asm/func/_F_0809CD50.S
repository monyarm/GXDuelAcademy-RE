.file "_F_0809CD50.S"
.thumb
F_0809CD50:
    push	{r4, r5, lr}
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x0000384C
    add	r4, r0, r1
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #20
    lsr	r0, r0, #20
    bl	LoadPlaceName
    add	r5, r0, #0
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_212
    add	r0, r0, r1
    add	r1, #129
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    ldr	r0, =0x00000FFF
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #11
    bne	.L_skip
    ldr	r5, =location_title_zane
.L_skip:
    ldr	r0, =VRAM + 0xA480
    ldr	r1, =location_banner_set
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xE000
    ldr	r1, =location_banner_set + 8
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x1A0
    ldr	r1, =location_banner_set + 4
    ldr	r1, [r1, #0]
    movs	r2, #32
    bl	F_080E1CBC
    cmp	r5, #0
    beq	.L_skip_2
    movs	r0, #24
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #1
    ldrb	r3, [r2, #16]
    orr	r0, r3
    strb	r0, [r2, #16]
    movs	r1, #2
    ldrb	r0, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r2, #15]
    and	r0, r3
    strb	r0, [r2, #15]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r2, =0x00000101
    movs	r0, #0
    movs	r1, #0
    add	r3, r5, #0
    bl	F_080E03A0
    lsl	r0, r0, #16
    lsr	r0, r0, #17
    movs	r4, #96
    sub	r4, r4, r0
    ldr	r2, =0x0000210F
    add	r0, r4, #0
    movs	r1, #2
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r2, #129
    lsl	r2, r2, #1
    add	r0, r4, #0
    movs	r1, #2
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0xA4E0
    movs	r1, #0
    bl	F_080E0FC8
.L_skip_2:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
