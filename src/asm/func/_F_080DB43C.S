.file "_F_080DB43C.S"
.thumb
F_080DB43C:
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    lsl	r1, r1, #7
    neg	r0, r1
    cmp	r0, #0
    bge	.L_skip
    add	r0, #7
.L_skip:
    asr	r0, r0, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r2, r0
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    ldr	r5, =sine_table
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #1
    add	r0, r0, r5
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    mul	r0, r4
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, #255
.L_skip_2:
    asr	r0, r0, #8
    add	r3, r0, #0
    add	r3, #120
    add	r0, r2, #0
    add	r0, #32
    and	r0, r1
    lsl	r0, r0, #1
    add	r0, r0, r5
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    mul	r0, r4
    cmp	r0, #0
    bge	.L_skip_3
    add	r0, #255
.L_skip_3:
    asr	r1, r0, #8
    add	r1, #80
    ldr	r0, =UnkRam_02019ECC
    lsl	r1, r1, #16
    orr	r3, r1
    add	r1, r3, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
