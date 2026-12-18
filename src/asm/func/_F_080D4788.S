.file "_F_080D4788.S"
.thumb
F_080D4788:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    movs	r1, #3
    bl	FastModulo
    lsl	r0, r0, #16
    ldr	r1, =ui_deck_slot_blink_pal_0
    lsr	r0, r0, #11
    add	r1, r0, r1
    movs	r4, #160
    lsl	r4, r4, #19
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, =0x0000294A
    add	r0, r1, #0
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
