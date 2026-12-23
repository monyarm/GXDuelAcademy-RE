.file "_F_080DB540.S"
.thumb
F_080DB540:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =EndingScreen
    ldrb	r0, [r5, #3]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r4, r5, #0
    add	r4, #88
    ldr	r1, =0x00100038
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    b	.L_skip_8
    .ltorg
.L_skip:
    ldrb	r0, [r5, #4]
    add	r1, r0, #1
    strb	r1, [r5, #4]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r0, r1, #1
    cmp	r0, #0
    bge	.L_skip_9
    add	r0, #31
.L_skip_9:
    asr	r0, r0, #5
    add	r6, r0, #0
    add	r6, #56
    ldr	r0, =sine_table
    ldrb	r2, [r5, #4]
    lsl	r1, r2, #1
    add	r1, r1, r0
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #4
    asr	r0, r0, #8
    neg	r0, r0
    add	r4, r0, #0
    add	r4, #8
    add	r7, r5, #0
    add	r7, #88
    lsl	r0, r4, #16
    orr	r6, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r7, #0
    bl	ObjAnimeUpdate
    ldrb	r0, [r5, #4]
    cmp	r0, #31
    bls	.L_skip_7
    bl	ClearScreenFade
    add	r0, r7, #0
    movs	r1, #2
    movs	r2, #1
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldrb	r1, [r5, #4]
    add	r0, r1, #1
    strb	r0, [r5, #4]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #1
    movs	r1, #96
    bl	__divsi3
    add	r6, r0, #0
    add	r6, #70
    ldr	r4, =sine_table
    ldrb	r0, [r5, #4]
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #23
    add	r0, #64
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r0, r1, #4
    asr	r0, r0, #8
    neg	r0, r0
    add	r4, r0, #0
    add	r4, #8
    movs	r0, #1
    movs	r1, #200
    bl	FadeOutWith
    add	r7, r5, #0
    add	r7, #88
    lsl	r0, r4, #16
    orr	r6, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r7, #0
    bl	ObjAnimeUpdate
    ldrb	r0, [r5, #4]
    cmp	r0, #95
    bls	.L_skip_7
    ldr	r1, =REG_WIN0V
    ldr	r2, =0x00003969
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #4
    ldr	r2, =0x000053A3
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #8
    movs	r0, #31
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #74
    movs	r2, #192
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r0, r7, #0
    movs	r1, #3
    movs	r2, #0
.L_skip_10:
    bl	ObjAnimeSetAnim
    movs	r0, #0
    strb	r0, [r5, #4]
.L_skip_8:
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
.L_skip_7:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =EndingScreen + EndingScreen_objects
    ldr	r1, =0x00080054
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
