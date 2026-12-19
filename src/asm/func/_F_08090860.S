.file "_F_08090860.S"
.thumb
F_08090860:
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =fx_sparkle
    movs	r2, #16
    movs	r3, #4
    bl	F_080E3D74
    ldr	r5, =DuelFieldState + 0x4C
    ldr	r1, =fx_sparkle_layout
    ldr	r2, =BaseMemoryAddr+1
    add	r0, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r5, #19]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #7
    sub	r0, r0, r1
    strb	r0, [r5, #14]
    movs	r1, #0
    cmp	r4, #0
    bne	.L_skip
    movs	r1, #1
.L_skip:
    add	r0, r5, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
