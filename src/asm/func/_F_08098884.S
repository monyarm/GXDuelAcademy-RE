.file "_F_08098884.S"
.thumb
F_08098884:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r6, r0, #0
    add	r4, r1, #0
    add	r5, r2, #0
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    lsl	r0, r3, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    ldr	r1, =duelist_pal_root
    lsl	r6, r6, #2
    add	r1, r6, r1
    ldr	r1, [r1, #0]
    movs	r2, #128
    str	r3, [sp, #4]
    bl	LoadDataInWordChuncks
    ldr	r0, =duelist_bmp_root
    add	r6, r6, r0
    ldr	r0, [r6, #0]
    lsl	r4, r4, #2
    add	r4, r4, r0
    ldr	r4, [r4, #0]
    lsl	r0, r5, #5
    ldr	r2, =OBJ_VRAM
    add	r7, r0, r2
    movs	r1, #0
    add	r5, #16
    movs	r0, #15
    ldr	r3, [sp, #4]
    and	r0, r3
    lsl	r2, r0, #12
    mov	r8, r2
    lsl	r0, r0, #4
    mov	ip, r0
    lsl	r5, r5, #5
    str	r5, [sp, #0]
    movs	r5, #255
    mov	sl, r5
.L_loop_3:
    movs	r0, #0
    add	r1, #1
    mov	r9, r1
.L_loop_2:
    add	r0, #1
    str	r0, [sp, #8]
    add	r3, r7, #0
    movs	r6, #255
.L_loop:
    ldrh	r1, [r4, #0]
    add	r2, r1, #0
    add	r0, r1, #0
    movs	r5, #255
    lsl	r5, r5, #8
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip
    mov	r5, r8
    add	r0, r1, r5
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip:
    mov	r0, sl
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_2
    mov	r2, ip
    add	r0, r1, r2
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    strh	r1, [r3, #0]
    add	r4, #2
    add	r3, #2
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r5, #128
    lsl	r5, r5, #3
    add	r7, r7, r5
    ldr	r0, [sp, #8]
    cmp	r0, #3
    ble	.L_loop_2
    ldr	r0, [sp, #0]
    ldr	r1, =OBJ_VRAM
    add	r7, r0, r1
    mov	r1, r9
    cmp	r1, #1
    ble	.L_loop_3
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
