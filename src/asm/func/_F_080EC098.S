.file "_F_080EC098.S"
.thumb
F_080EC098:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    add	r5, r0, #0
    ldr	r0, =UnkRam_0203B4C0
    ldr	r2, =island_map_banks
    lsl	r1, r5, #2
    add	r1, r1, r2
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =MapScreen
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #16
    asr	r6, r0, #19
    movs	r4, #0
.L_loop:
    add	r2, r4, r6
    movs	r1, #63
    and	r1, r2
    movs	r0, #31
    and	r2, r0
    movs	r0, #32
    str	r0, [sp, #0]
    add	r0, r5, #0
    movs	r3, #64
    bl	F_080EBFF8
    add	r4, #1
    cmp	r4, #31
    bls	.L_loop
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r2, =island_map_palettes
    lsl	r1, r5, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #240
    lsl	r2, r2, #1
    bl	F_080E1CBC
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
