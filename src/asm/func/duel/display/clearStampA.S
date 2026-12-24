.file "clearStampA.S"
.thumb
ClearStampA:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #16
    ldr	r3, =field_a_map
    lsr	r1, r1, #15
    movs	r2, #110
    mul	r2, r0
    add	r1, r1, r2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsr	r2, r1, #12
    ldr	r3, =field_a_areas
    lsl	r1, r0, #4
    sub	r1, r1, r0
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldrb	r6, [r1, #2]
    ldrb	r2, [r1, #3]
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #1
    ldr	r1, =VRAM + 0x800
    add	r5, r0, r1
    cmp	r2, #0
    beq	.L_return
    add	r4, r2, #0
.L_loop:
    add	r0, r5, #0
    lsl	r1, r6, #1
    bl	FastClearMemory
    add	r5, #64
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
