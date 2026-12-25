.file "_F_080B8150.S"
.thumb
F_080B8150:
    push	{r4, lr}
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r2, =DuelFieldState
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r4, =CurrentDeckScreen
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldrb	r0, [r4, #2]
    bl	OpenTutorialDeckList
.L_skip_2:
    ldr	r1, =deck_screen_records
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r1, #68
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    bl	StartScreen
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
