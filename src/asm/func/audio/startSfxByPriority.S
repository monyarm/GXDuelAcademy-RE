.file "startSfxByPriority.S"
.thumb
StartSfxByPriority:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r0, =SoundDriver
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r5, [r0, r1]
    cmp	r5, #0
    blt	.L_skip
    ldr	r2, =0x00000FFF
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r4, =sfx_direct_table
    add	r0, r1, r4
    ldr	r1, [r0, #32]
    movs	r3, #255
    and	r1, r3
    and	r2, r5
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r0, [r0, #32]
    and	r0, r3
    cmp	r1, r0
    blt	.L_return
.L_skip:
    add	r0, r6, #0
    bl	StartSfx
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
