.file "_F_080C08A4.S"
.thumb
F_080C08A4:
    push	{r4, r5, lr}
    ldr	r5, =CardListData
    ldr	r1, =0x0000E19C
    add	r0, r5, #0
    bl	FastClearMemory
    ldr	r4, =CardListScreen
    ldr	r1, =0x00001908
    add	r0, r4, #0
    bl	FastClearMemory
    bl	F_080BF8FC
    ldr	r0, =CardListScreen_draw_entry
    add	r1, r4, r0
    ldr	r0, =F_080C10B0 + 0x255
    str	r0, [r1, #0]
    movs	r1, #192
    lsl	r1, r1, #5
    add	r4, r4, r1
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    str	r1, [r4, #0]
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r4, =UnkRam_02019DA8
    add	r0, r4, #0
    movs	r1, #8
    bl	FastClearMemory
    ldr	r0, =0x0000E189
    add	r2, r5, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #15
    ldrb	r3, [r4, #3]
    and	r0, r3
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
    strb	r0, [r4, #4]
    ldr	r3, =CardListHalf_unk_70C0_0
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    ldr	r1, =CardListHalf_unk_12E8
    add	r5, r5, r1
    add	r0, r0, r5
    ldr	r1, =0x00000FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =~CardListHalf_unk_70C0_0_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C1A1C
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
