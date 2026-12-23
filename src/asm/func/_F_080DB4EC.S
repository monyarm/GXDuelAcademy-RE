.file "_F_080DB4EC.S"
.thumb
F_080DB4EC:
    push	{r4, lr}
    sub	sp, #4
    ldr	r4, =EndingScreen + EndingScreen_objects
    ldr	r1, =0x00100038
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    sub	r4, #88
    ldrb	r0, [r4, #3]
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =scene_card_rotation_winged_kuriboh
    ldr	r3, [r0, #48]
    movs	r0, #240
    lsl	r0, r0, #5
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #16
    movs	r2, #1
    bl	F_080DA51C
    ldrb	r0, [r4, #3]
.L_skip:
    add	r0, #1
    strb	r0, [r4, #3]
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
