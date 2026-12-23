.file "_F_0809BA5C.S"
.thumb
F_0809BA5C:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    sub	sp, #4
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    bl	BgResetOffsets
    ldr	r0, =OBJ_VRAM + 0x7A00
    ldr	r1, =ui_duel_arrow_parts + 0xA0
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #1
    movs	r3, #1
    bl	F_080E3DA8
    ldr	r1, =OBJ_PLTT + 0x140
    strh	r4, [r1, #2]
    ldr	r2, =0x00001CE7
    add	r0, r2, #0
    strh	r0, [r1, #30]
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_coin
    movs	r2, #16
    movs	r3, #10
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_duel_coin_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r5, =DuelFieldState + 0x4C
    ldr	r6, =ui_duel_coin_layout
    ldr	r0, =SaveData + SaveData_cards + 0x7
    mov	r8, r0
    add	r0, r5, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    add	r4, r5, #0
    sub	r4, #20
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r1, r0
    strb	r1, [r5, #19]
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #31
    add	r0, #1
    strb	r0, [r5, #14]
    lsr	r1, r1, #31
    add	r1, #1
    strb	r1, [r4, #14]
    add	r0, r5, #0
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
