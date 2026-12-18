.file "_F_080D94D0.S"
.thumb
F_080D94D0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    ldr	r5, =ShopState
    movs	r0, #224
    add	r0, r0, r5
    mov	r8, r0
    ldrb	r0, [r0, #0]
    add	r4, r0, #0
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r1, r5, #0
    add	r1, #115
    movs	r0, #7
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r2, r5, #0
    add	r2, #116
    movs	r0, #32
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r1, r5, #0
    add	r1, #119
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r0, =VRAM + 0x1800
    movs	r2, #192
    lsl	r2, r2, #1
    movs	r1, #176
    str	r1, [sp, #0]
    ldr	r1, =scene_text_background
    str	r1, [sp, #4]
    movs	r1, #3
    movs	r3, #1
    bl	CardPileBackgroundLoad
    mov	r1, r8
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, #1
    mov	r2, r8
    strb	r0, [r2, #0]
    b	.L_skip_4
.L_skip_5:
    add	r7, r5, #0
    add	r7, #115
    ldrb	r4, [r7, #0]
    lsr	r1, r4, #3
    add	r6, r5, #0
    add	r6, #116
    movs	r3, #31
    add	r0, r3, #0
    ldrb	r2, [r6, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r0, #4
    bhi	.L_skip_6
    bl	F_080D9908
    ldr	r0, =VRAM + 0x1000
    movs	r2, #192
    lsl	r2, r2, #1
    movs	r1, #176
    str	r1, [sp, #0]
    ldr	r1, =scene_text_background
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r3, #1
    bl	CardPileBackgroundLoad
    ldr	r4, =REG_IME
    movs	r3, #0
    strh	r3, [r4, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r4, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F44
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_BG3VOFS
    strh	r3, [r0, #0]
    movs	r1, #7
    ldrb	r0, [r7, #0]
    and	r1, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    strb	r0, [r6, #0]
    movs	r0, #7
    neg	r0, r0
    and	r1, r0
    strb	r1, [r7, #0]
    mov	r0, r8
    strb	r3, [r0, #0]
    add	r1, r5, #0
    add	r1, #119
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_skip_7
    .ltorg
.L_skip_6:
    sub	r2, r0, #4
    lsl	r2, r2, #16
    lsr	r1, r2, #16
    and	r1, r3
    lsl	r1, r1, #3
    movs	r0, #7
    and	r0, r4
    orr	r0, r1
    strb	r0, [r7, #0]
    lsr	r2, r2, #21
    and	r2, r3
    movs	r0, #32
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r6, #0]
.L_skip_4:
    movs	r0, #0
.L_skip_7:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
