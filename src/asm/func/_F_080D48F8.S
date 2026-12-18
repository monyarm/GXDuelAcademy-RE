.file "_F_080D48F8.S"
.thumb
F_080D48F8:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    ldr	r0, =VRAM + 0x4000
    ldr	r1, =bg_deck
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_deck_pal_0
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r3, =bg_deck_map_0
    ldr	r2, =CardListScreen
    movs	r0, #0
    movs	r1, #136
    lsl	r1, r1, #4
    add	r6, r2, r1
    movs	r7, #128
    lsl	r7, r7, #5
    add	r5, r7, #0
.L_loop_2:
    add	r4, r0, #1
    movs	r1, #29
.L_loop:
    ldrh	r7, [r3, #0]
    add	r0, r5, r7
    strh	r0, [r2, #0]
    add	r3, #2
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    add	r2, #4
    add	r0, r4, #0
    cmp	r0, #19
    ble	.L_loop_2
    add	r0, r6, #0
    movs	r1, #128
    bl	FastClearMemory
    add	r0, r6, #0
    sub	r0, #128
    movs	r1, #78
    str	r1, [sp, #0]
    ldr	r1, =scene_card_list_filters_types
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r2, #64
    movs	r3, #5
    bl	CardPileBackgroundLoad
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
