.file "_F_080BEAC8.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r1, =calendar_month_table
    sub	r0, #1
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r5, =TextState
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    add	r5, #44
    movs	r0, #1
    ldrb	r1, [r5, #0]
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    add	r0, r6, #0
    bl	F_080DE72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #64
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    ldr	r2, =0x00002007
    add	r0, r4, #0
    movs	r1, #1
    add	r3, r6, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #8
    add	r3, r6, #0
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x4800
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, =OBJ_VRAM + 0x4C00
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
