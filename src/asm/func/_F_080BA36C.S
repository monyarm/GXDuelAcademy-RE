.file "_F_080BA36C.S"
.thumb
F_080BA36C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r7, =ui_duel_small_icons + 0x80
    ldr	r0, =OBJ_PLTT + 0xA0
    ldr	r1, =ui_duel_number_glyphs_pal_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x2740
    add	r1, r7, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    add	r7, #128
    ldr	r0, =OBJ_VRAM + 0x2600
    add	r1, r7, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r4, #1
.L_loop:
    lsl	r0, r4, #16
    lsr	r0, r0, #11
    ldr	r1, =OBJ_VRAM + 0x2600
    add	r0, r0, r1
    add	r1, r7, #0
    add	r1, #32
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop
    movs	r4, #1
    add	r5, r7, #0
    add	r5, #128
    movs	r2, #160
    add	r2, r2, r7
    mov	r8, r2
.L_loop_2:
    lsl	r0, r4, #16
    lsr	r0, r0, #6
    ldr	r1, =OBJ_VRAM + 0x2600
    add	r0, r0, r1
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop_2
    movs	r4, #1
.L_loop_4:
    movs	r5, #1
    lsl	r0, r4, #16
    lsr	r6, r0, #16
.L_loop_3:
    lsl	r0, r5, #16
    lsr	r0, r0, #11
    add	r0, r6, r0
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM + 0x2600
    add	r0, r0, r2
    mov	r1, r8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop_3
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop_4
    ldr	r0, =OBJ_VRAM + 0x4600
    movs	r2, #128
    lsl	r2, r2, #1
    add	r1, r7, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r4, #1
.L_loop_5:
    lsl	r0, r4, #16
    lsr	r0, r0, #11
    ldr	r1, =OBJ_VRAM + 0x4600
    add	r0, r0, r1
    movs	r2, #144
    lsl	r2, r2, #1
    add	r1, r7, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop_5
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
