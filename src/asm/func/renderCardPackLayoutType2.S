.file "renderCardPackLayoutType2.S"
.thumb
RenderCardPackLayoutType2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r0, r1, #16
    mov	ip, r0
    movs	r2, #1
    and	r2, r0
    lsl	r2, r2, #4
    lsr	r1, r1, #17
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    lsr	r0, r0, #11
    add	r2, r2, r0
    lsl	r2, r2, #5
    ldr	r1, =OBJ_VRAM + 0x2000
    add	r2, r2, r1
    ldr	r1, =pack_bitmap_table
    mov	r3, r8
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    movs	r1, #0
    mov	r0, ip
    lsl	r0, r0, #1
    mov	r9, r0
    lsl	r3, r3, #1
    mov	sl, r3
    add	r0, ip
    add	r0, #4
    lsl	r6, r0, #4
.L_loop_2:
    add	r7, r1, #1
    movs	r5, #255
.L_loop:
    ldrh	r1, [r4, #0]
    add	r4, #2
    lsl	r0, r1, #24
    lsr	r3, r0, #24
    lsr	r1, r1, #8
    cmp	r3, #0
    beq	.L_skip
    add	r0, r3, r6
    lsl	r0, r0, #24
    lsr	r3, r0, #24
.L_skip:
    cmp	r1, #0
    beq	.L_skip_2
    add	r0, r1, r6
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_2:
    lsl	r0, r1, #8
    orr	r3, r0
    strh	r3, [r2, #0]
    add	r2, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r1, #128
    lsl	r1, r1, #2
    add	r2, r2, r1
    add	r1, r7, #0
    cmp	r1, #10
    ble	.L_loop_2
    mov	r0, r9
    add	r0, ip
    lsl	r0, r0, #5
    ldr	r2, =OBJ_PLTT + 0x80
    add	r0, r0, r2
    mov	r1, sl
    add	r1, r8
    lsl	r1, r1, #5
    ldr	r3, =pack_pal_basic_1_a
    add	r1, r1, r3
    movs	r2, #96
    bl	LoadDataInWordChuncks
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
