.file "_F_080D1818.S"
.thumb
F_080D1818:
    push	{r4, r5, r6, lr}
    ldr	r6, =CardListData
    ldr	r1, =0x0000E19C
    add	r0, r6, #0
    bl	FastClearMemory
    ldr	r5, =CardListScreen
    ldr	r1, =0x00001908
    add	r0, r5, #0
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #5
    add	r2, r5, r0
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    str	r1, [r2, #0]
    movs	r1, #0
    str	r1, [r0, #0]
    bl	F_080D2864
    bl	F_080D2914
    bl	F_080D2550
    cmp	r0, #1
    bgt	.L_skip_4
    ldr	r1, =UnkRam_0203B630
    ldr	r2, =0x000017A4
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    movs	r0, #PACK_COUNT - 1
    bl	F_080D2514
    ldr	r4, =UnkRam_0203B630
    movs	r2, #189
    lsl	r2, r2, #5
    add	r1, r4, r2
    strb	r0, [r1, #0]
    bl	F_080D2A2C
    ldr	r0, =CardListScreen_draw_entry
    add	r1, r5, r0
    ldr	r0, =F_080D4A48 + 0xE5
    str	r0, [r1, #0]
    ldr	r2, =CardListScreen_unk_1814
    add	r1, r5, r2
    ldr	r0, =F_080D4C44+1
    str	r0, [r1, #0]
    ldr	r0, =0x0000E189
    add	r2, r6, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #56
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x000017A4
    add	r4, r4, r2
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r4, #0]
    bl	F_080D55B8
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
