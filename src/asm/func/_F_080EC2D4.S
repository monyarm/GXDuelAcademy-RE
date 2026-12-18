.file "_F_080EC2D4.S"
.thumb
F_080EC2D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r5, =UnkRam_03001800
    movs	r6, #0
    ldr	r0, =MapScreen
    mov	r8, r0
.L_loop_2:
    add	r0, r6, #0
    movs	r1, #4
    bl	BiosMod
    add	r4, r0, #0
    add	r0, r6, #0
    movs	r1, #4
    bl	BiosDiv
    lsl	r4, r4, #1
    lsl	r0, r0, #6
    add	r7, r4, r0
    ldr	r2, [r5, #0]
    ldr	r0, =table_17D7A7C
    lsl	r1, r6, #4
    add	r1, r1, r0
    mov	r3, r8
    ldr	r0, [r3, #0]
    asr	r0, r0, #4
    ldrh	r3, [r1, #0]
    sub	r0, r3, r0
    strh	r0, [r2, #0]
    ldr	r2, [r5, #0]
    mov	r3, r8
    ldr	r0, [r3, #4]
    asr	r0, r0, #4
    ldrh	r1, [r1, #2]
    sub	r0, r1, r0
    strh	r0, [r2, #2]
    ldrh	r1, [r5, #4]
    add	r1, #1
    strh	r1, [r5, #4]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    add	r4, r5, #0
    add	r4, #12
    add	r6, #1
    cmp	r0, #35
    bls	.L_skip
    add	r2, r1, #0
.L_loop:
    add	r1, r2, #0
    sub	r1, #36
    add	r2, r1, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #35
    bhi	.L_loop
    strh	r1, [r5, #4]
.L_skip:
    ldrh	r0, [r5, #4]
    movs	r1, #6
    bl	BiosDiv
    ldrh	r1, [r5, #6]
    cmp	r0, r1
    beq	.L_skip_2
    ldrh	r0, [r5, #4]
    movs	r1, #6
    bl	BiosDiv
    strh	r0, [r5, #6]
    lsl	r0, r7, #5
    ldr	r3, =OBJ_VRAM + 0x3300
    add	r0, r0, r3
    ldr	r1, =island_map_sprites_a
    ldrh	r5, [r5, #6]
    lsl	r2, r5, #7
    ldr	r1, [r1, #0]
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
.L_skip_2:
    add	r5, r4, #0
    cmp	r6, #7
    bls	.L_loop_2
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
