.file "_F_080878CC.S"
.thumb
F_080878CC:
    push	{r4, r5, lr}
    movs	r4, #0
    movs	r5, #0
    ldr	r2, =CardListScreen
.L_loop:
    ldr	r1, =CardListScreen_menu_entries
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsr	r0, r5
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r5, #1
    bhi	.L_skip_2
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r3, =OBJ_VRAM + 0x1400
    add	r1, r1, r3
    ldr	r0, =ui_deck_command_arrows
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080B0998
    b	.L_skip_3
    .ltorg
.L_skip_2:
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r0, =OBJ_VRAM + 0x1400
    add	r1, r1, r0
    ldr	r0, =ui_deck_edit_commands
    movs	r2, #32
    add	r3, r5, #0
    bl	F_080B0998
.L_skip_3:
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, =CardListScreen
.L_skip:
    add	r5, #1
    cmp	r5, #15
    ble	.L_loop
    movs	r1, #193
    lsl	r1, r1, #5
    add	r2, r2, r1
    movs	r0, #31
    and	r4, r0
    lsl	r1, r4, #5
    ldr	r0, =0xFFFFFC1F
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
