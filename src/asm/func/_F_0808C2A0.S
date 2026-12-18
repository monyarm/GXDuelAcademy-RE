.file "_F_0808C2A0.S"
.thumb
F_0808C2A0:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    cmp	r5, #0
    ble	.L_return
.L_loop:
    sub	r4, r7, #1
    add	r4, r4, r5
    lsl	r4, r4, #5
    ldr	r0, =OBJ_VRAM
    add	r4, r4, r0
    add	r0, r6, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #11
    ldr	r0, =ui_deck_stat_glyphs
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_080E3D74
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    sub	r5, #1
    cmp	r5, #0
    bgt	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
