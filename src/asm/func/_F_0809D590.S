.file "_F_0809D590.S"
.thumb
F_0809D590:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r0, [sp, #0]
    mov	sl, r2
    lsl	r0, r0, #1
    ldr	r2, [sp, #0]
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #8
    ldr	r2, =card_bitmaps
    add	r0, r0, r2
    mov	r8, r0
    lsl	r1, r1, #5
    ldr	r7, =OBJ_VRAM
    add	r5, r1, r7
    movs	r6, #0
    mov	r1, sl
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    mov	r9, r0
.L_loop_2:
    add	r4, r5, #0
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #160
    lsl	r2, r2, #2
    bl	F_080E1CBC
    movs	r2, #160
    lsl	r2, r2, #2
    add	r8, r2
    add	r5, r5, r2
    add	r6, #1
    str	r6, [sp, #8]
    mov	r7, sl
    lsl	r7, r7, #1
    mov	ip, r7
    ldr	r0, [sp, #0]
    lsl	r0, r0, #7
    str	r0, [sp, #4]
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip
    movs	r2, #0
    ldr	r3, =0x0000013F
    ldr	r6, =0x00003F3F
    mov	r7, r9
    lsl	r1, r7, #8
    orr	r1, r7
.L_loop:
    add	r0, r6, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    add	r0, r0, r1
    strh	r0, [r4, #0]
    add	r4, #2
    add	r2, #1
    cmp	r2, r3
    bls	.L_loop
.L_skip:
    movs	r0, #192
    lsl	r0, r0, #1
    add	r5, r5, r0
    ldr	r6, [sp, #8]
    cmp	r6, #9
    bls	.L_loop_2
    ldr	r0, =OBJ_PLTT
    add	r0, ip
    ldr	r1, =card_palettes
    ldr	r2, [sp, #4]
    add	r1, r2, r1
    movs	r2, #128
    bl	F_080E1CBC
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
