.file "loadPasswordScreenGraphics.S"
.thumb
LoadPasswordScreenGraphics:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    bl	FadeScreenToBlack
    movs	r6, #192
    lsl	r6, r6, #19
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r6, #0
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    movs	r4, #160
    lsl	r4, r4, #19
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r5, #0
    strh	r5, [r4, #0]
    ldr	r0, =PasswordTextCanvas
    bl	SetTextCanvas
    ldr	r0, =ScreenTextCanvas
    bl	ClearSprites
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r5, [r0, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #11
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #133
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #161
    lsl	r2, r2, #2
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #132
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x8040
    ldr	r1, =bg_gradient
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_gradient_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r3, r6, #0
    ldr	r1, =bg_gradient_map_0
    ldr	r6, =scene_password_entry_screen
    movs	r0, #128
    lsl	r0, r0, #5
    add	r5, r0, #0
    movs	r4, #19
.L_loop_2:
    movs	r2, #29
.L_loop:
    ldrh	r0, [r1, #0]
    add	r1, #2
    add	r0, #2
    orr	r0, r5
    strh	r0, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, #4
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_2
    ldr	r0, =VRAM + 0x800
    movs	r1, #129
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r6, [sp, #4]
    movs	r1, #1
    movs	r2, #0
    movs	r3, #2
    bl	CardPileBackgroundLoad
    ldr	r1, =scene_text_background
    add	r1, #8
    ldr	r0, =PLTT + 0x60
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xB0C0
    ldr	r1, =ui_bg_tiles_yellow_grid
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r3, =VRAM + 0x1826
.L_loop_4:
    movs	r6, #195
    lsl	r6, r6, #1
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    add	r0, r6, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r2, r3, #0
    add	r2, #64
    add	r0, r6, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r3, #2
    add	r5, r6, #1
    orr	r5, r1
    add	r2, r6, #4
    orr	r2, r1
    movs	r4, #8
.L_loop_3:
    strh	r5, [r3, #0]
    add	r0, r3, #0
    add	r0, #64
    strh	r2, [r0, #0]
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    add	r0, r6, #2
    movs	r1, #192
    lsl	r1, r1, #6
    add	r2, r1, #0
    orr	r0, r2
    strh	r0, [r3, #0]
    add	r1, r3, #0
    add	r1, #64
    add	r0, r6, #5
    orr	r0, r2
    strh	r0, [r1, #0]
    bl	LoadPasswordGraphics
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #152
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
