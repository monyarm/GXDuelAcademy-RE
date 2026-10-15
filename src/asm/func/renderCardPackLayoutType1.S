.file "renderCardPackLayoutType1.S"
.thumb
RenderCardPackLayoutType1:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r3, =VRAM + 0x5100
    ldr	r1, =pack_bitmap_table
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    movs	r7, #68
    ldr	r0, =pack_pal_basic_1_a
    mov	ip, r0
    movs	r4, #176
    lsl	r4, r4, #4
.L_loop:
    ldrh	r1, [r5, #0]
    add	r5, #2
    lsl	r0, r1, #24
    lsr	r2, r0, #24
    lsr	r1, r1, #8
    cmp	r2, #0
    beq	.L_skip
    add	r0, r2, #0
    add	r0, #160
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip:
    cmp	r1, #0
    beq	.L_skip_2
    add	r0, r1, #0
    add	r0, #160
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_2:
    lsl	r0, r1, #8
    orr	r2, r0
    strh	r2, [r3, #0]
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
    ldr	r0, =PLTT + 0x140
    lsl	r1, r6, #1
    add	r1, r1, r6
    lsl	r1, r1, #5
    add	r1, ip
    movs	r2, #96
    bl	LoadDataInWordChuncks
    ldr	r3, =VRAM + 0x1800
    movs	r4, #0
.L_loop_3:
    add	r4, #1
    movs	r2, #7
.L_loop_2:
    add	r1, r7, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_2
    add	r3, #48
    cmp	r4, #10
    ble	.L_loop_3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
