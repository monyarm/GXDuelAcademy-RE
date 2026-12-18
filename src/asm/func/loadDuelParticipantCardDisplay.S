.file "loadDuelParticipantCardDisplay.S"
.thumb
LoadDuelParticipantCardDisplay:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	sl, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    and	r3, r1
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r6, r0, #17
    sub	r3, #100
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    cmp	r3, #26
    bhi	.L_skip
    movs	r0, #1
    mov	r1, sl
    and	r0, r1
    lsl	r0, r0, #1
    add	r4, r0, #0
    add	r4, #12
    lsl	r0, r4, #5
    ldr	r2, =OBJ_PLTT
    add	r0, r0, r2
    lsl	r1, r6, #6
    ldr	r2, =token_thumb_palettes
    add	r1, r1, r2
    movs	r2, #64
    bl	LoadDataInWordChuncks
    lsl	r1, r6, #10
    ldr	r0, =token_thumbs
    add	r1, r1, r0
    ldr	r5, =OBJ_VRAM + 0x4100
    mov	r6, sl
    cmp	r6, #0
    beq	.L_skip_2
    ldr	r5, =OBJ_VRAM + 0x5100
.L_skip_2:
    movs	r0, #0
    ldr	r7, =ui_card_info_frame_small_pal_token
    mov	r8, r7
    lsl	r2, r4, #12
    mov	r9, r2
    lsl	r6, r4, #4
    movs	r7, #128
    lsl	r7, r7, #3
    mov	ip, r7
.L_loop_2:
    add	r4, r0, #1
    add	r2, r5, #0
    movs	r3, #127
.L_loop:
    ldrh	r0, [r1, #0]
    add	r0, r9
    add	r0, r0, r6
    strh	r0, [r2, #0]
    add	r1, #2
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r5, ip
    add	r0, r4, #0
    cmp	r0, #3
    ble	.L_loop_2
    movs	r0, #1
    mov	r1, sl
    and	r0, r1
    add	r0, #10
    lsl	r0, r0, #5
    ldr	r2, =OBJ_PLTT
    add	r0, r0, r2
    mov	r1, r8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
    mov	r7, sl
    and	r0, r7
    lsl	r0, r0, #1
    add	r4, r0, #0
    add	r4, #12
    lsl	r0, r4, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    lsl	r1, r6, #6
    ldr	r2, =card_thumb_palettes
    add	r1, r1, r2
    movs	r2, #64
    bl	LoadDataInWordChuncks
    lsl	r1, r6, #10
    ldr	r0, =card_thumb_bitmaps
    add	r1, r1, r0
    ldr	r5, =OBJ_VRAM + 0x4100
    cmp	r7, #0
    beq	.L_skip_4
    ldr	r5, =OBJ_VRAM + 0x5100
.L_skip_4:
    movs	r0, #0
    ldr	r2, =card_stats
    mov	r9, r2
    lsl	r6, r6, #2
    mov	ip, r6
    lsl	r6, r4, #12
    str	r6, [sp, #0]
    lsl	r4, r4, #4
    str	r4, [sp, #4]
    movs	r7, #128
    lsl	r7, r7, #3
    mov	r8, r7
.L_loop_4:
    add	r4, r0, #1
    add	r2, r5, #0
    movs	r3, #127
.L_loop_3:
    ldrh	r6, [r1, #0]
    ldr	r7, [sp, #0]
    add	r0, r6, r7
    ldr	r6, [sp, #4]
    add	r0, r0, r6
    strh	r0, [r2, #0]
    add	r1, #2
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_3
    add	r5, r8
    add	r0, r4, #0
    cmp	r0, #3
    ble	.L_loop_4
    mov	r0, ip
    add	r0, r9
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_5
    cmp	r0, #21
    beq	.L_skip_6
    movs	r0, #192
    lsl	r0, r0, #12
    and	r2, r0
    lsr	r0, r2, #18
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #8
    b	.L_skip_7
.L_skip_5:
    movs	r0, #7
.L_skip_7:
    cmp	r0, #8
    bgt	.L_skip_8
    cmp	r0, #7
    blt	.L_skip_8
    mov	r0, ip
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_9
    cmp	r0, #21
    beq	.L_skip_10
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsl	r0, r1, #6
    movs	r7, #253
    lsl	r7, r7, #24
    add	r0, r0, r7
    lsr	r0, r0, #24
    b	.L_skip_11
.L_skip_10:
    movs	r0, #5
    b	.L_skip_11
.L_skip_9:
    movs	r0, #4
    b	.L_skip_11
.L_skip_8:
    mov	r0, ip
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_12
    cmp	r0, #21
    beq	.L_skip_13
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    b	.L_skip_11
.L_skip_13:
    movs	r0, #8
    b	.L_skip_11
.L_skip_12:
    movs	r0, #7
.L_skip_11:
    add	r1, r0, #0
    movs	r0, #1
    mov	r2, sl
    and	r0, r2
    add	r0, #10
    lsl	r0, r0, #5
    ldr	r6, =OBJ_PLTT
    add	r0, r0, r6
    lsl	r1, r1, #5
    ldr	r7, =ui_card_info_frame_small_pal_normal
    add	r1, r1, r7
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_3:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
