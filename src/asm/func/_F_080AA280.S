.file "_F_080AA280.S"
.thumb
F_080AA280:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =VRAM + 0x4000
    ldr	r1, =bg_name_entry
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =bg_name_entry_pal_0
    movs	r2, #160
    bl	LoadDataInWordChuncks
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r2, #2
    movs	r0, #74
    eor	r1, r0
    neg	r0, r1
    orr	r0, r1
    asr	r0, r0, #31
    and	r2, r0
    ldr	r5, =VRAM + 0x800
    ldr	r1, =bg_name_entry_maps
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    add	r6, r1, #0
    add	r2, #1
    ldr	r7, =ui_name_entry_menu_tabs
    movs	r1, #19
.L_loop_2:
    movs	r3, #29
.L_loop:
    ldrh	r0, [r4, #0]
    strh	r0, [r5, #0]
    add	r4, #2
    add	r5, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r5, #4
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop_2
    movs	r5, #192
    lsl	r5, r5, #19
    lsl	r0, r2, #2
    add	r0, r0, r6
    ldr	r4, [r0, #0]
    movs	r1, #0
.L_loop_4:
    add	r2, r1, #1
    movs	r3, #29
.L_loop_3:
    ldrh	r0, [r4, #0]
    strh	r0, [r5, #0]
    add	r4, #2
    add	r5, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_3
    add	r5, #4
    add	r1, r2, #0
    cmp	r1, #19
    ble	.L_loop_4
    ldr	r0, =OBJ_VRAM + 0x400
    add	r1, r7, #0
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    ldr	r1, =ui_name_entry_menu_tabs_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r4, =ScreenWork + 0x2C
    ldr	r1, =ui_name_entry_menu_tabs_layout
    ldr	r2, =0x00200003
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    movs	r0, #127
    ldrb	r2, [r4, #18]
    and	r0, r2
    strb	r0, [r4, #18]
    add	r0, r4, #0
    add	r0, #20
    add	r1, r4, #0
    movs	r2, #20
    bl	LoadDataInWordChuncks
    movs	r0, #7
    neg	r0, r0
    ldrb	r1, [r4, #19]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #19]
    sub	r4, #44
    ldrb	r4, [r4, #2]
    lsl	r0, r4, #28
    lsr	r0, r0, #28
    cmp	r0, #5
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_5
.L_case_3:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #22
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #0
.L_skip:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_2:
    ldr	r4, =ScreenWork + 0x18
    add	r1, r4, #0
    add	r1, #20
    add	r0, r4, #0
    movs	r2, #20
    bl	LoadDataInWordChuncks
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    bl	UpdateNameEntryLetterPlace
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_4:
    ldr	r1, =ScreenWork + 0x2C
    movs	r0, #32
    ldrb	r2, [r1, #19]
    orr	r0, r2
    strb	r0, [r1, #19]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
