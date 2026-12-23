.file "_F_080C6CF0.S"
.thumb
F_080C6CF0:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =SysState
    movs	r0, #186
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r6, #0
    movs	r0, #1
    strh	r0, [r1, #0]
    ldr	r0, =UnkRam_0202B550
    bl	SetTextCanvas
    ldr	r0, =UnkRam_0202B140
    bl	F_080E3ED8
    movs	r7, #128
    lsl	r7, r7, #19
    strh	r6, [r7, #0]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #9
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	F_080E27CC
    ldr	r0, =PLTT + 0x10
    strh	r6, [r0, #0]
    ldr	r1, =REG_BG2CNT
    movs	r2, #131
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00000209
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    add	r2, #251
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	F_080C4838
    ldr	r0, =PLTT + 0x1C0
    ldr	r4, =PdaScreen
    add	r1, r4, #0
    add	r1, #32
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #25
    ldr	r2, =ui_pda_dp_digits_pal_slifer
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    bl	F_080C46A4
    bl	ShowPdaScreen
    bl	F_080C4BDC
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    ldr	r0, [r4, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r4, #0]
    strh	r6, [r4, #4]
    ldrh	r0, [r7, #0]
    movs	r2, #168
    lsl	r2, r2, #5
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r7, #0]
    ldr	r0, =SysState_unk_222_0
    add	r5, r5, r0
    movs	r0, #64
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    bne	.L_return
    ldrh	r0, [r7, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r7, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
