.file "_F_080A533C.S"
.thumb
F_080A533C:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r4, #0
    movs	r7, #0
    movs	r5, #158
    lsl	r5, r5, #16
.L_loop:
    bl	GetCharacterWidth
    lsl	r1, r4, #1
    mul	r0, r1
    add	r0, #8
    lsl	r0, r0, #16
    asr	r0, r0, #16
    lsr	r2, r5, #16
    movs	r1, #142
    bl	AllocateSprite
    lsl	r1, r4, #2
    movs	r3, #166
    lsl	r3, r3, #3
    add	r2, r6, r3
    add	r2, r2, r1
    str	r0, [r2, #0]
    ldr	r1, =sprite_shapes
    ldrh	r1, [r1, #10]
    strh	r1, [r0, #10]
    ldr	r1, [r2, #0]
    movs	r0, #240
    ldrb	r3, [r1, #9]
    orr	r0, r3
    strb	r0, [r1, #9]
    ldr	r1, [r2, #0]
    movs	r0, #31
    ldrh	r3, [r1, #20]
    and	r0, r3
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r3, [r1, #20]
    and	r0, r3
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    movs	r0, #128
    lsl	r0, r0, #15
    add	r5, r5, r0
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
