.file "paletteTransformPixel.S"
.thumb
PaletteTransformPixel:
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r2, #240
    and	r2, r4
    lsr	r2, r2, #4
    lsr	r3, r4, #12
    add	r2, r2, r1
    lsl	r2, r2, #24
    add	r3, r3, r1
    lsl	r3, r3, #24
    ldr	r0, =0x00000F0F
    and	r0, r4
    lsr	r2, r2, #20
    orr	r0, r2
    lsr	r3, r3, #12
    orr	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
