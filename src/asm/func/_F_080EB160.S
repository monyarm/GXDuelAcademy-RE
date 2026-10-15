.file "_F_080EB160.S"
.thumb
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    sub	sp, #8
    bl	F_080E254C
    movs	r4, #192
    lsl	r4, r4, #19
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r4, #0
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	F_080E27CC
    ldr	r0, =0x0202B2A0
    bl	F_080E137C
    ldr	r0, =0x0203B2A0
    bl	F_080E3ED8
    movs	r0, #128
    lsl	r0, r0, #19
    mov	sl, r0
    movs	r0, #0
    mov	r1, sl
    strh	r0, [r1, #0]
    ldr	r0, =0x03000040
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r1, #0
    mov	r9, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =0x04000008
    movs	r0, #7
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000306
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004404
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #18
    str	r0, [sp, #0]
    ldr	r0, =scene_backgrounds_tutorial
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #1
    bl	CardPileBackgroundLoad
    ldr	r0, =0x06001800
    movs	r1, #82
    str	r1, [sp, #0]
    ldr	r1, =scene_puzzle_unknown_02
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r2, #0
    movs	r3, #2
    bl	CardPileBackgroundLoad
    ldr	r1, =0x0400001A
    movs	r0, #216
    strh	r0, [r1, #0]
    ldr	r0, =0x06004040
    ldr	r1, =ui_puzzle_numbers
    movs	r2, #128
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000060
    ldr	r1, =ui_puzzle_numbers_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000080
    ldr	r1, =ui_puzzle_numbers_pal_1
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06014000
    ldr	r1, =ui_puzzle_puzzle_bars
    movs	r2, #16
    movs	r3, #16
    bl	F_080E3D74
    ldr	r0, =0x05000200
    ldr	r1, =ui_puzzle_puzzle_bars_pal_0
    movs	r2, #160
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06014200
    ldr	r1, =ui_puzzle_puzzle_digits
    movs	r2, #16
    movs	r3, #16
    bl	F_080E3D74
    ldr	r0, =0x050002A0
    ldr	r1, =ui_puzzle_puzzle_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r5, =0x0202B024
    ldr	r1, =ui_puzzle_puzzle_bars_layout
    movs	r2, #128
    lsl	r2, r2, #18
    add	r0, r5, #0
    movs	r3, #1
    bl	F_080E4618
    movs	r0, #1
    mov	r8, r0
    mov	r1, r8
    ldrb	r2, [r5, #19]
    orr	r1, r2
    movs	r6, #127
    add	r0, r6, #0
    ldrb	r2, [r5, #18]
    and	r0, r2
    strb	r0, [r5, #18]
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r5, #19]
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, =ui_puzzle_puzzle_digits_layout
    ldr	r2, =0x02100005
    add	r0, r4, #0
    movs	r3, #1
    bl	F_080E4618
    mov	r0, r8
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    ldrb	r2, [r4, #18]
    and	r6, r2
    strb	r6, [r4, #18]
    add	r6, r5, #0
    add	r6, #40
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #20
    bl	LoadDataInWordChuncks
    add	r0, r6, #0
    movs	r1, #13
    movs	r2, #1
    bl	F_080E46C0
    add	r5, #60
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #20
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    movs	r1, #14
    movs	r2, #1
    bl	F_080E46C0
    ldr	r0, =0x05000002
    mov	r1, r9
    strh	r1, [r0, #0]
    ldr	r0, =0x050003E0
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050003E2
    mov	r2, r9
    strh	r2, [r0, #0]
    bl	F_080EA740
    movs	r1, #184
    lsl	r1, r1, #5
    add	r0, r1, #0
    mov	r2, sl
    strh	r0, [r2, #0]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
