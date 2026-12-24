.file "loadFinalCountdownWin.S"
.thumb
LoadFinalCountdownWin:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    ldr	r4, =VRAM + 0xB000
    movs	r1, #160
    lsl	r1, r1, #7
    add	r0, r4, #0
    bl	FastClearMemory
    bl	SetScreenWhite
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r5, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000DC01
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000D802
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00009603
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x20
    ldr	r1, =bg_final_countdown
    movs	r2, #251
    lsl	r2, r2, #7
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =bg_final_countdown_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r1, =bg_final_countdown_map_0
    ldr	r2, =0x00002620
    str	r5, [sp, #0]
    add	r0, r4, #0
    movs	r3, #0
    bl	CopyScreenMap
    movs	r4, #0
    ldr	r5, =VRAM + 0xC000
.L_loop:
    movs	r1, #1
    and	r1, r4
    lsl	r1, r1, #1
    movs	r0, #2
    and	r0, r4
    asr	r0, r0, #1
    orr	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =bg_final_countdown_map_1
    add	r1, r1, r0
    movs	r0, #0
    str	r0, [sp, #0]
    add	r0, r5, #0
    ldr	r2, =0x00002020
    movs	r3, #0
    bl	CopyScreenMap
    movs	r0, #128
    lsl	r0, r0, #4
    add	r5, r5, r0
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop
    movs	r4, #0
    ldr	r5, =VRAM + 0xE000
.L_loop_2:
    movs	r1, #1
    and	r1, r4
    lsl	r1, r1, #1
    movs	r0, #2
    and	r0, r4
    asr	r0, r0, #1
    orr	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =bg_final_countdown_map_2
    add	r1, r1, r0
    movs	r0, #0
    str	r0, [sp, #0]
    add	r0, r5, #0
    ldr	r2, =0x00002020
    movs	r3, #0
    bl	CopyScreenMap
    movs	r1, #128
    lsl	r1, r1, #4
    add	r5, r5, r1
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_2
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r1, =fx_spiral
    movs	r2, #16
    movs	r3, #6
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x600
    ldr	r1, =fx_wipe_mask
    movs	r2, #16
    movs	r3, #13
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    ldr	r1, =fx_spiral_pal_0
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r4, =UnkRam_0202B4D8
    ldr	r1, =fx_spiral_layout
    movs	r2, #128
    lsl	r2, r2, #14
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    add	r4, #20
    ldr	r1, =fx_wipe_mask_layout
    ldr	r2, =0x00300001
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r4, #0
    movs	r5, #0
.L_loop_3:
    ldr	r6, =UnkRam_0202B4D8
    add	r0, r5, r6
    movs	r1, #1
    ldrb	r2, [r0, #19]
    orr	r1, r2
    strb	r1, [r0, #19]
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	ObjAnimeSetAnim
    add	r5, #20
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    add	r0, r6, #0
    add	r0, #20
    movs	r1, #7
    neg	r1, r1
    ldrb	r2, [r0, #19]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #19]
    movs	r2, #136
    movs	r1, #8
    ldr	r0, =REG_BG2HOFS
    movs	r4, #1
.L_loop_4:
    strh	r2, [r0, #2]
    strh	r1, [r0, #0]
    add	r0, #4
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_4
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #224
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #17
    bl	PlayMusic
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
