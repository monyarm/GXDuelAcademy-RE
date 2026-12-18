.file "_F_08003F24.S"
.thumb
F_08003F24:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r1, =blue_box_set
    ldrh	r3, [r2, #8]
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldrh	r2, [r2, #2]
    lsl	r4, r2, #18
    lsr	r4, r4, #13
    ldr	r0, =OBJ_VRAM
    add	r7, r4, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r6, #32
    ldr	r1, =OBJ_VRAM + 0x20
    add	r7, r4, r1
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r3, =OBJ_VRAM + 0x40
    add	r4, r4, r3
    mov	r0, sl
    lsl	r0, r0, #16
    mov	r9, r0
    lsr	r0, r0, #16
    mov	r8, r0
    mov	r5, r8
    sub	r5, #3
    lsl	r5, r5, #5
    add	r0, r4, #0
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E1CBC
    add	r6, #32
    mov	r4, r8
    sub	r4, #2
    lsl	r4, r4, #5
    add	r7, r7, r4
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r6, #32
    movs	r0, #33
    mov	r1, r8
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r7, r7, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r6, #32
    add	r7, #32
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r0, r7, #0
    add	r0, #32
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E1CBC
    add	r6, #32
    add	r7, r7, r4
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    mov	r0, r8
    sub	r0, #1
    lsl	r0, r0, #5
    sub	r7, r7, r0
    movs	r5, #2
    mov	r3, sl
    lsr	r0, r3, #16
    sub	r0, #1
    mov	sl, r9
    cmp	r5, r0
    bcs	.L_skip_2
    mov	r9, r0
.L_loop:
    movs	r0, #128
    lsl	r0, r0, #3
    add	r4, r7, r0
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r3, r8
    lsl	r2, r3, #5
    bl	F_080E1CBC
    add	r7, r4, #0
    add	r5, #1
    cmp	r5, r9
    bcc	.L_loop
.L_skip_2:
    add	r6, #32
    movs	r0, #128
    lsl	r0, r0, #3
    add	r7, r7, r0
    add	r0, r7, #0
    add	r1, r6, #0
.L_loop_2:
    movs	r2, #32
    bl	F_080E1CBC
    add	r6, #32
    add	r7, #32
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r0, r7, #0
    add	r0, #32
    mov	r1, sl
    lsr	r4, r1, #16
    sub	r2, r4, #3
    lsl	r2, r2, #5
    add	r1, r7, #0
    bl	F_080E1CBC
    add	r6, #32
    sub	r4, #2
    lsl	r4, r4, #5
    add	r7, r7, r4
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	F_080E1CBC
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
