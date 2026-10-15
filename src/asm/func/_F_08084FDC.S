.file "_F_08084FDC.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #4
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #192
    lsl	r1, r1, #9
    bl	FastClearMemory
    ldr	r0, =0x0202B0C0
    bl	F_080E3ED8
    ldr	r0, =0x0202B4D0
    bl	F_080E137C
    bl	F_080E254C
    movs	r4, #128
    lsl	r4, r4, #19
    movs	r0, #0
    strh	r0, [r4, #0]
    ldr	r0, =0x03000040
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r5, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =0x04000008
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000140
    ldr	r1, =bg_menu_d_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06004020
    ldr	r1, =bg_menu_d
    movs	r2, #146
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06000800
    ldr	r1, =bg_menu_d_map_0
    ldr	r2, =0x0000141E
    str	r5, [sp, #0]
    movs	r3, #0
    bl	F_080DC76C
    ldrh	r0, [r4, #0]
    movs	r2, #192
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #74
    ldr	r2, =0x06000382
    movs	r1, #0
.L_loop_2:
    add	r4, r2, #0
    add	r4, #64
    add	r5, r1, #1
    movs	r3, #27
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r2, r4, #0
    add	r1, r5, #0
    cmp	r1, #3
    ble	.L_loop_2
    movs	r0, #28
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r2, =0x02006190
    movs	r1, #2
    ldrb	r0, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
.L_loop_3:
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =0x0946C736
    add	r0, r4, #0
    bl	F_080DE72C
    add	r5, r0, #0
    movs	r0, #224
    sub	r0, r0, r5
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r5, r0, #1
    ldr	r2, =0x00002008
    add	r0, r5, #0
    movs	r1, #11
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #11
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =0x06004940
    movs	r1, #0
    bl	F_080E0A84
    ldr	r2, =0x02028160
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    bl	F_08026D20
    movs	r0, #1
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
