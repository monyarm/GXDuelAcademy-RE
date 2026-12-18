.file "_F_080C2804.S"
.thumb
F_080C2804:
    push	{lr}
    sub	sp, #8
    ldr	r0, =PdaScreen
    ldrh	r0, [r0, #18]
    cmp	r0, #4
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =VRAM + 0x800
    movs	r1, #144
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    ldr	r1, =scene_pda_ui_2
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r2, #0
    movs	r3, #13
    bl	CardPileBackgroundLoad
    b	.L_skip_2
    .ltorg
.L_case_2:
    bl	F_080E27CC
    ldr	r1, =PLTT + 0x10
    movs	r0, #0
    strh	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r0, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    bl	BgResetOffsets
    ldr	r0, =REG_BLDCNT
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C46A4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	ShowPdaScreen
.L_skip_2:
    ldr	r1, =PdaScreen
    ldrh	r0, [r1, #18]
    add	r0, #1
    strh	r0, [r1, #18]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C4BDC
    ldr	r1, =PdaScreen
    movs	r0, #0
    strh	r0, [r1, #18]
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #8
    pop	{r1}
    bx	r1
