.file "_F_080C0B88.S"
.thumb
F_080C0B88:
    push	{r4, r5, r6, lr}
    movs	r5, #0
    movs	r4, #0
    ldr	r6, =CardListScreen + 0x181C
.L_loop:
    ldr	r0, [r6, #0]
    lsr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    lsl	r1, r5, #1
    add	r1, r1, r5
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r0, =OBJ_VRAM + 0x1400
    add	r1, r1, r0
    ldr	r0, =ui_pda_deck_menu_icons
    movs	r2, #12
    add	r3, r4, #0
    bl	F_080B0998
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip:
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop
    ldr	r1, =CardListScreen
    movs	r3, #193
    lsl	r3, r3, #5
    add	r1, r1, r3
    movs	r0, #31
    and	r5, r0
    lsl	r2, r5, #5
    ldr	r0, =0xFFFFFC1F
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
