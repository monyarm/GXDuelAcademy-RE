.file "_F_080DB9BC.S"
.thumb
F_080DB9BC:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =EndingScreen
    ldrb	r1, [r0, #2]
    add	r4, r0, #0
    cmp	r1, #7
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    bl	RunEndingCongratulations
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    b	.L_skip_5
.L_case_2:
    bl	RunEndingCredits
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    bl	BgResetOffsets
.L_skip_5:
    ldr	r1, =EndingScreen
    ldrb	r0, [r1, #2]
    add	r0, #1
    strb	r0, [r1, #2]
    b	.L_skip_4
    .ltorg
.L_case_3:
    movs	r0, #4
    ldrb	r1, [r4, #5]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r1, #0
    str	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrb	r0, [r4, #1]
    cmp	r0, #1
    bls	.L_skip_9
    add	r0, r4, #0
    add	r0, #88
    ldr	r1, =0x00080054
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_9:
    bl	RunEndingCard
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r4, =EndingScreen + EndingScreen_objects
    ldr	r1, =0x00080054
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    sub	r4, #88
    ldrb	r0, [r4, #3]
    add	r0, #1
    strb	r0, [r4, #3]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #95
    bls	.L_skip_4
    bl	ClearScreenFade
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #80
    movs	r0, #255
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r2, #0
    movs	r0, #0
    strh	r0, [r1, #0]
    strb	r2, [r4, #3]
    b	.L_skip_8
    .ltorg
.L_case_6:
    ldr	r5, =EndingScreen + EndingScreen_objects
    ldr	r1, =0x00080054
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    movs	r0, #1
    bl	FadeOut
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =VRAM + 0xF000
    movs	r4, #128
    lsl	r4, r4, #4
    add	r1, r4, #0
    bl	FastClearMemory
    movs	r2, #179
    lsl	r2, r2, #1
    ldr	r3, =scene_title_konami_logo
    movs	r0, #240
    lsl	r0, r0, #5
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #32
    bl	DrawPictureOnScreen
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    add	r0, r5, #0
    sub	r0, #88
    b	.L_skip_10
    .ltorg
.L_case_7:
    movs	r0, #1
    bl	FadeIn
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =EndingScreen
.L_skip_10:
    movs	r1, #0
    strb	r1, [r0, #3]
    ldrb	r1, [r0, #2]
    add	r1, #1
    strb	r1, [r0, #2]
    b	.L_skip_4
    .ltorg
.L_case_8:
    ldrb	r0, [r4, #3]
    add	r0, #1
    strb	r0, [r4, #3]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #191
    bls	.L_skip_4
    movs	r0, #0
    strb	r0, [r4, #3]
.L_skip_8:
    ldrb	r0, [r4, #2]
    add	r0, #1
    strb	r0, [r4, #2]
.L_skip_4:
    movs	r0, #0
    b	.L_skip_11
.L_skip_2:
    movs	r0, #1
.L_skip_11:
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
