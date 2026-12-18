.file "_F_080EA92C.S"
.thumb
F_080EA92C:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    movs	r4, #0
    cmp	r0, #8
    bls	.L_skip
    movs	r4, #4
    b	.L_skip_2
.L_skip:
    cmp	r0, #6
    bls	.L_skip_2
    movs	r4, #1
.L_skip_2:
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r1, =puzzle_plate_palettes
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r5, =OBJ_VRAM + 0x20
    ldr	r0, =puzzle_plate_tiles
    add	r4, r4, r0
    ldr	r4, [r4, #0]
    movs	r6, #0
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #224
    bl	LoadDataInWordChuncks
    add	r5, #224
    add	r4, #224
    add	r0, r5, #0
    movs	r1, #32
    bl	FastClearMemory
    add	r5, #32
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #224
    bl	LoadDataInWordChuncks
    add	r5, #224
    add	r4, #224
    add	r0, r5, #0
    movs	r1, #32
    bl	FastClearMemory
    movs	r0, #136
    lsl	r0, r0, #2
    add	r5, r5, r0
    add	r0, r6, #0
    movs	r1, #3
    bl	F_080F24A4
    cmp	r0, #2
    bne	.L_skip_3
    add	r0, r5, #0
    movs	r1, #128
    lsl	r1, r1, #2
    bl	FastClearMemory
    movs	r0, #128
    lsl	r0, r0, #3
    add	r5, r5, r0
.L_skip_3:
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop
    movs	r6, #0
    cmp	r6, r7
    bge	.L_return
.L_loop_2:
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    bl	F_080EA8BC
    add	r6, #1
    cmp	r6, r7
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
