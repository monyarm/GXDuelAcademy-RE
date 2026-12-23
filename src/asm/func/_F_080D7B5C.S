.file "_F_080D7B5C.S"
.thumb
F_080D7B5C:
    push	{r4, r5, lr}
    ldr	r4, =ShopState
    add	r5, r4, #0
    add	r5, #112
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    bl	F_080D77D0
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #26
    add	r4, #114
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #29
    lsr	r1, r1, #30
    bl	RenderCardPackLayoutType2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    movs	r1, #1
    bl	NextOpenPack
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #26
    cmp	r3, r0
    beq	.L_return
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    add	r2, r0, #3
    add	r1, r2, #0
    asr	r1, r1, #2
    lsl	r1, r1, #2
    sub	r1, r2, r1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r3, #0
    bl	RenderCardPackLayoutType2
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #25
    lsr	r0, r0, #26
    movs	r1, #0
    bl	NextOpenPack
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #29
    lsr	r0, r0, #30
    add	r2, r0, #1
    add	r1, r2, #0
    asr	r1, r1, #2
    lsl	r1, r1, #2
    sub	r1, r2, r1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r3, #0
    bl	RenderCardPackLayoutType2
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
