.file "_F_080B195C.S"
.thumb
F_080B195C:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    movs	r5, #136
    lsl	r5, r5, #13
    movs	r4, #0
.L_loop:
    lsr	r1, r4, #16
    lsl	r1, r1, #5
    ldr	r0, =OBJ_VRAM + 0x1400
    add	r1, r1, r0
    lsr	r3, r5, #16
    ldr	r0, =ui_deck_edit_commands
    movs	r2, #32
    bl	F_080B0998
    movs	r2, #128
    lsl	r2, r2, #9
    add	r5, r5, r2
    movs	r0, #192
    lsl	r0, r0, #10
    add	r4, r4, r0
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop
    ldr	r4, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r5, r4, r2
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #28
    movs	r0, #2
    bl	F_080AE458
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    ldr	r2, =0x00001821
    add	r4, r4, r2
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
