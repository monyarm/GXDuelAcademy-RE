.file "_F_080D474C.S"
.thumb
F_080D474C:
    push	{r4, lr}
    movs	r4, #160
    lsl	r4, r4, #19
    bl	F_080AD6D4
    ldr	r0, =VRAM + 0x9540
    ldr	r1, =ui_deck_slot_blink
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r1, =ui_deck_slot_blink_pal_0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, =0x0000294A
    add	r0, r1, #0
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
