.file "_F_080865B8.S"
.thumb
F_080865B8:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    bl	BgResetOffsets
    ldr	r0, =CardListScreen + 0x800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    bl	F_080BA09C
    bl	RenderDuelFieldBackground
    ldr	r4, =PLTT + 0x1E0
    ldr	r1, =ui_card_list_check_icon_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xDB00
    ldr	r1, =ui_card_list_check_icon
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r1, =ui_card_list_big_digits_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xDCC0
    ldr	r1, =ui_card_list_big_digits
.L_loop:
    movs	r2, #160
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x1A0
    ldr	r1, =ui_card_list_count_gems_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xDB80
    ldr	r1, =ui_card_list_count_gems
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x1C0
    ldr	r1, =ui_card_list_frame_parts_pal
.L_loop_2:
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xDBC0
    ldr	r1, =ui_card_list_frame_parts
    movs	r2, #128
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    bl	F_08086550
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, =REG_BG1CNT
    ldr	r3, =0x00000309
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
