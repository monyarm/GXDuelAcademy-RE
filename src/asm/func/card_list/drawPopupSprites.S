.file "drawPopupSprites.S"
.thumb
DrawPopupSprites:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #16
    mov	r9, r0
    movs	r5, #192
    lsl	r5, r5, #13
    orr	r0, r5
    movs	r2, #130
    lsl	r2, r2, #3
    movs	r1, #192
    bl	AddBlendedOamEntry8bpp
    movs	r4, #80
    add	r0, r4, #0
    orr	r0, r5
    ldr	r5, =0x00008080
    movs	r2, #131
    lsl	r2, r2, #3
    add	r1, r5, #0
    bl	AddBlendedOamEntry8bpp
    movs	r0, #224
    lsl	r0, r0, #14
    orr	r0, r4
    movs	r2, #139
    lsl	r2, r2, #3
    add	r1, r5, #0
    bl	AddBlendedOamEntry8bpp
    movs	r5, #176
    lsl	r5, r5, #15
    mov	r1, r9
    orr	r1, r5
    mov	r9, r1
    movs	r6, #129
    lsl	r6, r6, #7
    movs	r2, #146
    lsl	r2, r2, #3
    mov	r0, r9
    add	r1, r6, #0
    bl	AddBlendedOamEntry8bpp
    movs	r0, #48
    orr	r0, r5
    ldr	r2, =0x00000494
    add	r1, r6, #0
    bl	AddBlendedOamEntry8bpp
    orr	r4, r5
    movs	r2, #147
    lsl	r2, r2, #3
    add	r0, r4, #0
    movs	r1, #64
    bl	AddBlendedOamEntry8bpp
    ldr	r2, =CardListScreen
    ldr	r7, =CardListScreen_unk_18E4_0
    add	r1, r2, r7
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #104
    mov	r9, r0
    movs	r4, #0
    movs	r1, #1
    mov	sl, r1
.L_loop_2:
    ldr	r2, =CardListScreen + 0x18E8
    ldrh	r2, [r2, #0]
    add	r0, r2, r4
    movs	r1, #14
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    movs	r6, #0
    lsl	r0, r4, #3
    add	r4, #1
    mov	r8, r4
    add	r0, #16
    lsl	r3, r0, #16
    mov	r5, r9
    ldr	r0, [sp, #4]
    mov	r7, sl
    and	r0, r7
    lsl	r4, r0, #4
.L_loop:
    add	r0, r5, #0
    orr	r0, r3
    ldr	r1, [sp, #4]
    lsr	r2, r1, #1
    lsl	r2, r2, #5
    add	r2, r4, r2
    movs	r7, #176
    lsl	r7, r7, #1
    add	r2, r2, r7
    movs	r7, #128
    lsl	r7, r7, #3
    add	r1, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x00004040
    str	r3, [sp, #0]
    bl	AddBlendedOamEntry
    add	r5, #32
    add	r4, #4
    add	r6, #1
    ldr	r3, [sp, #0]
    cmp	r6, #3
    ble	.L_loop
    mov	r4, r8
    cmp	r4, #11
    ble	.L_loop_2
.L_skip:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
