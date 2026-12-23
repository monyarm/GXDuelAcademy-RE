.file "_F_080E7124.S"
.thumb
F_080E7124:
    push	{r4, r5, lr}
    ldr	r2, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r4, r2, r0
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #18
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #1
    beq	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r5, #186
    lsl	r5, r5, #1
    add	r0, r2, r5
    strh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    movs	r1, #64
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    b	.L_skip_3
    .ltorg
.L_skip_2:
.ifdef REGION_JP
    bl	F_080DC4A4
    bl	F_080E27CC
    bl	BgResetOffsets
    bl	ClearScreenFade
    ldr	r0, =0x0202B0D0
.else
    .hword 0xF7F5
    .hword 0xF98E, 0xF7FB   @ vst4.16	{d15[3],d17[3],d19[3],d21[3]}, [lr :64], fp
    .hword 0xFB20, 0xF7FB   @ @	<UNDEFINED> instruction: 0xfb20f7fb
    .hword 0xFB16, 0xF7FB   @ @	<UNDEFINED> instruction: 0xfb16f7fb
    .hword 0xF8DE, 0x480C   @ ldr.w	r4, [lr, #2060]	@ 0x80c
.endif
    bl	SetTextCanvas
    bl	F_080E7048
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #0]
    bl	F_080E6F5C
    bl	F_080E70B8
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
.L_skip_3:
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
.ifndef REGION_JP
    sub	sp, #320
    lsl	r2, r0, #8
.endif
    .ltorg
