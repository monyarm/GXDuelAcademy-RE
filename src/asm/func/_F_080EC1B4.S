.file "_F_080EC1B4.S"
.thumb
F_080EC1B4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r5, =UnkRam_03001800
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r1, =island_map_sprites_a + 4
    ldr	r1, [r1, #0]
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r6, #0
    ldr	r7, =MapScreen
    movs	r1, #16
    add	r1, r1, r7
    mov	r8, r1
.L_loop:
    add	r0, r6, #0
    movs	r1, #4
    bl	BiosMod
    add	r4, r0, #0
    add	r0, r6, #0
    movs	r1, #4
    bl	BiosDiv
    lsl	r4, r4, #1
    lsl	r0, r0, #6
    add	r4, r4, r0
    movs	r0, #1
    ldrb	r2, [r5, #8]
    orr	r0, r2
    strb	r0, [r5, #8]
    movs	r0, #0
    strh	r0, [r5, #4]
    strh	r0, [r5, #6]
    movs	r0, #204
    lsl	r0, r0, #1
    add	r4, r4, r0
    lsl	r0, r4, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    ldr	r1, =island_map_sprites_a
    ldr	r1, [r1, #0]
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =table_17D7A7C
    lsl	r2, r6, #4
    add	r2, r2, r0
    ldr	r0, [r7, #0]
    asr	r0, r0, #4
    ldrh	r1, [r2, #0]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    asr	r0, r0, #16
    ldr	r1, [r7, #4]
    asr	r1, r1, #4
    ldrh	r2, [r2, #2]
    sub	r1, r2, r1
    lsl	r1, r1, #16
    asr	r1, r1, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r2, r4, #0
    bl	F_080A80D4
    str	r0, [r5, #0]
    movs	r1, #31
    ldrh	r2, [r0, #20]
    and	r1, r2
    strh	r1, [r0, #20]
    ldr	r2, [r5, #0]
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #20]
    ldr	r1, [r5, #0]
    ldr	r0, =table_17D7178
    ldrh	r0, [r0, #10]
    strh	r0, [r1, #10]
    lsl	r1, r6, #1
    add	r1, r8
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, [r5, #0]
    ldr	r2, =0x0000FCFF
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    and	r0, r2
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, [r5, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
.L_skip_2:
    strh	r0, [r1, #12]
    ldr	r0, [r5, #0]
    movs	r1, #8
    strh	r1, [r0, #4]
    ldr	r0, [r5, #0]
    strh	r1, [r0, #6]
    ldr	r2, [r5, #0]
    movs	r0, #15
    ldrb	r1, [r2, #9]
    and	r0, r1
    movs	r1, #192
    orr	r0, r1
    strb	r0, [r2, #9]
    add	r5, #12
    add	r6, #1
    cmp	r6, #7
    bls	.L_loop
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
