.file "_F_080B09DC.S"
.thumb
F_080B09DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r4, #0
    movs	r5, #0
    ldr	r2, =CardListScreen
    ldr	r0, =CardListData + 0xE189
    mov	r8, r0
    ldr	r1, =0x00001821
    add	r7, r2, r1
.L_loop:
    ldr	r3, =CardListScreen_menu_entries
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsr	r0, r5
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #120
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_2
    cmp	r5, #0
    bne	.L_skip_2
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r2, =OBJ_VRAM + 0x1400
    add	r1, r1, r2
    ldr	r0, =ui_deck_edit_commands
    movs	r2, #32
    movs	r3, #21
    bl	F_080B0998
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r6, =ui_deck_edit_commands
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r3, =OBJ_VRAM + 0x1400
    add	r1, r1, r3
    lsl	r3, r5, #16
    lsr	r3, r3, #16
    add	r0, r6, #0
    movs	r2, #32
    bl	F_080B0998
    movs	r0, #64
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r5, #0
    bne	.L_skip_3
    add	r0, r6, #0
    ldr	r1, =OBJ_VRAM + 0x17A0
    movs	r2, #32
    movs	r3, #16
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
    movs	r3, #193
    lsl	r3, r3, #5
    add	r2, r2, r3
    movs	r0, #31
    and	r4, r0
    lsl	r1, r4, #5
    ldr	r0, =0xFFFFFC1F
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
