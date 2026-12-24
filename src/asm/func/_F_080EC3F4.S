.file "_F_080EC3F4.S"
.thumb
F_080EC3F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r5, #0
    movs	r6, #0
.L_loop:
    lsl	r4, r5, #2
    ldr	r1, =0x0000FF40
    add	r7, r1, #0
    add	r0, r4, r7
    lsl	r0, r0, #16
    asr	r0, r0, #16
    movs	r1, #240
    lsl	r1, r1, #2
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AllocateSprite
    ldr	r3, =MapAreaName
    add	r4, r4, r3
    str	r0, [r4, #0]
    movs	r1, #31
    ldrh	r2, [r0, #20]
    and	r1, r2
    strh	r1, [r0, #20]
    ldr	r1, [r4, #0]
    movs	r0, #96
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r0, [r4, #0]
    strh	r6, [r0, #4]
    ldr	r0, [r4, #0]
    strh	r6, [r0, #6]
    ldr	r1, [r4, #0]
    ldr	r0, =sprite_shapes
    ldrh	r0, [r0, #12]
    strh	r0, [r1, #10]
    ldr	r2, [r4, #0]
    movs	r0, #15
    ldrb	r1, [r2, #9]
    and	r0, r1
    movs	r1, #208
    orr	r0, r1
    strb	r0, [r2, #9]
    add	r5, #1
    cmp	r5, #5
    bls	.L_loop
    movs	r0, #0
    strh	r7, [r3, #24]
    strh	r0, [r3, #26]
    strh	r0, [r3, #28]
    strh	r0, [r3, #30]
    ldr	r0, =0x0000FFFF
    strh	r0, [r3, #32]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
