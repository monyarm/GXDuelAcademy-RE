.file "_F_080C0AA4.S"
.thumb
F_080C0AA4:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =ui_pda_deck_menu_buttons
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #8
    add	r1, r2, r1
    ldr	r3, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r3, r3, r0
    ldrb	r4, [r3, #0]
    lsl	r2, r4, #30
    lsr	r2, r2, #31
    add	r2, #1
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #1
    movs	r0, #3
    neg	r0, r0
    and	r0, r4
    orr	r0, r2
    strb	r0, [r3, #0]
    movs	r2, #2
    and	r0, r2
    lsl	r0, r0, #5
    add	r0, #20
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    movs	r2, #12
    movs	r3, #2
    bl	LoadTiles2D
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
