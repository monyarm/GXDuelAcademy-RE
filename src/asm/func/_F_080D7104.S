.file "_F_080D7104.S"
.thumb
F_080D7104:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r5, #9
    ldr	r3, =shopkeeper_dorothy_face
    cmp	r4, #1
    bne	.L_skip
    ldr	r3, =shopkeeper_sadie_face
.L_skip:
    add	r3, #2
    ldr	r0, =ShopState
    add	r1, r0, #0
    add	r1, #120
    movs	r2, #47
.L_loop:
    ldrh	r0, [r3, #0]
    strb	r0, [r1, #0]
    ldrh	r6, [r3, #0]
    lsr	r0, r6, #8
    strb	r0, [r1, #1]
    add	r3, #2
    add	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    movs	r2, #192
    lsl	r2, r2, #4
    ldr	r0, =VRAM + 0x6BC0
    add	r1, r3, #0
    bl	LoadDataInWordChuncks
    cmp	r4, #1
    bne	.L_skip_2
    ldr	r3, =shopkeeper_sadie_body
    movs	r5, #7
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =shopkeeper_dorothy_body
.L_skip_3:
    ldr	r0, =VRAM + 0x800
    movs	r1, #223
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #1
    add	r2, r5, #0
    movs	r3, #9
    bl	CardPileBackgroundLoad
    movs	r0, #0
    movs	r1, #1
    bl	F_080D9B1C
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
