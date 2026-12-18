.file "_F_080EBFF8.S"
.thumb
F_080EBFF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r4, r2, #0
    str	r3, [sp, #0]
    ldr	r2, [sp, #36]
    mov	sl, r2
    ldr	r3, =UnkRam_0203B0C0
    mov	r9, r3
    lsl	r3, r1, #1
    ldr	r2, =UnkRam_0203B4C0
    add	r3, r3, r2
    mov	r8, r3
    lsl	r2, r4, #5
    movs	r3, #192
    lsl	r3, r3, #19
    add	r7, r2, r3
    lsl	r2, r4, #1
    ldr	r3, =VRAM + 0xF800
    add	r6, r2, r3
    ldr	r2, =island_map_columns
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    add	r1, r0, #4
    ldr	r2, [r0, #0]
    mov	r0, r9
    bl	LoadDataInWordChuncks
    movs	r5, #0
    cmp	r5, sl
    bcs	.L_skip
.L_loop:
    add	r0, r7, #0
    mov	r1, r9
    movs	r2, #32
    bl	F_080E1CBC
    movs	r0, #32
    add	r9, r0
    movs	r1, #128
    lsl	r1, r1, #3
    add	r7, r7, r1
    movs	r0, #240
    lsl	r0, r0, #8
    mov	r2, r8
    ldrh	r2, [r2, #0]
    and	r0, r2
    orr	r0, r4
    strh	r0, [r6, #0]
    ldr	r3, [sp, #0]
    lsl	r0, r3, #1
    add	r8, r0
    add	r6, #64
    add	r4, #32
    add	r5, #1
    cmp	r5, sl
    bcc	.L_loop
.L_skip:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
