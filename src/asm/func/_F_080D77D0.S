.file "_F_080D77D0.S"
.thumb
F_080D77D0:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080BDC30
    add	r5, r0, #0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r4, #3
    cmp	r0, #74
    bne	.L_skip
    movs	r4, #2
.L_skip:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #20
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x00002008
    movs	r0, #8
    add	r1, r4, #0
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #8
    add	r1, r4, #0
    movs	r2, #7
    add	r3, r5, #0
    bl	DrawText
    ldr	r0, =VRAM + 0x9780
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r3, =VRAM + 0x1A10
    movs	r0, #188
    movs	r1, #0
.L_loop_2:
    add	r4, r1, #1
    movs	r2, #19
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, #24
    add	r1, r4, #0
    cmp	r1, #1
    ble	.L_loop_2
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
