.file "blitCardSpriteDirect.S"
.thumb
BlitCardSpriteDirect:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #24
    lsr	r3, r2, #24
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #8
    ldr	r2, =card_bitmaps
    add	r6, r1, r2
    movs	r1, #0
    lsl	r2, r3, #5
    mov	r9, r2
    lsl	r0, r0, #7
    mov	sl, r0
.L_loop_2:
    lsl	r0, r1, #5
    add	r0, r8
    lsl	r0, r0, #5
    ldr	r2, =0x06010000
    add	r5, r0, r2
    add	r7, r1, #1
    ldr	r4, =0x0000013F
    add	r4, #1
.L_loop:
    ldrh	r0, [r6, #0]
    add	r6, #2
    add	r1, r3, #0
    str	r3, [sp, #0]
    bl	PaletteTransformPixel
    strh	r0, [r5, #0]
    add	r5, #2
    sub	r4, #1
    ldr	r3, [sp, #0]
    cmp	r4, #0
    bne	.L_loop
    add	r1, r7, #0
    cmp	r1, #9
    ble	.L_loop_2
    ldr	r0, =0x05000200
    add	r0, r9
    ldr	r1, =card_palettes
    add	r1, sl
    movs	r2, #128
    bl	LoadDataInWordChuncks
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
