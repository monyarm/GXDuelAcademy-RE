.file "copyPopupPictureRow.S"
.thumb
CopyPopupPictureRow:
    push	{r4, r5, lr}
    add	r2, r1, #0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip
    add	r0, r2, #0
    bl	GetCardFieldSpritePtr
    add	r1, r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #8
    ldr	r0, =card_bitmaps
    add	r1, r1, r0
.L_skip_2:
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #22
    lsr	r0, r0, #15
    add	r1, r1, r0
    lsl	r0, r4, #10
    ldr	r2, =OBJ_VRAM + 0x400
    add	r3, r0, r2
    ldr	r5, =0x0000A0A0
    add	r4, r5, #0
    movs	r2, #160
    lsl	r2, r2, #1
.L_loop:
    ldrh	r5, [r1, #0]
    add	r0, r4, r5
    strh	r0, [r3, #0]
    add	r1, #2
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
