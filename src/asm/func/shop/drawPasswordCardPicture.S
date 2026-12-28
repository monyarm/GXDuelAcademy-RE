.file "drawPasswordCardPicture.S"
.thumb
DrawPasswordCardPicture:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #8
    ldr	r2, =card_bitmaps
    add	r1, r1, r2
    ldr	r4, =VRAM + 0x4EC0
    movs	r2, #0
    ldr	r3, =card_palettes
    mov	r8, r3
    ldr	r6, =0x0000013F
    mov	ip, r6
    lsl	r0, r0, #7
    mov	r9, r0
    ldr	r0, =0x00007070
    add	r5, r0, #0
    movs	r7, #128
    lsl	r7, r7, #1
.L_loop_2:
    add	r3, r2, #1
    mov	r2, ip
    add	r2, #1
.L_loop:
    ldrh	r6, [r1, #0]
    add	r0, r5, r6
    strh	r0, [r4, #0]
    add	r1, #2
    add	r4, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    add	r4, r4, r7
    add	r2, r3, #0
    cmp	r2, #9
    ble	.L_loop_2
    ldr	r0, =PLTT + 0xE0
    mov	r1, r9
    add	r1, r8
    movs	r2, #128
    bl	LoadDataInWordChuncks
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
