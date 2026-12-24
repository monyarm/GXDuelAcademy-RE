.file "_F_080ED064.S"
.thumb
F_080ED064:
    push	{r4, r5, lr}
    sub	sp, #4
    movs	r0, #0
    movs	r1, #0
    bl	LoadMailIcon
    movs	r0, #4
    movs	r1, #28
    movs	r2, #0
    bl	AllocateSprite
    ldr	r4, =MapBand
    str	r0, [r4, #0]
    ldr	r1, =sprite_shapes
    ldrh	r1, [r1, #12]
    strh	r1, [r0, #10]
    ldr	r1, [r4, #0]
    movs	r0, #15
    ldrb	r2, [r1, #9]
    and	r0, r2
    strb	r0, [r1, #9]
    ldr	r1, [r4, #0]
    movs	r2, #192
    lsl	r2, r2, #3
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r4, #0]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    add	r5, r4, #0
    ldmia	r5!, {r1}
    movs	r0, #96
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    movs	r0, #4
    movs	r1, #1
    bl	DrawYouHaveMail
    ldr	r1, =0x001C00F0
    ldr	r2, =0x0002001C
    ldr	r3, =0x00010004
    movs	r0, #192
    lsl	r0, r0, #3
    str	r0, [sp, #0]
    add	r0, r5, #0
    bl	CreateSprites
    strh	r0, [r4, #34]
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
