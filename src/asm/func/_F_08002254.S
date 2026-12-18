.file "_F_08002254.S"
.thumb
F_08002254:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r4, r0, #0
    ldr	r0, [sp, #40]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsl	r3, r3, #16
    lsl	r0, r0, #16
    lsr	r1, r1, #15
    add	r4, r4, r1
    movs	r7, #0
    lsr	r5, r3, #17
    lsr	r1, r0, #20
    mov	ip, r1
    mov	r1, r8
    lsl	r1, r1, #7
    mov	r9, r1
    lsr	r3, r3, #11
    mov	sl, r3
    mov	r1, r8
    lsl	r1, r1, #1
    str	r1, [sp, #4]
    lsl	r0, r0, #8
    str	r0, [sp, #0]
.L_loop_2:
    movs	r3, #0
    add	r6, r4, #0
    add	r6, #64
.L_loop:
    lsl	r2, r3, #1
    add	r2, r2, r4
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    strh	r1, [r2, #0]
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #9
    bls	.L_loop
    add	r4, r6, #0
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, #9
    bls	.L_loop_2
    mov	r5, ip
    lsl	r0, r5, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    ldr	r1, =card_palettes
    add	r1, r9
    movs	r2, #128
    bl	F_080E1CBC
    ldr	r4, =VRAM + 0x4000
    add	r4, sl
    ldr	r1, [sp, #4]
    add	r1, r8
    lsl	r1, r1, #3
    add	r1, r8
    lsl	r1, r1, #8
    ldr	r0, =card_bitmaps
    add	r1, r1, r0
    movs	r2, #200
    lsl	r2, r2, #5
    add	r0, r4, #0
    bl	F_080E1CBC
    movs	r7, #0
    ldr	r3, =0x00003F3F
    ldr	r1, [sp, #0]
    lsr	r0, r1, #24
    lsl	r1, r0, #8
    orr	r1, r0
    ldr	r2, =0x00000C7F
.L_loop_3:
    add	r0, r3, #0
    ldrh	r5, [r4, #0]
    and	r0, r5
    add	r0, r0, r1
    strh	r0, [r4, #0]
    add	r4, #2
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, r2
    bls	.L_loop_3
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
