.file "shopDialogueShow.S"
.thumb
ShopDialogueShow:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r2, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r1, #192
    lsl	r1, r1, #4
    ldr	r2, =0x0000081E
    movs	r0, #0
    bl	DialogFormatSetup
    ldr	r0, =0x03000040
    movs	r1, #228
    lsl	r1, r1, #1
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    str	r5, [r0, #64]
    movs	r0, #0
    bl	DialogSetTextAlignment
    cmp	r4, #0
    bne	.L_skip
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    add	r0, r7, #0
    movs	r1, #0
    bl	F_080D9B1C
    ldr	r1, =0x0203B540
    add	r1, #216
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
