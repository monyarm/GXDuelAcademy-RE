.file "_F_080B7634.S"
.thumb
F_080B7634:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	r8, r0
    movs	r5, #0
    ldr	r1, =CardListData + 0xE18C
    mov	sl, r1
    ldr	r0, =OBJ_VRAM
    mov	r9, r0
    ldr	r0, =ui_deck_sort_icons
    movs	r1, #192
    lsl	r1, r1, #2
    add	r7, r0, r1
    add	r6, r0, #0
.L_loop:
    mov	r1, sl
    ldrh	r0, [r1, #0]
    asr	r0, r5
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    lsl	r4, r0, #17
    lsr	r4, r4, #16
    add	r0, r4, #0
    add	r0, #160
    lsl	r0, r0, #5
    add	r0, r9
    add	r1, r6, #0
    movs	r2, #2
    movs	r3, #1
    bl	LoadTiles2D
    add	r4, #192
    lsl	r4, r4, #5
    add	r4, r9
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #2
    movs	r3, #1
    bl	LoadTiles2D
    mov	r0, r8
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
.L_skip:
    add	r7, #64
    add	r6, #64
    add	r5, #1
    cmp	r5, #11
    ble	.L_loop
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
