.file "_F_080D1AD4.S"
.thumb
F_080D1AD4:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bhi	.L_return
    cmp	r6, #0
    beq	.L_return
    ldr	r0, =card_stats
    lsl	r1, r6, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    bne	.L_skip_2
    movs	r1, #4
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #5
    b	.L_skip_3
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r1, r1, #18
.L_skip_3:
    lsl	r4, r7, #1
    add	r4, r4, r7
    add	r0, r4, #1
    lsl	r0, r0, #5
    ldr	r5, =OBJ_PLTT
    add	r0, r0, r5
    lsl	r1, r1, #5
    ldr	r2, =ui_card_info_frame_small_pal_normal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, #2
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r4, #5
    add	r0, r0, r5
    lsl	r1, r6, #6
    ldr	r2, =card_thumb_palettes
    add	r1, r1, r2
    movs	r2, #64
    bl	LoadDataInWordChuncks
    lsl	r0, r7, #12
    ldr	r1, =OBJ_VRAM + 0x2000
    add	r2, r0, r1
    lsl	r1, r6, #10
    ldr	r0, =card_thumb_bitmaps
    add	r1, r1, r0
    movs	r5, #0
    lsl	r0, r4, #12
    lsl	r4, r4, #4
    add	r6, r0, r4
    movs	r7, #192
    lsl	r7, r7, #2
.L_loop_2:
    movs	r3, #0
    add	r4, r5, #1
.L_loop:
    ldrh	r5, [r1, #0]
    add	r0, r5, r6
    strh	r0, [r2, #0]
    add	r1, #2
    add	r2, #2
    add	r3, #1
    cmp	r3, #127
    bls	.L_loop
    add	r2, r2, r7
    add	r5, r4, #0
    cmp	r5, #3
    ble	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
