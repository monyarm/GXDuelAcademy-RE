.file "cardShopDialogueOptions.S"
.thumb
CardShopDialogueOptions:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    mov	r8, r0
    mov	r9, r1
    ldr	r5, =TextState
    movs	r4, #2
    ldrb	r0, [r5, #8]
    orr	r0, r4
    strb	r0, [r5, #8]
    movs	r0, #28
    movs	r1, #2
    bl	F_080DEE70
    ldr	r6, =0x00001001
    movs	r0, #1
    movs	r1, #1
    add	r2, r6, #0
    mov	r3, r8
    bl	F_080E03B8
    ldr	r0, =VRAM + 0xC280
    movs	r1, #0
    bl	F_080E0A84
    ldrb	r0, [r5, #8]
    orr	r4, r0
    strb	r4, [r5, #8]
    movs	r0, #28
    movs	r1, #2
    bl	F_080DEE70
    movs	r0, #1
    movs	r1, #1
    add	r2, r6, #0
    mov	r3, r9
    bl	F_080E03B8
    ldr	r0, =VRAM + 0xC980
    movs	r1, #0
    bl	F_080E0A84
    ldr	r0, =ShopState
    ldr	r0, [r0, #112]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    bl	F_080D7190
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
