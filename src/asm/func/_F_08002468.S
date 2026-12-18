.file "_F_08002468.S"
.thumb
F_08002468:
    push	{r4, r5, r6, lr}
    ldr	r0, =PLTT + 0xC0
    ldr	r1, =ui_duel_number_glyphs_pal_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x8740
    ldr	r1, =ui_duel_timer
    movs	r2, #128
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x1B80
    ldr	r5, =0x0000023A
    movs	r2, #0
    movs	r1, #192
    lsl	r1, r1, #7
    add	r6, r1, #0
    add	r4, r0, #0
    add	r4, #64
    add	r3, r0, #0
.L_loop:
    cmp	r2, #4
    bne	.L_skip
    add	r0, r5, #4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip:
    add	r1, r5, r2
    add	r0, r1, #0
    orr	r0, r6
    strh	r0, [r3, #0]
    add	r1, #4
    orr	r1, r6
    strh	r1, [r4, #0]
    add	r4, #2
    add	r3, #2
    add	r2, #1
    cmp	r2, #7
    ble	.L_loop
    ldr	r0, =OBJ_PLTT + 0x120
    ldr	r4, =ui_duel_number_glyphs_pal_normal
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x140
    add	r4, #96
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7CE0
    ldr	r1, =ui_duel_small_digits
    movs	r2, #160
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
