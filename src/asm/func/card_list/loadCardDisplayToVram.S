.file "loadCardDisplayToVram.S"
.thumb
LoadCardDisplayToVram:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =0xFFFFFC00
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r2, =CardListScreen
    ldr	r3, =CardListScreen_name_width + 0x1
    add	r1, r2, r3
    strb	r7, [r1, #0]
    lsr	r0, r0, #24
    movs	r1, #15
    ldr	r4, =CardListScreen_name_width + 0x2
    add	r3, r2, r4
    and	r0, r1
    sub	r1, #31
    ldrb	r4, [r3, #0]
    and	r1, r4
    orr	r1, r0
    strb	r1, [r3, #0]
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bhi	.L_skip
    cmp	r7, #0
    beq	.L_skip
    ldr	r0, =card_stats
    lsl	r1, r7, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_2
    cmp	r0, #22
    bne	.L_skip_3
    movs	r3, #4
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r3, #5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r3, r1, #18
.L_skip_4:
    ldr	r0, =0x000018DD
    add	r4, r2, r0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    lsl	r1, r1, #4
    movs	r0, #17
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r5, #16
    and	r0, r5
    movs	r1, #14
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #15
.L_skip_5:
    lsl	r0, r1, #5
    ldr	r1, =OBJ_PLTT
    mov	r8, r1
    add	r0, r8
    lsl	r1, r3, #5
    ldr	r2, =ui_card_info_frame_small_pal_normal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    movs	r1, #196
    lsl	r1, r1, #2
    cmp	r2, #0
    beq	.L_skip_6
    add	r1, #128
.L_skip_6:
    lsl	r1, r1, #5
    ldr	r0, =OBJ_VRAM
    add	r4, r1, r0
    lsl	r1, r7, #10
    ldr	r0, =card_thumb_bitmaps
    add	r5, r1, r0
    movs	r0, #10
    cmp	r2, #0
    beq	.L_skip_7
    movs	r0, #12
.L_skip_7:
    add	r6, r0, #0
    lsl	r0, r6, #5
    add	r0, r8
    lsl	r1, r7, #6
    ldr	r2, =card_thumb_palettes
    add	r1, r1, r2
    movs	r2, #64
    bl	LoadDataInWordChuncks
    movs	r3, #0
    lsl	r1, r6, #12
    lsl	r0, r6, #4
    add	r1, r1, r0
    movs	r6, #192
    lsl	r6, r6, #2
.L_loop_2:
    movs	r2, #0
    add	r3, #1
.L_loop:
    ldrh	r7, [r5, #0]
    add	r0, r7, r1
    strh	r0, [r4, #0]
    add	r5, #2
    add	r4, #2
    add	r2, #1
    cmp	r2, #127
    bls	.L_loop
    add	r4, r4, r6
    cmp	r3, #3
    ble	.L_loop_2
.L_skip:
    movs	r3, #128
    lsl	r3, r3, #3
    add	sp, r3
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
