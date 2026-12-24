.file "_F_080BD394.S"
.thumb
F_080BD394:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    mov	r9, r1
    add	r5, r2, #0
    mov	r8, r3
    ldr	r6, [sp, #28]
    ldr	r4, [sp, #32]
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r7, [r0, #0]
    sub	r1, #44
    add	r0, r7, #0
    bl	CallsFastClearMemory
    movs	r0, #3
    and	r5, r0
    movs	r1, #15
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #8
    orr	r0, r5
    strh	r0, [r7, #8]
    mov	r3, r8
    strh	r3, [r7, #10]
    strh	r6, [r7, #12]
    bl	GetDialogueTiles
    lsl	r6, r6, #5
    add	r0, r0, r6
    .ifdef REGION_JP
    ldr	r1, =ui_deck_buttons_sort_keys + 0x270C
    .else
    ldr	r1, =ui_deck_buttons_sort_keys + 0x2708
    .endif
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    lsl	r4, r4, #5
    movs	r0, #160
    lsl	r0, r0, #19
    add	r4, r4, r0
    .ifdef REGION_JP
    ldr	r0, =ui_deck_buttons_sort_keys + 0x2710
    .else
    ldr	r0, =ui_deck_buttons_sort_keys + 0x270C
    .endif
    ldr	r1, [r0, #0]
    add	r0, r4, #0
    movs	r2, #32
    bl	CopyWords64
    movs	r0, #5
    movs	r1, #0
    bl	GetTextColor
    strh	r0, [r4, #4]
    movs	r0, #6
    movs	r1, #0
    bl	GetTextColor
    strh	r0, [r4, #6]
    movs	r0, #1
    movs	r1, #0
    bl	GetTextColor
    strh	r0, [r4, #8]
    movs	r0, #5
    movs	r1, #1
    bl	GetTextColor
    strh	r0, [r4, #20]
    movs	r0, #6
    movs	r1, #1
    bl	GetTextColor
    strh	r0, [r4, #22]
    movs	r0, #1
    movs	r1, #1
    bl	GetTextColor
    strh	r0, [r4, #24]
    movs	r1, #0
    movs	r2, #0
    movs	r3, #190
    lsl	r3, r3, #1
    add	r0, r7, r3
    movs	r4, #170
    lsl	r4, r4, #1
    add	r3, r7, r4
.L_loop:
    stmia	r3!, {r2}
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #9
    bls	.L_loop
    movs	r1, #202
    lsl	r1, r1, #1
    add	r0, r7, r1
    mov	r3, r9
    str	r3, [r0, #0]
    mov	r0, r9
    bl	SetTextCanvas
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
