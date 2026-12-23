.file "_F_080B84CC.S"
.thumb
F_080B84CC:
    push	{r4, lr}
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r2, [r0, #0]
    lsl	r2, r2, #13
    lsr	r0, r2, #28
    ldr	r4, =CARD_LIST_HALF_SIZE
    mul	r0, r4
    add	r0, r0, r3
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsr	r2, r2, #28
    add	r0, r2, #0
    mul	r0, r4
    add	r0, r0, r3
    lsl	r1, r1, #1
    ldr	r2, =0x000070A8
    add	r0, r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #6
    ldr	r0, =ui_deck_sort_icons
    add	r4, r4, r0
    ldr	r0, =OBJ_VRAM + 0x5AC0
    add	r1, r4, #0
    movs	r2, #2
    movs	r3, #1
    bl	LoadTiles2D
    movs	r0, #192
    lsl	r0, r0, #2
    add	r4, r4, r0
    ldr	r0, =OBJ_VRAM + 0x5EC0
    add	r1, r4, #0
    movs	r2, #2
    movs	r3, #1
    bl	LoadTiles2D
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
