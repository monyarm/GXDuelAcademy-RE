.file "_F_080C1A1C.S"
.thumb
F_080C1A1C:
    push	{r4, r5, lr}
    bl	FadeScreenToBlack
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #9
    bl	FastClearMemory
    bl	BgResetOffsets
    ldr	r3, =REG_IME
    movs	r4, #0
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =F_080AF5D8+1
    str	r0, [r1, #4]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r0, =ScreenWork
    bl	SetTextCanvas
    ldr	r0, =UnkRam_0203B0C0
    bl	ClearSprites
    bl	F_080B8B14
    bl	F_080AD6D4
    bl	F_080C140C
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG3CNT
    movs	r0, #7
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r2, #133
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #4
    ldr	r3, =0x00000209
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #11
    bl	F_080AD53C
    ldr	r0, =VRAM + 0x4000
    ldr	r1, =bg_pda
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_pda_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =CardListData
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    bl	F_080C13CC
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1804_0
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080AE6A0
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_080B3150
.L_skip_2:
    movs	r0, #1
    bl	F_080C1508
    ldr	r2, =CardListData
    ldr	r3, =CardListHalf_unk_70C0_0
    add	r5, r2, r3
    ldr	r0, [r5, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r2, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r0, [r5, #0]
    lsl	r4, r0, #20
    lsr	r4, r4, #18
    add	r4, r4, r2
    add	r0, r4, #0
    bl	F_080AF904
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #20
    lsr	r0, r0, #20
    bl	F_080C1654
    add	r0, r4, #0
    bl	CardDisplayRenderer
    movs	r0, #5
    bl	F_080B8B58
.L_skip_3:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_skip_4:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r3, #232
    lsl	r3, r3, #5
    add	r0, r3, #0
    strh	r0, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
