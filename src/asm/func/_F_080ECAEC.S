.file "_F_080ECAEC.S"
.thumb
F_080ECAEC:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r7, =UnkRam_03001860
    cmp	r5, #6
    bls	.L_skip
    movs	r5, #6
.L_skip:
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r7, r0, r7
    ldr	r0, =island_map_sprites_c
    ldr	r4, [r0, #8]
    lsl	r5, r5, #11
    ldr	r0, =OBJ_VRAM + 0x4000
    add	r6, r5, r0
    movs	r0, #16
    strh	r0, [r7, #18]
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r1, =OBJ_VRAM + 0x4020
    add	r0, r5, r1
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r6, #0
    bl	F_080E1CBC
    add	r4, #32
    ldr	r0, =OBJ_VRAM + 0x40E0
    add	r6, r5, r0
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r4, #64
    ldr	r1, =OBJ_VRAM + 0x41E0
    add	r6, r5, r1
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    movs	r3, #0
    ldr	r0, =table_17D7178
    ldrh	r4, [r0, #4]
    add	r2, r7, #0
    movs	r6, #31
    movs	r5, #32
.L_loop:
    ldr	r0, [r2, #0]
    strh	r4, [r0, #10]
    ldmia	r2!, {r1}
    add	r0, r6, #0
    ldrh	r7, [r1, #20]
    and	r0, r7
    orr	r0, r5
    strh	r0, [r1, #20]
    add	r3, #1
    cmp	r3, #3
    bls	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
