.file "clearStampC.S"
.thumb
ClearStampC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #16
    ldr	r3, =field_c_map
    lsr	r1, r1, #15
    movs	r2, #110
    mul	r2, r0
    add	r1, r1, r2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsr	r2, r1, #12
    ldr	r3, =field_c_areas
    lsl	r1, r0, #4
    sub	r1, r1, r0
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldrb	r5, [r1, #2]
    ldrb	r6, [r1, #3]
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #1
    ldr	r1, =VRAM + 0x800
    add	r0, r0, r1
    movs	r1, #0
    cmp	r1, r6
    bge	.L_return
.L_loop_2:
    add	r4, r0, #0
    add	r4, #64
    add	r3, r1, #1
    cmp	r5, #0
    beq	.L_skip
    movs	r2, #0
    add	r1, r5, #0
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
.L_skip:
    add	r0, r4, #0
.L_loop_3:
    add	r1, r3, #0
    cmp	r1, r6
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
