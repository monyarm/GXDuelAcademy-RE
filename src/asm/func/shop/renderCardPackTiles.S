.file "renderCardPackTiles.S"
.thumb
RenderCardPackTiles:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r1, =pack_small_bitmap_table
    lsl	r0, r7, #2
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017A4
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    add	r1, #1
.L_loop_2:
    movs	r0, #1
    and	r1, r0
    movs	r0, #108
    mul	r0, r1
    lsl	r0, r0, #5
    ldr	r2, =VRAM + 0xD3C0
    add	r3, r0, r2
    lsl	r0, r1, #1
    add	r0, r0, r1
    add	r0, #10
    mov	ip, r0
    ldr	r0, =pack_small_pal_basic_1_a
    mov	r8, r0
    mov	r1, ip
    lsl	r4, r1, #4
    movs	r5, #216
    lsl	r5, r5, #3
.L_loop:
    ldrh	r1, [r6, #0]
    add	r6, #2
    lsl	r0, r1, #24
    lsr	r2, r0, #24
    lsr	r1, r1, #8
    cmp	r2, #0
    beq	.L_skip
    add	r0, r2, r4
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip:
    cmp	r1, #0
    beq	.L_skip_2
    add	r0, r1, r4
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_2:
    lsl	r0, r1, #8
    orr	r2, r0
    strh	r2, [r3, #0]
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
    mov	r2, ip
    lsl	r0, r2, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    lsl	r1, r7, #1
    add	r1, r1, r7
    lsl	r1, r1, #5
    add	r1, r8
    movs	r2, #96
    bl	LoadDataInWordChuncks
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
