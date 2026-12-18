.file "_F_080BA5FC.S"
.thumb
F_080BA5FC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    lsl	r4, r1, #24
    lsr	r4, r4, #24
    ldr	r0, =OBJ_PLTT + 0xC0
    ldr	r1, =duelist_pal_root
    lsl	r5, r5, #2
    add	r1, r5, r1
    ldr	r1, [r1, #0]
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =duelist_bmp_root
    add	r5, r5, r0
    ldr	r0, [r5, #0]
    lsl	r4, r4, #2
    add	r4, r4, r0
    ldr	r4, [r4, #0]
    ldr	r7, =OBJ_VRAM + 0x2400
    movs	r0, #0
    movs	r1, #255
    lsl	r1, r1, #8
    mov	r8, r1
    movs	r6, #192
    lsl	r6, r6, #7
    mov	ip, r6
.L_loop_2:
    add	r0, #1
    mov	r9, r0
    add	r3, r7, #0
    movs	r5, #255
.L_loop:
    ldrh	r1, [r4, #0]
    add	r2, r1, #0
    add	r0, r1, #0
    mov	r6, r8
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip
    mov	r6, ip
    add	r0, r1, r6
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip:
    movs	r0, #255
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_2
    add	r0, r1, #0
    add	r0, #96
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    strh	r1, [r3, #0]
    add	r4, #2
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r0, #128
    lsl	r0, r0, #3
    add	r7, r7, r0
    mov	r0, r9
    cmp	r0, #7
    ble	.L_loop_2
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
