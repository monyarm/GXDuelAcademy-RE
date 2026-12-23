.file "_F_080B01AC.S"
.thumb
F_080B01AC:
    push	{r4, lr}
    ldr	r0, =CardListData
    ldr	r1, =0x0000E19C
    bl	FastClearMemory
    ldr	r4, =CardListScreen
    ldr	r1, =0x00001908
    add	r0, r4, #0
    bl	FastClearMemory
    ldr	r0, =UnkRam_0203B520
    movs	r1, #8
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #5
    add	r2, r4, r0
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    str	r1, [r2, #0]
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =CardListScreen_unk_1818_0
    add	r2, r4, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListScreen_draw_entry
    add	r1, r4, r0
    ldr	r0, =F_080AD53C + 0xA9
.L_loop:
    str	r0, [r1, #0]
    ldr	r1, =CardListScreen_unk_1814
    add	r4, r4, r1
    ldr	r0, =F_080B2F24+1
    str	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
